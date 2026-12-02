part of '../../payout.dart';

/// Request for changing payout balance-transaction aging.
final class SetBTAgingSpecRequest implements InttegroValue {
  /// Canonical aging rule to use for future payout eligibility checks.
  final BTAgingSpecSelection btAgingSpec;
  const SetBTAgingSpecRequest({required this.btAgingSpec});
  @override
  Map<String, Object?> toJson() => {'bt_aging_spec': encodeValue(btAgingSpec)};
}
