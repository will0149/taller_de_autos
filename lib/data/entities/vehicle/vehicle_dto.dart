import 'package:json_annotation/json_annotation.dart';

part 'vehicle_dto.g.dart';

@JsonSerializable(explicitToJson: true)
class VehicleDTO {
  @JsonKey(name: 'id')
  String? id;

  @JsonKey(name: 'brand')
  String? brand;

  @JsonKey(name: 'model')
  String? model;

  @JsonKey(name: 'trim')
  String? trim;

  @JsonKey(name: 'year')
  int? year;

  @JsonKey(name: 'mileage_km')
  int? mileageKm;

  @JsonKey(name: 'engine')
  String? engine;

  @JsonKey(name: 'fuel_type')
  String? fuelType;

  @JsonKey(name: 'transmission')
  String? transmission;

  @JsonKey(name: 'vin')
  String? vin;

  @JsonKey(name: 'plate')
  String? plate;

  @JsonKey(name: 'color')
  String? color;

  @JsonKey(name: 'photo_url')
  String? photoUrl;

  /// 'ok' | 'due_soon' | 'overdue'
  @JsonKey(name: 'health_status')
  String? healthStatus;

  @JsonKey(name: 'last_service_date')
  String? lastServiceDate;

  VehicleDTO({
    this.id,
    this.brand,
    this.model,
    this.trim,
    this.year,
    this.mileageKm,
    this.engine,
    this.fuelType,
    this.transmission,
    this.vin,
    this.plate,
    this.color,
    this.photoUrl,
    this.healthStatus,
    this.lastServiceDate,
  });

  factory VehicleDTO.fromJson(Map<String, dynamic> json) =>
      _$VehicleDTOFromJson(json);

  Map<String, dynamic> toJson() => _$VehicleDTOToJson(this);
}
