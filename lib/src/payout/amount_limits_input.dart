part of '../../payout.dart';

final class AmountLimitsInput implements InttegroValue {
  final AmountRangeInput ghs;
  const AmountLimitsInput({required this.ghs});
  @override
  Map<String, Object?> toJson() => {'ghs': encodeValue(ghs)};
}
