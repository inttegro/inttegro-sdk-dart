part of '../../payout.dart';

final class SetBTAgingSpecRequest implements InttegroValue {
  final BTAgingSpecSelection btAgingSpec;
  const SetBTAgingSpecRequest({required this.btAgingSpec});
  @override
  Map<String, Object?> toJson() => {'bt_aging_spec': encodeValue(btAgingSpec)};
}
