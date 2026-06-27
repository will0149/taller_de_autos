import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../data/datasources/remote/appointment/appointment_adapter.dart';
import '../../../data/entities/appointment/appointment_dto.dart';
import '../../logics/appointment/appointment_logic.dart';
import '../../states/appointment/appointment_state.dart';
import '../auth/rest_auth_uc.dart';

part 'rest_appointment_uc.g.dart';

const _baseUrl = 'https://api.harpyregistry.com';

@Riverpod(keepAlive: true)
class RestAppointmentUC extends _$RestAppointmentUC {
  late final AppointmentLogic _logic;

  @override
  Future<AppointmentState> build() async {
    _logic = AppointmentLogic(AppointmentAdapter(_baseUrl));
    return AppointmentState.initial();
  }

  Future<void> loadAppointments() async {
    final token = ref.read(restAuthUCProvider).value?.authToken ?? '';
    state = AsyncData(AppointmentState.loading());
    try {
      final appointments = await _logic.getAppointments(token);
      state = AsyncData(AppointmentState.loaded(appointments));
    } catch (_) {
      state = AsyncData(AppointmentState.error('No se pudieron cargar las citas.'));
    }
  }

  Future<AppointmentDTO?> createAppointment(Map<String, dynamic> data) async {
    final token = ref.read(restAuthUCProvider).value?.authToken ?? '';
    try {
      final appointment = await _logic.createAppointment(token, data);
      final current = state.value?.appointments ?? [];
      state = AsyncData(
        (state.value ?? AppointmentState.initial()).copyWith(
          appointments: [...current, appointment],
        ),
      );
      return appointment;
    } catch (_) {
      return null;
    }
  }

  Future<void> updateStatus(String appointmentId, String status) async {
    final token = ref.read(restAuthUCProvider).value?.authToken ?? '';
    try {
      await _logic.updateStatus(token, appointmentId, status);
      final updated = (state.value?.appointments ?? []).map((a) {
        return a.id == appointmentId ? AppointmentDTO.fromJson({...a.toJson(), 'status': status}) : a;
      }).toList();
      state = AsyncData(
        (state.value ?? AppointmentState.initial()).copyWith(appointments: updated),
      );
    } catch (_) {
      // Keep current state on failure
    }
  }

  Future<void> saveMechanicRecord(
    String appointmentId,
    Map<String, dynamic> record,
  ) async {
    final token = ref.read(restAuthUCProvider).value?.authToken ?? '';
    await _logic.saveMechanicRecord(token, appointmentId, record);
  }

  void updateDraft(ScheduleDraft draft) {
    state = AsyncData(
      (state.value ?? AppointmentState.initial()).copyWith(draft: draft),
    );
  }

  void selectAppointment(AppointmentDTO appointment) {
    state = AsyncData(
      (state.value ?? AppointmentState.initial()).copyWith(
        selectedAppointment: appointment,
      ),
    );
  }
}
