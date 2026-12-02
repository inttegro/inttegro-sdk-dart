part of '../../payout.dart';

/// Typed payout limits to update.
final class LimitsInput implements InttegroValue {
  /// Inclusive amount ranges keyed by supported currency.
  final AmountLimitsInput amount;
  const LimitsInput({required this.amount});
  @override
  Map<String, Object?> toJson() => {'amount': encodeValue(amount)};
}
