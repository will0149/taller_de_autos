// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'appointment_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CostLineDTO _$CostLineDTOFromJson(Map<String, dynamic> json) => CostLineDTO(
  description: json['description'] as String?,
  amount: (json['amount'] as num?)?.toDouble(),
  quantity: (json['quantity'] as num?)?.toInt(),
);

Map<String, dynamic> _$CostLineDTOToJson(CostLineDTO instance) =>
    <String, dynamic>{
      'description': instance.description,
      'amount': instance.amount,
      'quantity': instance.quantity,
    };

AppointmentCostDTO _$AppointmentCostDTOFromJson(Map<String, dynamic> json) =>
    AppointmentCostDTO(
      labor: (json['labor'] as List<dynamic>?)
          ?.map((e) => CostLineDTO.fromJson(e as Map<String, dynamic>))
          .toList(),
      parts: (json['parts'] as List<dynamic>?)
          ?.map((e) => CostLineDTO.fromJson(e as Map<String, dynamic>))
          .toList(),
      total: (json['total'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$AppointmentCostDTOToJson(AppointmentCostDTO instance) =>
    <String, dynamic>{
      'labor': instance.labor?.map((e) => e.toJson()).toList(),
      'parts': instance.parts?.map((e) => e.toJson()).toList(),
      'total': instance.total,
    };

AppointmentDTO _$AppointmentDTOFromJson(Map<String, dynamic> json) =>
    AppointmentDTO(
      id: json['id'] as String?,
      vehicleId: json['vehicle_id'] as String?,
      customerId: json['customer_id'] as String?,
      customerName: json['customer_name'] as String?,
      vehicleName: json['vehicle_name'] as String?,
      vehiclePlate: json['vehicle_plate'] as String?,
      serviceType: json['service_type'] as String?,
      date: json['date'] as String?,
      time: json['time'] as String?,
      status: json['status'] as String?,
      notes: json['notes'] as String?,
      estimatedPickup: json['estimated_pickup'] as String?,
      services: (json['services'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      cost: json['cost'] == null
          ? null
          : AppointmentCostDTO.fromJson(json['cost'] as Map<String, dynamic>),
      serviceMileageKm: (json['service_mileage_km'] as num?)?.toInt(),
      serviceDate: json['service_date'] as String?,
      rating: (json['rating'] as num?)?.toInt(),
      mechanicNotes: json['mechanic_notes'] as String?,
    );

Map<String, dynamic> _$AppointmentDTOToJson(AppointmentDTO instance) =>
    <String, dynamic>{
      'id': instance.id,
      'vehicle_id': instance.vehicleId,
      'customer_id': instance.customerId,
      'customer_name': instance.customerName,
      'vehicle_name': instance.vehicleName,
      'vehicle_plate': instance.vehiclePlate,
      'service_type': instance.serviceType,
      'date': instance.date,
      'time': instance.time,
      'status': instance.status,
      'notes': instance.notes,
      'estimated_pickup': instance.estimatedPickup,
      'services': instance.services,
      'cost': instance.cost?.toJson(),
      'service_mileage_km': instance.serviceMileageKm,
      'service_date': instance.serviceDate,
      'rating': instance.rating,
      'mechanic_notes': instance.mechanicNotes,
    };
