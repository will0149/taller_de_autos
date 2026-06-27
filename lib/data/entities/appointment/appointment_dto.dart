import 'package:json_annotation/json_annotation.dart';

part 'appointment_dto.g.dart';

@JsonSerializable(explicitToJson: true)
class CostLineDTO {
  @JsonKey(name: 'description')
  String? description;

  @JsonKey(name: 'amount')
  double? amount;

  @JsonKey(name: 'quantity')
  int? quantity;

  CostLineDTO({this.description, this.amount, this.quantity});

  factory CostLineDTO.fromJson(Map<String, dynamic> json) =>
      _$CostLineDTOFromJson(json);

  Map<String, dynamic> toJson() => _$CostLineDTOToJson(this);
}

@JsonSerializable(explicitToJson: true)
class AppointmentCostDTO {
  @JsonKey(name: 'labor')
  List<CostLineDTO>? labor;

  @JsonKey(name: 'parts')
  List<CostLineDTO>? parts;

  @JsonKey(name: 'total')
  double? total;

  AppointmentCostDTO({this.labor, this.parts, this.total});

  factory AppointmentCostDTO.fromJson(Map<String, dynamic> json) =>
      _$AppointmentCostDTOFromJson(json);

  Map<String, dynamic> toJson() => _$AppointmentCostDTOToJson(this);
}

@JsonSerializable(explicitToJson: true)
class AppointmentDTO {
  @JsonKey(name: 'id')
  String? id;

  @JsonKey(name: 'vehicle_id')
  String? vehicleId;

  @JsonKey(name: 'customer_id')
  String? customerId;

  @JsonKey(name: 'customer_name')
  String? customerName;

  @JsonKey(name: 'vehicle_name')
  String? vehicleName;

  @JsonKey(name: 'vehicle_plate')
  String? vehiclePlate;

  @JsonKey(name: 'service_type')
  String? serviceType;

  @JsonKey(name: 'date')
  String? date;

  @JsonKey(name: 'time')
  String? time;

  /// 'scheduled' | 'received' | 'diagnosing' | 'in_repair' | 'ready' | 'completed' | 'pending'
  @JsonKey(name: 'status')
  String? status;

  @JsonKey(name: 'notes')
  String? notes;

  @JsonKey(name: 'estimated_pickup')
  String? estimatedPickup;

  @JsonKey(name: 'services')
  List<String>? services;

  @JsonKey(name: 'cost')
  AppointmentCostDTO? cost;

  @JsonKey(name: 'service_mileage_km')
  int? serviceMileageKm;

  @JsonKey(name: 'service_date')
  String? serviceDate;

  @JsonKey(name: 'rating')
  int? rating;

  @JsonKey(name: 'mechanic_notes')
  String? mechanicNotes;

  AppointmentDTO({
    this.id,
    this.vehicleId,
    this.customerId,
    this.customerName,
    this.vehicleName,
    this.vehiclePlate,
    this.serviceType,
    this.date,
    this.time,
    this.status,
    this.notes,
    this.estimatedPickup,
    this.services,
    this.cost,
    this.serviceMileageKm,
    this.serviceDate,
    this.rating,
    this.mechanicNotes,
  });

  factory AppointmentDTO.fromJson(Map<String, dynamic> json) =>
      _$AppointmentDTOFromJson(json);

  Map<String, dynamic> toJson() => _$AppointmentDTOToJson(this);
}
