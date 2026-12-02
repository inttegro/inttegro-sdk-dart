part of '../../payout.dart';

/// Currency-specific amount ranges accepted by the payout limits operation.
///
/// The current public request shape accepts only [ghs].
final class AmountLimitsInput implements InttegroValue {
  /// Inclusive range for Ghana cedi payouts.
  final AmountRangeInput ghs;
  const AmountLimitsInput({required this.ghs});
  @override
  Map<String, Object?> toJson() => {'ghs': encodeValue(ghs)};
}
