// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NotificationDTO _$NotificationDTOFromJson(Map<String, dynamic> json) =>
    NotificationDTO(
      id: json['id'] as String?,
      type: json['type'] as String?,
      title: json['title'] as String?,
      body: json['body'] as String?,
      relativeTime: json['relative_time'] as String?,
      isRead: json['is_read'] as bool?,
      ctaLabel: json['cta_label'] as String?,
      ctaRoute: json['cta_route'] as String?,
    );

Map<String, dynamic> _$NotificationDTOToJson(NotificationDTO instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'title': instance.title,
      'body': instance.body,
      'relative_time': instance.relativeTime,
      'is_read': instance.isRead,
      'cta_label': instance.ctaLabel,
      'cta_route': instance.ctaRoute,
    };
