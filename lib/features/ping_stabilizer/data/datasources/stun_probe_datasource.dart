import 'dart:async';
import 'dart:io';
import 'dart:math';
import 'dart:typed_data';

import 'package:injectable/injectable.dart';
import '../../domain/entities/nat_type.dart';

class StunProbeRawResult {
  final double rttMs;
  final double jitterMs;
  final double packetLossPct;
  final NatType natType;
  final String? publicIp;

  const StunProbeRawResult({
    required this.rttMs,
    required this.jitterMs,
    required this.packetLossPct,
    required this.natType,
    this.publicIp,
  });
}

abstract class StunProbeDataSource {
  Future<StunProbeRawResult> performProbe();
}

@LazySingleton(as: StunProbeDataSource)
class StunProbeDataSourceImpl implements StunProbeDataSource {
  static const String serverHost1 = 'stun.l.google.com';
  static const int serverPort1 = 19302;
  static const String serverHost2 = 'stun1.l.google.com';
  static const int serverPort2 = 19302;

  final Random _rng = Random();

  @override
  Future<StunProbeRawResult> performProbe() async {
    RawDatagramSocket? socket;
    StreamSubscription<RawSocketEvent>? subscription;
    final pendingProbes = <String, Completer<_StunResponseData?>>{};

    try {
      socket = await RawDatagramSocket.bind(InternetAddress.anyIPv4, 0);

      subscription = socket.listen((event) {
        if (event == RawSocketEvent.read) {
          Datagram? dg;
          while ((dg = socket?.receive()) != null) {
            final parsed = _parseStunResponse(dg!.data);
            if (parsed != null) {
              final completer = pendingProbes.remove(parsed.txIdKey);
              if (completer != null && !completer.isCompleted) {
                completer.complete(parsed.data);
              }
            }
          }
        }
      });

      final host1Lookup = await InternetAddress.lookup(
        serverHost1,
      ).timeout(const Duration(seconds: 3));
      if (host1Lookup.isEmpty) {
        throw const SocketException('Could not resolve STUN server 1');
      }
      final target1 = host1Lookup.first;

      InternetAddress? target2;
      try {
        final host2Lookup = await InternetAddress.lookup(
          serverHost2,
        ).timeout(const Duration(seconds: 2));
        if (host2Lookup.isNotEmpty) target2 = host2Lookup.first;
      } catch (_) {
        // Optional second server fallback
      }

      // Step 1: Probe Server 1
      final res1 = await _probeServer(
        socket: socket,
        target: target1,
        port: serverPort1,
        pendingProbes: pendingProbes,
      );
      if (res1 == null) {
        return const StunProbeRawResult(
          rttMs: 0,
          jitterMs: 0,
          packetLossPct: 100,
          natType: NatType.udpBlocked,
        );
      }

      // Step 2: Probe Server 2 from the SAME socket to test port mapping consistency
      // Two destinations are needed to see whether the mapping changes. The
      // two names often resolve to one address, which would look consistent
      // on any NAT — that says nothing, so the type stays unknown.
      NatType natType = NatType.unknown;
      if (target2 != null && target2.address != target1.address) {
        final res2 = await _probeServer(
          socket: socket,
          target: target2,
          port: serverPort2,
          pendingProbes: pendingProbes,
        );
        if (res2 != null) {
          if (res1.port == res2.port) {
            natType = NatType.coneNat;
          } else {
            natType = NatType.symmetricNat;
          }
        }
      }

      // Step 3: Run quick 5-burst jitter and latency probe against target1
      final rtts = <double>[res1.rttMs];
      int sent = 1;
      int received = 1;

      for (int i = 0; i < 4; i++) {
        await Future.delayed(const Duration(milliseconds: 30));
        sent++;
        final probe = await _probeServer(
          socket: socket,
          target: target1,
          port: serverPort1,
          pendingProbes: pendingProbes,
        );
        if (probe != null) {
          received++;
          rtts.add(probe.rttMs);
        }
      }

      final double avgRtt =
          rtts.isNotEmpty ? rtts.reduce((a, b) => a + b) / rtts.length : 0.0;

      // RFC 3550 Jitter estimation from consecutive packet differences
      double jitter = 0.0;
      if (rtts.length > 1) {
        double jAcc = 0.0;
        for (int i = 1; i < rtts.length; i++) {
          final diff = (rtts[i] - rtts[i - 1]).abs();
          jAcc += (diff - jAcc) / 16.0;
        }
        jitter = jAcc;
      }

      final double lossPct = ((sent - received) / sent) * 100.0;

      return StunProbeRawResult(
        rttMs: avgRtt,
        jitterMs: jitter,
        packetLossPct: lossPct,
        natType: natType,
        publicIp: res1.ip,
      );
    } catch (_) {
      return const StunProbeRawResult(
        rttMs: 0,
        jitterMs: 0,
        packetLossPct: 100,
        natType: NatType.unknown,
      );
    } finally {
      await subscription?.cancel();
      socket?.close();
    }
  }

  String _txIdKey(List<int> txId) =>
      txId.map((b) => b.toRadixString(16).padLeft(2, '0')).join();

  Future<_StunResponseData?> _probeServer({
    required RawDatagramSocket socket,
    required InternetAddress target,
    required int port,
    required Map<String, Completer<_StunResponseData?>> pendingProbes,
  }) async {
    final txId = List<int>.generate(12, (_) => _rng.nextInt(256));
    final txKey = _txIdKey(txId);
    final req = _buildStunRequest(txId);

    final completer = Completer<_StunResponseData?>();
    pendingProbes[txKey] = completer;

    final stopwatch = Stopwatch()..start();
    socket.send(req, target, port);

    final timer = Timer(const Duration(milliseconds: 1500), () {
      pendingProbes.remove(txKey);
      if (!completer.isCompleted) {
        completer.complete(null);
      }
    });

    try {
      final response = await completer.future;
      if (response != null) {
        stopwatch.stop();
        return _StunResponseData(
          ip: response.ip,
          port: response.port,
          rttMs: stopwatch.elapsedMilliseconds.toDouble(),
        );
      }
      return null;
    } finally {
      timer.cancel();
      pendingProbes.remove(txKey);
    }
  }

  Uint8List _buildStunRequest(List<int> transactionId) {
    final buffer = ByteData(20);
    buffer.setUint16(0, 0x0001); // Binding Request
    buffer.setUint16(2, 0x0000); // Attribute length (0)
    buffer.setUint32(4, 0x2112A442); // Magic Cookie
    for (int i = 0; i < 12; i++) {
      buffer.setUint8(8 + i, transactionId[i]);
    }
    return buffer.buffer.asUint8List();
  }

  _ParsedStunPacket? _parseStunResponse(Uint8List data) {
    if (data.length < 20) return null;
    final byteData = ByteData.sublistView(data);
    final msgType = byteData.getUint16(0);
    if (msgType != 0x0101) return null; // Binding Response
    final magicCookie = byteData.getUint32(4);
    if (magicCookie != 0x2112A442) return null;

    final txId = data.sublist(8, 20);
    final txKey = _txIdKey(txId);

    final msgLen = byteData.getUint16(2);
    int offset = 20;
    final end = (20 + msgLen).clamp(0, data.length);

    while (offset + 4 <= end) {
      final attrType = byteData.getUint16(offset);
      final attrLen = byteData.getUint16(offset + 2);
      final valOffset = offset + 4;

      if (attrType == 0x0020) {
        // XOR-MAPPED-ADDRESS
        if (valOffset + 8 <= data.length) {
          final family = byteData.getUint8(valOffset + 1);
          if (family == 0x01) {
            final xPort = byteData.getUint16(valOffset + 2);
            final port = xPort ^ 0x2112;
            final xIp = byteData.getUint32(valOffset + 4);
            final ipInt = xIp ^ 0x2112A442;
            final ip =
                '${(ipInt >> 24) & 0xFF}.${(ipInt >> 16) & 0xFF}.${(ipInt >> 8) & 0xFF}.${ipInt & 0xFF}';
            return _ParsedStunPacket(
              txIdKey: txKey,
              data: _StunResponseData(ip: ip, port: port, rttMs: 0),
            );
          }
        }
      } else if (attrType == 0x0001) {
        // MAPPED-ADDRESS
        if (valOffset + 8 <= data.length) {
          final family = byteData.getUint8(valOffset + 1);
          if (family == 0x01) {
            final port = byteData.getUint16(valOffset + 2);
            final ipInt = byteData.getUint32(valOffset + 4);
            final ip =
                '${(ipInt >> 24) & 0xFF}.${(ipInt >> 16) & 0xFF}.${(ipInt >> 8) & 0xFF}.${ipInt & 0xFF}';
            return _ParsedStunPacket(
              txIdKey: txKey,
              data: _StunResponseData(ip: ip, port: port, rttMs: 0),
            );
          }
        }
      }
      offset += 4 + ((attrLen + 3) & ~3);
    }
    return null;
  }
}

class _ParsedStunPacket {
  final String txIdKey;
  final _StunResponseData data;

  const _ParsedStunPacket({required this.txIdKey, required this.data});
}

class _StunResponseData {
  final String ip;
  final int port;
  final double rttMs;

  const _StunResponseData({
    required this.ip,
    required this.port,
    required this.rttMs,
  });
}
