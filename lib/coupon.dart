/// Coupons and coupon request models.
library;

import 'src/serialization.dart';
import 'inttegro.dart' as core;
import 'money.dart' as money;

final class OfferProfile implements InttegroValue {
  final String name;
  final String? about;
  const OfferProfile({required this.name, this.about});
  factory OfferProfile.fromJson(Map<String, Object?> json) => OfferProfile(
        name: json['name'] as String,
        about: json['about'] as String?,
      );
  @override
  Map<String, Object?> toJson() => {
        'name': name,
        if (about != null) 'about': about,
      };
}

sealed class BenefitParams implements InttegroValue {
  const BenefitParams();
  factory BenefitParams.percentOff(String percentage) = PercentOffBenefitParams;
  factory BenefitParams.amountOff(money.AmountParams amount) =
      AmountOffBenefitParams;
  factory BenefitParams.fromJson(Map<String, Object?> json) {
    return switch (json['type']) {
      'percent_off' => PercentOffBenefitParams(
          ((json['percent_off'] as Map)['percentage']) as String,
        ),
      'amount_off' => AmountOffBenefitParams(
          money.AmountParams.fromJson(
            (((json['amount_off'] as Map)['amount']) as Map)
                .cast<String, Object?>(),
          ),
        ),
      _ => throw ArgumentError.value(
          json['type'], 'type', 'unknown coupon benefit'),
    };
  }
}

final class PercentOffBenefitParams extends BenefitParams {
  final String percentage;
  const PercentOffBenefitParams(this.percentage);
  @override
  Map<String, Object?> toJson() => {
        'type': 'percent_off',
        'percent_off': {'percentage': percentage},
      };
}

final class AmountOffBenefitParams extends BenefitParams {
  final money.AmountParams amount;
  const AmountOffBenefitParams(this.amount);
  @override
  Map<String, Object?> toJson() => {
        'type': 'amount_off',
        'amount_off': {'amount': amount.toJson()},
      };
}

sealed class Benefit implements InttegroValue {
  const Benefit();
  factory Benefit.fromJson(Map<String, Object?> json) {
    return switch (json['type']) {
      'percent_off' => PercentOffBenefit(
          ((json['percent_off'] as Map)['percentage']) as String,
        ),
      'amount_off' => AmountOffBenefit(
          money.Amount.fromJson(
            (((json['amount_off'] as Map)['amount']) as Map)
                .cast<String, Object?>(),
          ),
        ),
      _ => throw ArgumentError.value(
          json['type'], 'type', 'unknown coupon benefit'),
    };
  }
}

final class PercentOffBenefit extends Benefit {
  final String percentage;
  const PercentOffBenefit(this.percentage);
  @override
  Map<String, Object?> toJson() => {
        'type': 'percent_off',
        'percent_off': {'percentage': percentage},
      };
}

final class AmountOffBenefit extends Benefit {
  final money.Amount amount;
  const AmountOffBenefit(this.amount);
  @override
  Map<String, Object?> toJson() => {
        'type': 'amount_off',
        'amount_off': {'amount': amount.toJson()},
      };
}

final class PromoDefaults implements InttegroValue {
  final int durationValue;
  final String durationUnit;
  const PromoDefaults({required this.durationValue, this.durationUnit = 'day'});
  factory PromoDefaults.fromJson(Map<String, Object?> json) {
    final duration = (json['duration'] as Map).cast<String, Object?>();
    return PromoDefaults(
      durationValue: (duration['value'] as num).toInt(),
      durationUnit: duration['unit'] as String,
    );
  }
  @override
  Map<String, Object?> toJson() => {
        'duration': {'value': durationValue, 'unit': durationUnit},
      };
}

final class Coupon implements InttegroValue {
  final String id;
  final String code;
  final OfferProfile profile;
  final bool active;
  final List<Benefit> benefits;
  final PromoDefaults promoDefaults;
  final DateTime createdAt;
  final String? reference;
  final core.CustomData? customData;
  final DateTime? updatedAt;
  final DateTime? archivedAt;
  const Coupon({
    required this.id,
    required this.code,
    required this.profile,
    required this.active,
    required this.benefits,
    required this.promoDefaults,
    required this.createdAt,
    this.reference,
    this.customData,
    this.updatedAt,
    this.archivedAt,
  });
  factory Coupon.fromJson(Map<String, Object?> json) => Coupon(
        id: json['id'] as String,
        code: json['code'] as String,
        profile: OfferProfile.fromJson(
            (json['profile'] as Map).cast<String, Object?>()),
        active: json['active'] as bool,
        benefits: (json['benefits'] as List)
            .map((item) =>
                Benefit.fromJson((item as Map).cast<String, Object?>()))
            .toList(),
        promoDefaults: PromoDefaults.fromJson(
          (json['promo_defaults'] as Map).cast<String, Object?>(),
        ),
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
        'code': code,
        'profile': profile.toJson(),
        'active': active,
        'benefits': benefits.map((item) => item.toJson()).toList(),
        'promo_defaults': promoDefaults.toJson(),
        'created_at': encodeValue(createdAt),
        if (reference != null) 'reference': reference,
        if (customData != null) 'custom_data': customData!.toJson(),
        if (updatedAt != null) 'updated_at': encodeValue(updatedAt),
        if (archivedAt != null) 'archived_at': encodeValue(archivedAt),
      };
}

final class CreateRequest implements InttegroValue {
  final String code;
  final OfferProfile profile;
  final List<BenefitParams> benefits;
  final PromoDefaults promoDefaults;
  final String? reference;
  final core.CustomDataInput? customData;
  const CreateRequest({
    required this.code,
    required this.profile,
    required this.benefits,
    required this.promoDefaults,
    this.reference,
    this.customData,
  });
  factory CreateRequest.fromJson(Map<String, Object?> json) => CreateRequest(
        code: json['code'] as String,
        profile: OfferProfile.fromJson(
            (json['profile'] as Map).cast<String, Object?>()),
        benefits: (json['benefits'] as List)
            .map((item) =>
                BenefitParams.fromJson((item as Map).cast<String, Object?>()))
            .toList(),
        promoDefaults: PromoDefaults.fromJson(
          (json['promo_defaults'] as Map).cast<String, Object?>(),
        ),
        reference: json['reference'] as String?,
        customData: json['custom_data'] == null
            ? null
            : core.CustomDataInput.fromJson(json['custom_data']),
      );
  @override
  Map<String, Object?> toJson() => {
        'code': code,
        'profile': profile.toJson(),
        'benefits': benefits.map((item) => item.toJson()).toList(),
        'promo_defaults': promoDefaults.toJson(),
        if (reference != null) 'reference': reference,
        if (customData != null) 'custom_data': customData!.toJson(),
      };
}

final class LookupRequest implements InttegroValue {
  final String couponId;
  const LookupRequest({required this.couponId});
  factory LookupRequest.fromJson(Map<String, Object?> json) =>
      LookupRequest(couponId: json['coupon_id'] as String);
  @override
  Map<String, Object?> toJson() => {'coupon_id': couponId};
}

typedef ActionRequest = LookupRequest;

final class UpdateRequest implements InttegroValue {
  final String couponId;
  final OfferProfile? profile;
  final String? reference;
  final PromoDefaults? promoDefaults;
  const UpdateRequest({
    required this.couponId,
    this.profile,
    this.reference,
    this.promoDefaults,
  });
  factory UpdateRequest.fromJson(Map<String, Object?> json) => UpdateRequest(
        couponId: json['coupon_id'] as String,
        profile: json['profile'] == null
            ? null
            : OfferProfile.fromJson(
                (json['profile'] as Map).cast<String, Object?>()),
        reference: json['reference'] as String?,
        promoDefaults: json['promo_defaults'] == null
            ? null
            : PromoDefaults.fromJson(
                (json['promo_defaults'] as Map).cast<String, Object?>(),
              ),
      );
  @override
  Map<String, Object?> toJson() => {
        'coupon_id': couponId,
        if (profile != null) 'profile': profile!.toJson(),
        if (reference != null) 'reference': reference,
        if (promoDefaults != null) 'promo_defaults': promoDefaults!.toJson(),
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
  final List<Coupon> coupons;
  const Page({required this.number, required this.size, required this.coupons});
  factory Page.fromJson(Map<String, Object?> json) => Page(
        number: (json['number'] as num).toInt(),
        size: (json['size'] as num).toInt(),
        coupons: (json['coupons'] as List)
            .map((item) =>
                Coupon.fromJson((item as Map).cast<String, Object?>()))
            .toList(),
      );
  @override
  Map<String, Object?> toJson() => {
        'number': number,
        'size': size,
        'coupons': coupons.map((item) => item.toJson()).toList(),
      };
}
