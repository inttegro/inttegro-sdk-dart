part of '../../payout.dart';

final class SetLimitsRequest implements InttegroValue {
  final LimitsInput limits;
  const SetLimitsRequest({required this.limits});
  @override
  Map<String, Object?> toJson() => {'limits': encodeValue(limits)};
}
