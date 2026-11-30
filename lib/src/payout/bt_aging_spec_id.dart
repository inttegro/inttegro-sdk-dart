part of '../../payout.dart';

final class BTAgingSpecId implements InttegroValue {
  final String value;
  const BTAgingSpecId._(this.value);
  static const immediate = BTAgingSpecId._('bt_aging_spec_immediate');
  static const hourly24 = BTAgingSpecId._('bt_aging_spec_24_hourly');
  static const hourly48 = BTAgingSpecId._('bt_aging_spec_48_hourly');
  static const hourly168 = BTAgingSpecId._('bt_aging_spec_168_hourly');
  @override
  String toJson() => value;
}
