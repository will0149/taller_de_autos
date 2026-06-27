import '../../../data/datasources/remote/appointment/appointment_adapter.dart';
import '../../../data/entities/appointment/appointment_dto.dart';

/// Stateless logic for appointment operations.
class AppointmentLogic {
  final AppointmentAdapter _adapter;

  AppointmentLogic(this._adapter);

  Future<List<AppointmentDTO>> getAppointments(String token) async {
    final raw = await _adapter.getAppointments(token);
    return raw.map(AppointmentDTO.fromJson).toList();
  }

  Future<AppointmentDTO> createAppointment(
    String token,
    Map<String, dynamic> data,
  ) async {
    final raw = await _adapter.createAppointment(token, data);
    return AppointmentDTO.fromJson(raw);
  }

  Future<void> updateStatus(
    String token,
    String appointmentId,
    String status,
  ) async {
    await _adapter.updateStatus(token, appointmentId, status);
  }

  Future<void> saveMechanicRecord(
    String token,
    String appointmentId,
    Map<String, dynamic> record,
  ) async {
    await _adapter.saveMechanicRecord(token, appointmentId, record);
  }
}
