part of '../../payout.dart';

/// Inclusive payout amount range.
final class AmountLimits implements InttegroValue {
  final LimitValue min;
  final LimitValue max;

  const AmountLimits({required this.min, required this.max});

  factory AmountLimits.fromJson(Map<String, Object?> json) => AmountLimits(
        min: LimitValue.fromJson(
          (json['min'] as Map).cast<String, Object?>(),
        ),
        max: LimitValue.fromJson(
          (json['max'] as Map).cast<String, Object?>(),
        ),
      );

  @override
  Map<String, Object?> toJson() => {
        'min': encodeValue(min),
        'max': encodeValue(max),
      };
}
