part of '../../payout.dart';

/// Selection of one canonical payout aging rule.
final class BTAgingSpecSelection implements InttegroValue {
  /// Stable public identifier for the rule to apply.
  final BTAgingSpecId id;
  const BTAgingSpecSelection({required this.id});
  @override
  Map<String, Object?> toJson() => {'id': encodeValue(id)};
}
