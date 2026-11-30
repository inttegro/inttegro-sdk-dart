part of '../../payout.dart';

/// A payout limit expressed in the currency's smallest unit.
final class LimitValue implements InttegroValue {
  final int value;
  const LimitValue({required this.value});
  factory LimitValue.fromJson(Map<String, Object?> json) =>
      LimitValue(value: json['value'] as int);
  @override
  Map<String, Object?> toJson() => {'value': value};
}
