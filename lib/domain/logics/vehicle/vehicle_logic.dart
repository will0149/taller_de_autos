import '../../../data/datasources/remote/vehicle/vehicle_adapter.dart';
import '../../../data/entities/vehicle/vehicle_dto.dart';

/// Stateless logic for vehicle operations.
///
/// Calls [VehicleAdapter] and returns domain objects, or throws on error.
class VehicleLogic {
  final VehicleAdapter _adapter;

  VehicleLogic(this._adapter);

  Future<List<VehicleDTO>> getVehicles(String token) async {
    final raw = await _adapter.getVehicles(token);
    return raw.map(VehicleDTO.fromJson).toList();
  }

  Future<VehicleDTO> addVehicle(String token, Map<String, dynamic> data) async {
    final raw = await _adapter.addVehicle(token, data);
    return VehicleDTO.fromJson(raw);
  }
}
