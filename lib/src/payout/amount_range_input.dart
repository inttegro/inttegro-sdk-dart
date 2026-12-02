part of '../../payout.dart';

/// Inclusive GHS payout range expressed in pesewas.
///
/// [min] and [max] are integral minor-unit amounts. [min] must not exceed
/// [max].
final class AmountRangeInput implements InttegroValue {
  /// Smallest permitted payout amount, in pesewas.
  final int min;

  /// Largest permitted payout amount, in pesewas.
  final int max;
  const AmountRangeInput({required this.min, required this.max});
  @override
  Map<String, Object?> toJson() => {'min': min, 'max': max};
}
