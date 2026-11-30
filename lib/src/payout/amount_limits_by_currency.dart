part of '../../payout.dart';

/// Closed set of currency-specific payout limits returned by the API.
final class AmountLimitsByCurrency implements InttegroValue {
  final AmountLimits ghs;
  const AmountLimitsByCurrency({required this.ghs});
  factory AmountLimitsByCurrency.fromJson(Map<String, Object?> json) =>
      AmountLimitsByCurrency(
          ghs: AmountLimits.fromJson(
              (json['ghs'] as Map).cast<String, Object?>()));
  @override
  Map<String, Object?> toJson() => {'ghs': encodeValue(ghs)};
}
