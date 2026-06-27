// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'vehicle_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

VehicleDTO _$VehicleDTOFromJson(Map<String, dynamic> json) => VehicleDTO(
  id: json['id'] as String?,
  brand: json['brand'] as String?,
  model: json['model'] as String?,
  trim: json['trim'] as String?,
  year: (json['year'] as num?)?.toInt(),
  mileageKm: (json['mileage_km'] as num?)?.toInt(),
  engine: json['engine'] as String?,
  fuelType: json['fuel_type'] as String?,
  transmission: json['transmission'] as String?,
  vin: json['vin'] as String?,
  plate: json['plate'] as String?,
  color: json['color'] as String?,
  photoUrl: json['photo_url'] as String?,
  healthStatus: json['health_status'] as String?,
  lastServiceDate: json['last_service_date'] as String?,
);

Map<String, dynamic> _$VehicleDTOToJson(VehicleDTO instance) =>
    <String, dynamic>{
      'id': instance.id,
      'brand': instance.brand,
      'model': instance.model,
      'trim': instance.trim,
      'year': instance.year,
      'mileage_km': instance.mileageKm,
      'engine': instance.engine,
      'fuel_type': instance.fuelType,
      'transmission': instance.transmission,
      'vin': instance.vin,
      'plate': instance.plate,
      'color': instance.color,
      'photo_url': instance.photoUrl,
      'health_status': instance.healthStatus,
      'last_service_date': instance.lastServiceDate,
    };
