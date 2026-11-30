part of '../../payout.dart';

final class LimitsInput implements InttegroValue {
  final AmountLimitsInput amount;
  const LimitsInput({required this.amount});
  @override
  Map<String, Object?> toJson() => {'amount': encodeValue(amount)};
}
