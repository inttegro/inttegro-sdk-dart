/// Promotions and promotion request models.
library;

import 'src/serialization.dart';
import 'inttegro.dart' as core;
import 'coupon.dart' as coupon_models;
import 'discount.dart' as discount_models;

enum TargetType implements InttegroValue {
  coupon,
  discount;

  factory TargetType.fromJson(Object? value) =>
      TargetType.values.byName(value as String);
  @override
  String toJson() => name;
}

enum Status implements InttegroValue {
  scheduled,
  inactive,
  active,
  ended;

  factory Status.fromJson(Object? value) =>
      Status.values.byName(value as String);
  @override
  String toJson() => name;
}

enum ActivationMode implements InttegroValue {
  automatic,
  manual;

  factory ActivationMode.fromJson(Object? value) =>
      ActivationMode.values.byName(value as String);
  @override
  String toJson() => name;
}

enum Visibility implements InttegroValue {
  publicVisibility('public'),
  privateVisibility('private');

  final String wireValue;

  const Visibility(this.wireValue);

  factory Visibility.fromJson(Object? value) => Visibility.values.firstWhere(
        (visibility) => visibility.wireValue == value,
        orElse: () => throw ArgumentError.value(
          value,
          'value',
          'unknown promotion visibility',
        ),
      );

  @override
  String toJson() => wireValue;
}

final class Schedule implements InttegroValue {
  final DateTime startsAt;
  final DateTime endsAt;
  final Visibility visibility;
  const Schedule({
    required this.startsAt,
    required this.endsAt,
    required this.visibility,
  });
  factory Schedule.fromJson(Map<String, Object?> json) => Schedule(
        startsAt: decodeDateTime(json['starts_at']),
        endsAt: decodeDateTime(json['ends_at']),
        visibility: Visibility.fromJson(json['visibility']),
      );
  @override
  Map<String, Object?> toJson() => {
        'starts_at': encodeValue(startsAt),
        'ends_at': encodeValue(endsAt),
        'visibility': visibility.toJson(),
      };
}

final class ScheduleParams implements InttegroValue {
  final DateTime startsAt;
  final DateTime? endsAt;
  final Visibility visibility;
  const ScheduleParams({
    required this.startsAt,
    this.endsAt,
    required this.visibility,
  });
  factory ScheduleParams.fromJson(Map<String, Object?> json) => ScheduleParams(
        startsAt: decodeDateTime(json['starts_at']),
        endsAt:
            json['ends_at'] == null ? null : decodeDateTime(json['ends_at']),
        visibility: Visibility.fromJson(json['visibility']),
      );
  @override
  Map<String, Object?> toJson() => {
        'starts_at': encodeValue(startsAt),
        if (endsAt != null) 'ends_at': encodeValue(endsAt),
        'visibility': visibility.toJson(),
      };
}

final class Activation implements InttegroValue {
  final ActivationMode mode;
  const Activation({required this.mode});
  factory Activation.fromJson(Map<String, Object?> json) =>
      Activation(mode: ActivationMode.fromJson(json['mode']));
  @override
  Map<String, Object?> toJson() => {'mode': mode.toJson()};
}

final class TargetReference implements InttegroValue {
  final String id;
  const TargetReference({required this.id});
  factory TargetReference.fromJson(Map<String, Object?> json) =>
      TargetReference(id: json['id'] as String);
  @override
  Map<String, Object?> toJson() => {'id': id};
}

final class ScheduleAdjustment implements InttegroValue {
  final String id;
  final DateTime previousEndsAt;
  final DateTime endsAt;
  final String direction;
  final DateTime createdAt;
  final String? reason;
  const ScheduleAdjustment({
    required this.id,
    required this.previousEndsAt,
    required this.endsAt,
    required this.direction,
    required this.createdAt,
    this.reason,
  });
  factory ScheduleAdjustment.fromJson(Map<String, Object?> json) =>
      ScheduleAdjustment(
        id: json['id'] as String,
        previousEndsAt: decodeDateTime(json['previous_ends_at']),
        endsAt: decodeDateTime(json['ends_at']),
        direction: json['direction'] as String,
        createdAt: decodeDateTime(json['created_at']),
        reason: json['reason'] as String?,
      );
  @override
  Map<String, Object?> toJson() => {
        'id': id,
        'previous_ends_at': encodeValue(previousEndsAt),
        'ends_at': encodeValue(endsAt),
        'direction': direction,
        'created_at': encodeValue(createdAt),
        if (reason != null) 'reason': reason,
      };
}

final class Promotion implements InttegroValue {
  final String id;
  final TargetType type;
  final coupon_models.OfferProfile profile;
  final Schedule schedule;
  final Activation activation;
  final int priority;
  final Status status;
  final DateTime createdAt;
  final TargetReference? coupon;
  final TargetReference? discount;
  final core.CustomData? customData;
  final DateTime? updatedAt;
  final DateTime? firstActivatedAt;
  final DateTime? activatedAt;
  final DateTime? deactivatedAt;
  final List<ScheduleAdjustment>? scheduleAdjustments;
  final DateTime? archivedAt;
  const Promotion({
    required this.id,
    required this.type,
    required this.profile,
    required this.schedule,
    required this.activation,
    required this.priority,
    required this.status,
    required this.createdAt,
    this.coupon,
    this.discount,
    this.customData,
    this.updatedAt,
    this.firstActivatedAt,
    this.activatedAt,
    this.deactivatedAt,
    this.scheduleAdjustments,
    this.archivedAt,
  });
  factory Promotion.fromJson(Map<String, Object?> json) => Promotion(
        id: json['id'] as String,
        type: TargetType.fromJson(json['type']),
        profile: coupon_models.OfferProfile.fromJson(
          (json['profile'] as Map).cast<String, Object?>(),
        ),
        schedule: Schedule.fromJson(
            (json['schedule'] as Map).cast<String, Object?>()),
        activation: Activation.fromJson(
          (json['activation'] as Map).cast<String, Object?>(),
        ),
        priority: (json['priority'] as num).toInt(),
        status: Status.fromJson(json['status']),
        createdAt: decodeDateTime(json['created_at']),
        coupon: json['coupon'] == null
            ? null
            : TargetReference.fromJson(
                (json['coupon'] as Map).cast<String, Object?>()),
        discount: json['discount'] == null
            ? null
            : TargetReference.fromJson(
                (json['discount'] as Map).cast<String, Object?>()),
        customData: json['custom_data'] == null
            ? null
            : core.CustomData.fromJson(json['custom_data']),
        updatedAt: json['updated_at'] == null
            ? null
            : decodeDateTime(json['updated_at']),
        firstActivatedAt: json['first_activated_at'] == null
            ? null
            : decodeDateTime(json['first_activated_at']),
        activatedAt: json['activated_at'] == null
            ? null
            : decodeDateTime(json['activated_at']),
        deactivatedAt: json['deactivated_at'] == null
            ? null
            : decodeDateTime(json['deactivated_at']),
        scheduleAdjustments: json['schedule_adjustments'] == null
            ? null
            : (json['schedule_adjustments'] as List)
                .map((item) => ScheduleAdjustment.fromJson(
                      (item as Map).cast<String, Object?>(),
                    ))
                .toList(),
        archivedAt: json['archived_at'] == null
            ? null
            : decodeDateTime(json['archived_at']),
      );
  @override
  Map<String, Object?> toJson() => {
        'id': id,
        'type': type.toJson(),
        'profile': profile.toJson(),
        'schedule': schedule.toJson(),
        'activation': activation.toJson(),
        'priority': priority,
        'status': status.toJson(),
        'created_at': encodeValue(createdAt),
        if (coupon != null) 'coupon': coupon!.toJson(),
        if (discount != null) 'discount': discount!.toJson(),
        if (customData != null) 'custom_data': customData!.toJson(),
        if (updatedAt != null) 'updated_at': encodeValue(updatedAt),
        if (firstActivatedAt != null)
          'first_activated_at': encodeValue(firstActivatedAt),
        if (activatedAt != null) 'activated_at': encodeValue(activatedAt),
        if (deactivatedAt != null) 'deactivated_at': encodeValue(deactivatedAt),
        if (scheduleAdjustments != null)
          'schedule_adjustments':
              scheduleAdjustments!.map((item) => item.toJson()).toList(),
        if (archivedAt != null) 'archived_at': encodeValue(archivedAt),
      };
}

final class CreateRequest implements InttegroValue {
  final TargetType type;
  final coupon_models.OfferProfile profile;
  final ScheduleParams schedule;
  final Activation activation;
  final int priority;
  final TargetReference? coupon;
  final TargetReference? discount;
  final core.CustomDataInput? customData;
  const CreateRequest({
    required this.type,
    required this.profile,
    required this.schedule,
    required this.activation,
    required this.priority,
    this.coupon,
    this.discount,
    this.customData,
  });
  factory CreateRequest.fromJson(Map<String, Object?> json) => CreateRequest(
        type: TargetType.fromJson(json['type']),
        profile: coupon_models.OfferProfile.fromJson(
          (json['profile'] as Map).cast<String, Object?>(),
        ),
        schedule: ScheduleParams.fromJson(
          (json['schedule'] as Map).cast<String, Object?>(),
        ),
        activation: Activation.fromJson(
          (json['activation'] as Map).cast<String, Object?>(),
        ),
        priority: (json['priority'] as num).toInt(),
        coupon: json['coupon'] == null
            ? null
            : TargetReference.fromJson(
                (json['coupon'] as Map).cast<String, Object?>()),
        discount: json['discount'] == null
            ? null
            : TargetReference.fromJson(
                (json['discount'] as Map).cast<String, Object?>()),
        customData: json['custom_data'] == null
            ? null
            : core.CustomDataInput.fromJson(json['custom_data']),
      );
  @override
  Map<String, Object?> toJson() => {
        'type': type.toJson(),
        'profile': profile.toJson(),
        'schedule': schedule.toJson(),
        'activation': activation.toJson(),
        'priority': priority,
        if (coupon != null) 'coupon': coupon!.toJson(),
        if (discount != null) 'discount': discount!.toJson(),
        if (customData != null) 'custom_data': customData!.toJson(),
      };
}

final class LookupRequest implements InttegroValue {
  final String promoId;
  const LookupRequest({required this.promoId});
  factory LookupRequest.fromJson(Map<String, Object?> json) =>
      LookupRequest(promoId: json['promo_id'] as String);
  @override
  Map<String, Object?> toJson() => {'promo_id': promoId};
}

typedef ActionRequest = LookupRequest;

final class UpdateRequest implements InttegroValue {
  final String promoId;
  final coupon_models.OfferProfile? profile;
  final ScheduleParams? schedule;
  final Activation? activation;
  final int? priority;
  final core.CustomDataInput? customData;
  const UpdateRequest({
    required this.promoId,
    this.profile,
    this.schedule,
    this.activation,
    this.priority,
    this.customData,
  });
  factory UpdateRequest.fromJson(Map<String, Object?> json) => UpdateRequest(
        promoId: json['promo_id'] as String,
        profile: json['profile'] == null
            ? null
            : coupon_models.OfferProfile.fromJson(
                (json['profile'] as Map).cast<String, Object?>(),
              ),
        schedule: json['schedule'] == null
            ? null
            : ScheduleParams.fromJson(
                (json['schedule'] as Map).cast<String, Object?>(),
              ),
        activation: json['activation'] == null
            ? null
            : Activation.fromJson(
                (json['activation'] as Map).cast<String, Object?>(),
              ),
        priority: (json['priority'] as num?)?.toInt(),
        customData: json['custom_data'] == null
            ? null
            : core.CustomDataInput.fromJson(json['custom_data']),
      );
  @override
  Map<String, Object?> toJson() => {
        'promo_id': promoId,
        if (profile != null) 'profile': profile!.toJson(),
        if (schedule != null) 'schedule': schedule!.toJson(),
        if (activation != null) 'activation': activation!.toJson(),
        if (priority != null) 'priority': priority,
        if (customData != null) 'custom_data': customData!.toJson(),
      };
}

final class AdjustScheduleRequest implements InttegroValue {
  final String promoId;
  final DateTime endsAt;
  final String? reason;
  const AdjustScheduleRequest({
    required this.promoId,
    required this.endsAt,
    this.reason,
  });
  factory AdjustScheduleRequest.fromJson(Map<String, Object?> json) =>
      AdjustScheduleRequest(
        promoId: json['promo_id'] as String,
        endsAt: decodeDateTime(json['ends_at']),
        reason: json['reason'] as String?,
      );
  @override
  Map<String, Object?> toJson() => {
        'promo_id': promoId,
        'ends_at': encodeValue(endsAt),
        if (reason != null) 'reason': reason,
      };
}

final class PageRequest implements InttegroValue {
  final int pageNumber;
  final int? pageSize;
  final bool? includeTargets;
  final TargetType? targetType;
  final String? targetId;
  const PageRequest({
    required this.pageNumber,
    this.pageSize,
    this.includeTargets,
    this.targetType,
    this.targetId,
  });
  factory PageRequest.fromJson(Map<String, Object?> json) => PageRequest(
        pageNumber: (json['page_number'] as num).toInt(),
        pageSize: (json['page_size'] as num?)?.toInt(),
        includeTargets: json['include_targets'] as bool?,
        targetType: json['target_type'] == null
            ? null
            : TargetType.fromJson(json['target_type']),
        targetId: json['target_id'] as String?,
      );
  @override
  Map<String, Object?> toJson() => {
        'page_number': pageNumber,
        if (pageSize != null) 'page_size': pageSize,
        if (includeTargets != null) 'include_targets': includeTargets,
        if (targetType != null) 'target_type': targetType!.toJson(),
        if (targetId != null) 'target_id': targetId,
      };
}

final class Page implements InttegroValue {
  final int number;
  final int size;
  final List<Promotion> promos;
  final List<coupon_models.Coupon> coupons;
  final List<discount_models.Discount> discounts;
  const Page({
    required this.number,
    required this.size,
    required this.promos,
    required this.coupons,
    required this.discounts,
  });
  factory Page.fromJson(Map<String, Object?> json) => Page(
        number: (json['number'] as num).toInt(),
        size: (json['size'] as num).toInt(),
        promos: (json['promos'] as List)
            .map((item) =>
                Promotion.fromJson((item as Map).cast<String, Object?>()))
            .toList(),
        coupons: (json['coupons'] as List)
            .map((item) => coupon_models.Coupon.fromJson(
                (item as Map).cast<String, Object?>()))
            .toList(),
        discounts: (json['discounts'] as List)
            .map((item) => discount_models.Discount.fromJson(
                (item as Map).cast<String, Object?>()))
            .toList(),
      );
  @override
  Map<String, Object?> toJson() => {
        'number': number,
        'size': size,
        'promos': promos.map((item) => item.toJson()).toList(),
        'coupons': coupons.map((item) => item.toJson()).toList(),
        'discounts': discounts.map((item) => item.toJson()).toList(),
      };
}
