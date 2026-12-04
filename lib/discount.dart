/// Discounts and discount request models.
library;

import 'src/serialization.dart';
import 'inttegro.dart' as core;
import 'coupon.dart' show OfferProfile;
import 'money.dart' as money;

sealed class ConditionParams implements InttegroValue {
  const ConditionParams();
  factory ConditionParams.minimumOrderAmount(money.AmountParams amount) =
      MinimumOrderAmountConditionParams;
  factory ConditionParams.fromJson(Map<String, Object?> json) =>
      MinimumOrderAmountConditionParams(
        money.AmountParams.fromJson(
          (((json['minimum_order_amount'] as Map)['amount']) as Map)
              .cast<String, Object?>(),
        ),
      );
}

final class MinimumOrderAmountConditionParams extends ConditionParams {
  final money.AmountParams amount;
  const MinimumOrderAmountConditionParams(this.amount);
  @override
  Map<String, Object?> toJson() => {
        'type': 'minimum_order_amount',
        'minimum_order_amount': {'amount': amount.toJson()},
      };
}

final class Condition implements InttegroValue {
  final money.Amount amount;
  const Condition({required this.amount});
  factory Condition.fromJson(Map<String, Object?> json) => Condition(
        amount: money.Amount.fromJson(
          (((json['minimum_order_amount'] as Map)['amount']) as Map)
              .cast<String, Object?>(),
        ),
      );
  @override
  Map<String, Object?> toJson() => {
        'type': 'minimum_order_amount',
        'minimum_order_amount': {'amount': amount.toJson()},
      };
}

final class AppliesTo implements InttegroValue {
  final String type;
  final Map<String, Object?>? target;
  const AppliesTo(this.type, [this.target]);
  factory AppliesTo.fromJson(Map<String, Object?> json) => AppliesTo(
        json['type'] as String,
        json.entries
                .where((entry) => entry.key != 'type')
                .map((entry) => MapEntry(entry.key, entry.value))
                .isEmpty
            ? null
            : Map.fromEntries(
                json.entries.where((entry) => entry.key != 'type')),
      );
  @override
  Map<String, Object?> toJson() => {'type': type, ...?target};
}

sealed class BenefitParams implements InttegroValue {
  const BenefitParams();
  factory BenefitParams.percentOff(
    String percentage, {
    money.AmountParams? maximumAmount,
  }) = PercentOffBenefitParams;
  factory BenefitParams.amountOff(
    money.AmountParams amount, {
    required String application,
  }) = AmountOffBenefitParams;
  factory BenefitParams.fromJson(Map<String, Object?> json) {
    if (json['type'] == 'percent_off') {
      final value = (json['percent_off'] as Map).cast<String, Object?>();
      return PercentOffBenefitParams(
        value['percentage'] as String,
        maximumAmount: value['maximum_amount'] == null
            ? null
            : money.AmountParams.fromJson(
                (value['maximum_amount'] as Map).cast<String, Object?>(),
              ),
      );
    }
    final value = (json['amount_off'] as Map).cast<String, Object?>();
    return AmountOffBenefitParams(
      money.AmountParams.fromJson(
          (value['amount'] as Map).cast<String, Object?>()),
      application: value['application'] as String,
    );
  }
}

final class PercentOffBenefitParams extends BenefitParams {
  final String percentage;
  final money.AmountParams? maximumAmount;
  const PercentOffBenefitParams(this.percentage, {this.maximumAmount});
  @override
  Map<String, Object?> toJson() => {
        'type': 'percent_off',
        'percent_off': {
          'percentage': percentage,
          if (maximumAmount != null) 'maximum_amount': maximumAmount!.toJson(),
        },
      };
}

final class AmountOffBenefitParams extends BenefitParams {
  final money.AmountParams amount;
  final String application;
  const AmountOffBenefitParams(this.amount, {required this.application});
  @override
  Map<String, Object?> toJson() => {
        'type': 'amount_off',
        'amount_off': {'amount': amount.toJson(), 'application': application},
      };
}

final class Benefit implements InttegroValue {
  final String type;
  final Map<String, Object?> value;
  const Benefit({required this.type, required this.value});
  factory Benefit.fromJson(Map<String, Object?> json) {
    final type = json['type'] as String;
    return Benefit(
      type: type,
      value: (json[type] as Map).cast<String, Object?>(),
    );
  }
  @override
  Map<String, Object?> toJson() => {'type': type, type: value};
}

final class Discount implements InttegroValue {
  final String id;
  final OfferProfile profile;
  final List<Condition> conditions;
  final List<AppliesTo> appliesTo;
  final Benefit benefit;
  final bool active;
  final DateTime createdAt;
  final String? reference;
  final core.CustomData? customData;
  final DateTime? updatedAt;
  final DateTime? archivedAt;
  const Discount({
    required this.id,
    required this.profile,
    required this.conditions,
    required this.appliesTo,
    required this.benefit,
    required this.active,
    required this.createdAt,
    this.reference,
    this.customData,
    this.updatedAt,
    this.archivedAt,
  });
  factory Discount.fromJson(Map<String, Object?> json) => Discount(
        id: json['id'] as String,
        profile: OfferProfile.fromJson(
            (json['profile'] as Map).cast<String, Object?>()),
        conditions: (json['conditions'] as List)
            .map((item) =>
                Condition.fromJson((item as Map).cast<String, Object?>()))
            .toList(),
        appliesTo: (json['applies_to'] as List)
            .map((item) =>
                AppliesTo.fromJson((item as Map).cast<String, Object?>()))
            .toList(),
        benefit:
            Benefit.fromJson((json['benefit'] as Map).cast<String, Object?>()),
        active: json['active'] as bool,
        createdAt: decodeDateTime(json['created_at']),
        reference: json['reference'] as String?,
        customData: json['custom_data'] == null
            ? null
            : core.CustomData.fromJson(json['custom_data']),
        updatedAt: json['updated_at'] == null
            ? null
            : decodeDateTime(json['updated_at']),
        archivedAt: json['archived_at'] == null
            ? null
            : decodeDateTime(json['archived_at']),
      );
  @override
  Map<String, Object?> toJson() => {
        'id': id,
        'profile': profile.toJson(),
        'conditions': conditions.map((item) => item.toJson()).toList(),
        'applies_to': appliesTo.map((item) => item.toJson()).toList(),
        'benefit': benefit.toJson(),
        'active': active,
        'created_at': encodeValue(createdAt),
        if (reference != null) 'reference': reference,
        if (customData != null) 'custom_data': customData!.toJson(),
        if (updatedAt != null) 'updated_at': encodeValue(updatedAt),
        if (archivedAt != null) 'archived_at': encodeValue(archivedAt),
      };
}

final class CreateRequest implements InttegroValue {
  final OfferProfile profile;
  final List<ConditionParams> conditions;
  final List<AppliesTo> appliesTo;
  final BenefitParams benefit;
  final String? reference;
  final core.CustomDataInput? customData;
  const CreateRequest({
    required this.profile,
    required this.conditions,
    required this.appliesTo,
    required this.benefit,
    this.reference,
    this.customData,
  });
  factory CreateRequest.fromJson(Map<String, Object?> json) => CreateRequest(
        profile: OfferProfile.fromJson(
            (json['profile'] as Map).cast<String, Object?>()),
        conditions: (json['conditions'] as List)
            .map((item) =>
                ConditionParams.fromJson((item as Map).cast<String, Object?>()))
            .toList(),
        appliesTo: (json['applies_to'] as List)
            .map((item) =>
                AppliesTo.fromJson((item as Map).cast<String, Object?>()))
            .toList(),
        benefit: BenefitParams.fromJson(
            (json['benefit'] as Map).cast<String, Object?>()),
        reference: json['reference'] as String?,
        customData: json['custom_data'] == null
            ? null
            : core.CustomDataInput.fromJson(json['custom_data']),
      );
  @override
  Map<String, Object?> toJson() => {
        'profile': profile.toJson(),
        'conditions': conditions.map((item) => item.toJson()).toList(),
        'applies_to': appliesTo.map((item) => item.toJson()).toList(),
        'benefit': benefit.toJson(),
        if (reference != null) 'reference': reference,
        if (customData != null) 'custom_data': customData!.toJson(),
      };
}

final class LookupRequest implements InttegroValue {
  final String discountId;
  const LookupRequest({required this.discountId});
  factory LookupRequest.fromJson(Map<String, Object?> json) =>
      LookupRequest(discountId: json['discount_id'] as String);
  @override
  Map<String, Object?> toJson() => {'discount_id': discountId};
}

typedef ActionRequest = LookupRequest;

final class AssignCatalogTarget implements InttegroValue {
  final String type;
  final String id;
  const AssignCatalogTarget({required this.type, required this.id});
  factory AssignCatalogTarget.fromJson(Map<String, Object?> json) =>
      AssignCatalogTarget(
          type: json['type'] as String, id: json['id'] as String);
  @override
  Map<String, Object?> toJson() => {'type': type, 'id': id};
}

final class UpdateRequest implements InttegroValue {
  final String discountId;
  final OfferProfile? profile;
  final String? reference;
  final AssignCatalogTarget? assignCatalogTarget;
  const UpdateRequest({
    required this.discountId,
    this.profile,
    this.reference,
    this.assignCatalogTarget,
  });
  factory UpdateRequest.fromJson(Map<String, Object?> json) => UpdateRequest(
        discountId: json['discount_id'] as String,
        profile: json['profile'] == null
            ? null
            : OfferProfile.fromJson(
                (json['profile'] as Map).cast<String, Object?>()),
        reference: json['reference'] as String?,
        assignCatalogTarget: json['assign_catalog_target'] == null
            ? null
            : AssignCatalogTarget.fromJson(
                (json['assign_catalog_target'] as Map).cast<String, Object?>(),
              ),
      );
  @override
  Map<String, Object?> toJson() => {
        'discount_id': discountId,
        if (profile != null) 'profile': profile!.toJson(),
        if (reference != null) 'reference': reference,
        if (assignCatalogTarget != null)
          'assign_catalog_target': assignCatalogTarget!.toJson(),
      };
}

final class PageRequest implements InttegroValue {
  final int pageNumber;
  final int? pageSize;
  const PageRequest({required this.pageNumber, this.pageSize});
  factory PageRequest.fromJson(Map<String, Object?> json) => PageRequest(
        pageNumber: (json['page_number'] as num).toInt(),
        pageSize: (json['page_size'] as num?)?.toInt(),
      );
  @override
  Map<String, Object?> toJson() => {
        'page_number': pageNumber,
        if (pageSize != null) 'page_size': pageSize,
      };
}

final class Page implements InttegroValue {
  final int number;
  final int size;
  final List<Discount> discounts;
  const Page(
      {required this.number, required this.size, required this.discounts});
  factory Page.fromJson(Map<String, Object?> json) => Page(
        number: (json['number'] as num).toInt(),
        size: (json['size'] as num).toInt(),
        discounts: (json['discounts'] as List)
            .map((item) =>
                Discount.fromJson((item as Map).cast<String, Object?>()))
            .toList(),
      );
  @override
  Map<String, Object?> toJson() => {
        'number': number,
        'size': size,
        'discounts': discounts.map((item) => item.toJson()).toList(),
      };
}
