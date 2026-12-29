import 'package:equatable/equatable.dart';

/// What an installed app is to a session: played, talked with, or neither.
enum PlayAppKind { game, talk, other }

class PlayApp extends Equatable {
  const PlayApp({
    required this.package,
    required this.label,
    this.kind = PlayAppKind.other,
  });

  final String package;
  final String label;
  final PlayAppKind kind;

  @override
  List<Object?> get props => [package, label, kind];
}
