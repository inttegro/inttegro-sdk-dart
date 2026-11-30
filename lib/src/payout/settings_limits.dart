part of '../../payout.dart';

/// Platform limits applied to payouts.
final class SettingsLimits implements InttegroValue {
  final AmountLimitsByCurrency amount;

  const SettingsLimits({required this.amount});

  factory SettingsLimits.fromJson(Map<String, Object?> json) => SettingsLimits(
        amount: AmountLimitsByCurrency.fromJson(
          (json['amount'] as Map).cast<String, Object?>(),
        ),
      );

  @override
  Map<String, Object?> toJson() => {'amount': encodeValue(amount)};
}
