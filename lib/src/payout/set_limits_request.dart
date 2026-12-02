part of '../../payout.dart';

/// Request for updating the application's payout amount limits.
final class SetLimitsRequest implements InttegroValue {
  /// Payout limit values to apply.
  final LimitsInput limits;
  const SetLimitsRequest({required this.limits});
  @override
  Map<String, Object?> toJson() => {'limits': encodeValue(limits)};
}
