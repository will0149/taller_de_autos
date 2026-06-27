import 'package:json_annotation/json_annotation.dart';

part 'notification_dto.g.dart';

@JsonSerializable(explicitToJson: true)
class NotificationDTO {
  @JsonKey(name: 'id')
  String? id;

  /// 'maintenance' | 'ready' | 'status' | 'promo' | 'overdue'
  @JsonKey(name: 'type')
  String? type;

  @JsonKey(name: 'title')
  String? title;

  @JsonKey(name: 'body')
  String? body;

  @JsonKey(name: 'relative_time')
  String? relativeTime;

  @JsonKey(name: 'is_read')
  bool? isRead;

  @JsonKey(name: 'cta_label')
  String? ctaLabel;

  @JsonKey(name: 'cta_route')
  String? ctaRoute;

  NotificationDTO({
    this.id,
    this.type,
    this.title,
    this.body,
    this.relativeTime,
    this.isRead,
    this.ctaLabel,
    this.ctaRoute,
  });

  factory NotificationDTO.fromJson(Map<String, dynamic> json) =>
      _$NotificationDTOFromJson(json);

  Map<String, dynamic> toJson() => _$NotificationDTOToJson(this);
}
