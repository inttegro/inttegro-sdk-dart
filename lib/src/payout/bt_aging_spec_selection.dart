part of '../../payout.dart';

final class BTAgingSpecSelection implements InttegroValue {
  final BTAgingSpecId id;
  const BTAgingSpecSelection({required this.id});
  @override
  Map<String, Object?> toJson() => {'id': encodeValue(id)};
}
