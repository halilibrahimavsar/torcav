import 'dart:async';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/platform/private_dns_state.dart';
import '../../domain/entities/dns_test_result.dart';

@LazySingleton()
class DnsDataSource {
  static const List<Map<String, dynamic>> _providers = [
    {
      'name': 'Cloudflare',
      'ip': '1.1.1.1',
      'features': ['Privacy First', 'Anti-Tracking'],
    },
    {
      'name': 'Google Public',
      'ip': '8.8.8.8',
      'features': ['Extreme Reliability', 'Global Speed'],
    },
    {
      'name': 'Quad9',
      'ip': '9.9.9.9',
      'features': ['Malware Blocking', 'Privacy Focused'],
    },
    {
      'name': 'OpenDNS',
      'ip': '208.67.222.222',
      'features': ['Parental Control', 'Phishing Protection'],
    },
    {
      'name': 'AdGuard',
      'ip': '94.140.14.14',
      'features': ['Ad Blocking', 'Tracker Prevention'],
    },
  ];

  /// Performs a full DNS security and performance test.
  Future<DnsTestResult> performTest() async {
    final List<String> detectedServers = [];
    bool isHijacked = false;
    final evidence = <String>[];
    var status = DnsSecurityStatus.secure;

    try {
      // 1. Which resolver answers us, seen from outside.
      final resolverIp = await _resolveFirst('whoami.akamai.net');
      if (resolverIp != null) detectedServers.add(resolverIp);

      // 2. Canary Domain Lookups for Hijacking Detection
      final results = await Future.wait([
        InternetAddress.lookup('google.com'),
        InternetAddress.lookup('cloudflare.com'),
      ]);

      for (final lookup in results) {
        if (lookup.isEmpty) continue;
        final ip = lookup.first.address;
        if (ip == '127.0.0.1' ||
            ip == '0.0.0.0' ||
            ip.startsWith('10.') ||
            ip.startsWith('192.168.')) {
          isHijacked = true;
          status = DnsSecurityStatus.dangerous;
          evidence.add('Hijack Alert: $ip returned for common domain');
        }
      }

      // 3. Is this phone's DNS encrypted (Android's Private DNS), and does
      // the network let encrypted transports through at all?
      final privateDns = await PrivateDnsState.isActive();
      final transports = await _probeEncryptedTransports();
      final dohReachable = transports['doh']!;
      final dotReachable = transports['dot']!;
      if (!dohReachable &&
          !dotReachable &&
          status == DnsSecurityStatus.secure) {
        status = DnsSecurityStatus.warning;
      }

      // 4. Does the resolver in use check DNSSEC signatures?
      final dnssec = await _checkSystemDnssec();

      // 5. Response times of the public resolvers.
      final benchmarks = (await runBenchmarkWithDnssec()).benchmarks;

      return DnsTestResult(
        currentDns: detectedServers.firstOrNull ?? '',
        ispName: resolverOwner(resolverIp),
        isHijacked: isHijacked,
        status: status,
        detectedServers: detectedServers,
        encryptedDnsActive: privateDns == true,
        encryptedProtocol: switch (privateDns) {
          true => DnsTestResult.protocolPrivateDns,
          false => DnsTestResult.protocolUnencrypted,
          null => DnsTestResult.protocolUnknown,
        },
        dohReachable: dohReachable,
        dotReachable: dotReachable,
        dnssecSupported: dnssec,
        evidence: evidence.join(' | '),
        benchmarks: benchmarks,
        testedAt: DateTime.now(),
      );
    } catch (e) {
      return DnsTestResult(
        currentDns: '',
        ispName: '',
        isHijacked: false,
        status: DnsSecurityStatus.warning,
        detectedServers: const [],
        evidence: 'Failed: $e',
        testedAt: DateTime.now(),
      );
    }
  }

  Future<DnsBenchmarkResultGroup> runBenchmarkWithDnssec() async {
    final results = <DnsBenchmarkResult>[];

    // Test providers in parallel
    final futures =
        _providers.map((p) async {
          final probe = await _measureLatencyAndDnssec(p['ip'] as String);
          return DnsBenchmarkResult(
            name: p['name'] as String,
            primaryIp: p['ip'] as String,
            latencyMs: probe.latency,
            features: p['features'] as List<String>,
          );
        }).toList();

    results.addAll(await Future.wait(futures));

    // Rank results
    results.sort((a, b) {
      if (a.latencyMs == -1) return 1;
      if (b.latencyMs == -1) return -1;
      return a.latencyMs.compareTo(b.latencyMs);
    });

    // Mark recommended (fastest non-failed)
    if (results.isNotEmpty && results.first.latencyMs != -1) {
      results[0] = results[0].copyWith(isRecommended: true);
    }

    return DnsBenchmarkResultGroup(benchmarks: results);
  }

  /// Who runs the resolver at [resolverIp]: a public service's name, 'other'
  /// for the network's or operator's own, '' when unknown.
  @visibleForTesting
  static String resolverOwner(String? resolverIp) {
    if (resolverIp == null) return '';
    if (resolverIp == '1.1.1.1' ||
        resolverIp == '1.0.0.1' ||
        resolverIp.startsWith('172.64.') ||
        resolverIp.startsWith('162.159.')) {
      return 'Cloudflare';
    }
    if (resolverIp == '8.8.8.8' || resolverIp == '8.8.4.4') return 'Google';
    if (resolverIp == '9.9.9.9' || resolverIp == '149.112.112.112') {
      return 'Quad9';
    }
    if (resolverIp.startsWith('94.140.')) return 'AdGuard';
    return 'other';
  }

  /// Actively verifies whether encrypted DNS transports are usable on the
  /// current network. Returns reachability for DoH (RFC 8484) and DoT (853).
  Future<Map<String, bool>> _probeEncryptedTransports() async {
    final results = await Future.wait([_probeDoh(), _probeDot()]);
    return {'doh': results[0], 'dot': results[1]};
  }

  /// RFC 8484 DoH query (JSON variant) against Cloudflare. A network that
  /// strips or blocks DoH causes this to fail. Asks for cloudflare.com, a
  /// canary on the privacy list (it used to ask for example.com, which was
  /// on neither that list nor the in-app policy).
  Future<bool> _probeDoh() async {
    final client = HttpClient()..connectionTimeout = const Duration(seconds: 3);
    try {
      final request = await client.getUrl(
        Uri.parse(
          'https://cloudflare-dns.com/dns-query?name=cloudflare.com&type=A',
        ),
      );
      request.headers.set(HttpHeaders.acceptHeader, 'application/dns-json');
      final response = await request.close().timeout(
        const Duration(seconds: 3),
      );
      if (response.statusCode != 200) return false;
      final body =
          await response.transform(const SystemEncoding().decoder).join();
      // A valid DoH JSON answer always carries a "Status" field.
      return body.contains('"Status"');
    } catch (_) {
      return false;
    } finally {
      client.close(force: true);
    }
  }

  /// TLS handshake on TCP 853 (DoT) against Cloudflare 1.1.1.1. A network
  /// that blocks port 853 causes the handshake to fail.
  Future<bool> _probeDot() async {
    try {
      final socket = await SecureSocket.connect(
        '1.1.1.1',
        853,
        timeout: const Duration(seconds: 3),
      );
      socket.destroy();
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<DnsProbeResult> _measureLatencyAndDnssec(String dnsIp) async {
    try {
      // DNS query for google.com with OPT pseudo-RR for DNSSEC (DO bit)
      final packet = Uint8List.fromList([
        0x12, 0x34, // ID
        0x01, 0x00, // Flags (Standard query)
        0x00, 0x01, // Questions: 1
        0x00, 0x00, // Answer RRs: 0
        0x00, 0x00, // Authority RRs: 0
        0x00, 0x01, // Additional RRs: 1 (for OPT)
        0x06, 0x67, 0x6f, 0x6f, 0x67, 0x6c, 0x65, // "google"
        0x03, 0x63, 0x6f, 0x6d, // "com"
        0x00, // null terminator
        0x00, 0x01, // Type A
        0x00, 0x01, // Class IN
        // OPT RR (EDNS0)
        0x00, // Name: root
        0x00, 0x29, // Type: OPT
        0x10, 0x00, // Payload size: 4096
        0x00, // Higher RCODE
        0x00, // EDNS version
        0x80, 0x00, // Flags: DO (DNSSEC OK) bit set
        0x00, 0x00, // Data length: 0
      ]);

      final stopwatch = Stopwatch()..start();
      final socket = await RawDatagramSocket.bind(InternetAddress.anyIPv4, 0);

      socket.send(packet, InternetAddress(dnsIp), 53);

      final completer = Completer<DnsProbeResult>();

      socket.listen((event) {
        if (event == RawSocketEvent.read) {
          final dg = socket.receive();
          if (dg != null) {
            stopwatch.stop();
            // Check AD (Authentic Data) bit in response flags (byte 3, bit 5)
            // Header is 12 bytes. Flags are bytes 2 and 3.
            bool dnssecStatus = false;
            if (dg.data.length >= 4) {
              dnssecStatus = (dg.data[3] & 0x20) != 0;
            }
            if (!completer.isCompleted) {
              completer.complete(
                DnsProbeResult(
                  latency: stopwatch.elapsedMilliseconds,
                  dnssec: dnssecStatus,
                ),
              );
            }
          }
        }
      });

      Timer(const Duration(seconds: 2), () {
        if (!completer.isCompleted) {
          completer.complete(const DnsProbeResult(latency: -1, dnssec: false));
        }
      });

      final result = await completer.future;
      socket.close();
      return result;
    } catch (_) {
      return const DnsProbeResult(latency: -1, dnssec: false);
    }
  }

  Future<String?> _resolveFirst(String host) async {
    try {
      final lookup = await InternetAddress.lookup(host);
      return lookup.isNotEmpty ? lookup.first.address : null;
    } catch (_) {
      return null;
    }
  }

  /// Whether the resolver in use refuses answers with broken DNSSEC
  /// signatures; null when the test could not run. `dnssec-failed.org` is
  /// signed wrongly on purpose.
  Future<bool?> _checkSystemDnssec() async {
    Future<bool?> resolves(String host) async {
      try {
        final found = await InternetAddress.lookup(
          host,
        ).timeout(const Duration(seconds: 3));
        return found.isNotEmpty;
      } on SocketException {
        return false;
      } on TimeoutException {
        return null;
      }
    }

    // A working lookup first: otherwise "did not resolve" proves nothing.
    if (await resolves('cloudflare.com') != true) return null;
    final broken = await resolves('dnssec-failed.org');
    return broken == null ? null : !broken;
  }
}

class DnsProbeResult {
  final int latency;
  final bool dnssec;
  const DnsProbeResult({required this.latency, required this.dnssec});
}

class DnsBenchmarkResultGroup {
  final List<DnsBenchmarkResult> benchmarks;
  DnsBenchmarkResultGroup({required this.benchmarks});
}
