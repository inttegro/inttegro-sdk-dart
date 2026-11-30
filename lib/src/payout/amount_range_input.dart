part of '../../payout.dart';

final class AmountRangeInput implements InttegroValue {
  final int min;
  final int max;
  const AmountRangeInput({required this.min, required this.max});
  @override
  Map<String, Object?> toJson() => {'min': min, 'max': max};
}
