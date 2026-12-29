import 'package:equatable/equatable.dart';

import '../../domain/entities/improvement.dart';

enum ImprovementStatus { pending, applying, applied, failed }

class OneTapItem extends Equatable {
  const OneTapItem(
    this.improvement, {
    required this.selected,
    this.status = ImprovementStatus.pending,
  });

  final Improvement improvement;
  final bool selected;
  final ImprovementStatus status;

  ImprovementKind get kind => improvement.kind;

  /// Still waiting for the button.
  bool get open =>
      status == ImprovementStatus.pending || status == ImprovementStatus.failed;

  OneTapItem copyWith({bool? selected, ImprovementStatus? status}) =>
      OneTapItem(
        improvement,
        selected: selected ?? this.selected,
        status: status ?? this.status,
      );

  @override
  List<Object?> get props => [improvement, selected, status];
}

class OneTapState extends Equatable {
  const OneTapState({
    this.preparing = true,
    this.items = const [],
    this.dnsActive = false,
  });

  /// The DNS is being measured; the plan is not complete yet.
  final bool preparing;
  final List<OneTapItem> items;

  /// The faster DNS was already on before this plan.
  final bool dnsActive;

  bool get applying => items.any((i) => i.status == ImprovementStatus.applying);

  /// What the button would do right now.
  bool get canApply =>
      !preparing && !applying && items.any((i) => i.open && i.selected);

  bool get hasOpenItems => items.any((i) => i.open);

  /// Whether slow lookups are taken care of on this phone.
  bool get handlesDns =>
      dnsActive || items.any((i) => i.kind == ImprovementKind.fasterDns);

  OneTapState copyWith({
    bool? preparing,
    List<OneTapItem>? items,
    bool? dnsActive,
  }) => OneTapState(
    preparing: preparing ?? this.preparing,
    items: items ?? this.items,
    dnsActive: dnsActive ?? this.dnsActive,
  );

  @override
  List<Object?> get props => [preparing, items, dnsActive];
}
