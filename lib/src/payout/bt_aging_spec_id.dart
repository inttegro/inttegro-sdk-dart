part of '../../payout.dart';

/// Canonical balance-transaction aging rule accepted by the payout API.
///
/// The selected rule controls when balance transactions become eligible for
/// future payouts. It must be permitted by the application's operating policy.
final class BTAgingSpecId implements InttegroValue {
  final String value;
  const BTAgingSpecId._(this.value);

  /// Makes balance transactions eligible immediately.
  static const immediate = BTAgingSpecId._('bt_aging_spec_immediate');

  /// Requires balance transactions to age for 24 hours.
  static const hourly24 = BTAgingSpecId._('bt_aging_spec_24_hourly');

  /// Requires balance transactions to age for 48 hours.
  static const hourly48 = BTAgingSpecId._('bt_aging_spec_48_hourly');

  /// Requires balance transactions to age for 168 hours.
  static const hourly168 = BTAgingSpecId._('bt_aging_spec_168_hourly');
  @override
  String toJson() => value;
}
