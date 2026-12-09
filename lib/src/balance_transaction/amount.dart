part of '../../balance_transaction.dart';

/// A balance-transaction amount and its currency.
///
/// Payment transactions also expose [available], [pending], and [spent]. They
/// remain nullable here so refund and payout amount objects retain their
/// currency/value-only wire shape while zero partition values stay observable.
final class Amount implements InttegroValue {
  final int? available;
  final String currency;
  final int? pending;
  final int? spent;
  final int value;
  const Amount({
    this.available,
    required this.currency,
    this.pending,
    this.spent,
    required this.value,
  });
  factory Amount.fromJson(Map<String, Object?> json) => Amount(
        available: json["available"] == null
            ? null
            : (json["available"] as num).toInt(),
        currency: json["currency"] as String,
        pending:
            json["pending"] == null ? null : (json["pending"] as num).toInt(),
        spent: json["spent"] == null ? null : (json["spent"] as num).toInt(),
        value: (json["value"] as num).toInt(),
      );
  @override
  Map<String, Object?> toJson() => {
        if (available != null) "available": encodeValue(available),
        "currency": encodeValue(currency),
        if (pending != null) "pending": encodeValue(pending),
        if (spent != null) "spent": encodeValue(spent),
        "value": encodeValue(value),
      };
}
