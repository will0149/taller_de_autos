import '../../../data/entities/vehicle/vehicle_dto.dart';

enum VehicleStatus { initial, loading, loaded, error }

enum VehicleHealthStatus { ok, dueSoon, overdue }

extension VehicleHealthStatusParsing on String {
  VehicleHealthStatus toHealthStatus() {
    switch (this) {
      case 'due_soon':
        return VehicleHealthStatus.dueSoon;
      case 'overdue':
        return VehicleHealthStatus.overdue;
      default:
        return VehicleHealthStatus.ok;
    }
  }
}

class VehicleState {
  final VehicleStatus status;
  final List<VehicleDTO> vehicles;
  final VehicleDTO? selectedVehicle;
  final String? errorMessage;

  const VehicleState({
    required this.status,
    this.vehicles = const [],
    this.selectedVehicle,
    this.errorMessage,
  });

  VehicleState copyWith({
    VehicleStatus? status,
    List<VehicleDTO>? vehicles,
    VehicleDTO? selectedVehicle,
    String? errorMessage,
  }) {
    return VehicleState(
      status: status ?? this.status,
      vehicles: vehicles ?? this.vehicles,
      selectedVehicle: selectedVehicle ?? this.selectedVehicle,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  factory VehicleState.initial() =>
      const VehicleState(status: VehicleStatus.initial);

  factory VehicleState.loading() =>
      const VehicleState(status: VehicleStatus.loading);

  factory VehicleState.loaded(List<VehicleDTO> vehicles) =>
      VehicleState(status: VehicleStatus.loaded, vehicles: vehicles);

  factory VehicleState.error(String message) =>
      VehicleState(status: VehicleStatus.error, errorMessage: message);

  bool get isLoading => status == VehicleStatus.loading;
  bool get hasError => status == VehicleStatus.error;
  bool get isEmpty => status == VehicleStatus.loaded && vehicles.isEmpty;
}
