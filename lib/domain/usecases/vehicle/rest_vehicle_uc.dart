import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../data/datasources/remote/vehicle/vehicle_adapter.dart';
import '../../../data/entities/vehicle/vehicle_dto.dart';
import '../../logics/vehicle/vehicle_logic.dart';
import '../../states/vehicle/vehicle_state.dart';
import '../auth/rest_auth_uc.dart';

part 'rest_vehicle_uc.g.dart';

const _baseUrl = 'https://api.harpyregistry.com';

@Riverpod(keepAlive: true)
class RestVehicleUC extends _$RestVehicleUC {
  late final VehicleLogic _logic;

  @override
  Future<VehicleState> build() async {
    _logic = VehicleLogic(VehicleAdapter(_baseUrl));
    return VehicleState.initial();
  }

  Future<void> loadVehicles() async {
    final token = ref.read(restAuthUCProvider).value?.authToken ?? '';
    state = AsyncData(VehicleState.loading());
    try {
      final vehicles = await _logic.getVehicles(token);
      state = AsyncData(VehicleState.loaded(vehicles));
    } catch (_) {
      state = AsyncData(VehicleState.error('No se pudieron cargar los vehículos.'));
    }
  }

  Future<VehicleDTO?> addVehicle(Map<String, dynamic> data) async {
    final token = ref.read(restAuthUCProvider).value?.authToken ?? '';
    try {
      final vehicle = await _logic.addVehicle(token, data);
      final current = state.value?.vehicles ?? [];
      state = AsyncData(VehicleState.loaded([...current, vehicle]));
      return vehicle;
    } catch (_) {
      state = AsyncData(
        (state.value ?? VehicleState.initial()).copyWith(
          errorMessage: 'No se pudo agregar el vehículo.',
        ),
      );
      return null;
    }
  }

  void selectVehicle(VehicleDTO vehicle) {
    state = AsyncData(
      (state.value ?? VehicleState.initial()).copyWith(selectedVehicle: vehicle),
    );
  }
}
