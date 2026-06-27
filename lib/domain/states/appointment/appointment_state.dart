import '../../../data/entities/appointment/appointment_dto.dart';

enum AppointmentStatus { initial, loading, loaded, error }

/// Customer-visible appointment status progression.
enum AppointmentJobStatus { scheduled, received, diagnosing, inRepair, ready, completed, pending }

extension AppointmentJobStatusParsing on String {
  AppointmentJobStatus toJobStatus() {
    switch (this) {
      case 'received':
        return AppointmentJobStatus.received;
      case 'diagnosing':
        return AppointmentJobStatus.diagnosing;
      case 'in_repair':
        return AppointmentJobStatus.inRepair;
      case 'ready':
        return AppointmentJobStatus.ready;
      case 'completed':
        return AppointmentJobStatus.completed;
      case 'pending':
        return AppointmentJobStatus.pending;
      default:
        return AppointmentJobStatus.scheduled;
    }
  }

  String toStatusLabel() {
    switch (this) {
      case 'received':
        return 'Recibido';
      case 'diagnosing':
        return 'Diagnóstico';
      case 'in_repair':
        return 'En reparación';
      case 'ready':
        return 'Listo';
      case 'completed':
        return 'Completado';
      case 'pending':
        return 'Pendiente';
      default:
        return 'Agendado';
    }
  }
}

class ScheduleDraft {
  final String? vehicleId;
  final String? serviceType;
  final String? date;
  final String? timeSlot;
  final String? notes;

  const ScheduleDraft({
    this.vehicleId,
    this.serviceType,
    this.date,
    this.timeSlot,
    this.notes,
  });

  ScheduleDraft copyWith({
    String? vehicleId,
    String? serviceType,
    String? date,
    String? timeSlot,
    String? notes,
  }) {
    return ScheduleDraft(
      vehicleId: vehicleId ?? this.vehicleId,
      serviceType: serviceType ?? this.serviceType,
      date: date ?? this.date,
      timeSlot: timeSlot ?? this.timeSlot,
      notes: notes ?? this.notes,
    );
  }
}

class AppointmentState {
  final AppointmentStatus status;
  final List<AppointmentDTO> appointments;
  final AppointmentDTO? selectedAppointment;
  final ScheduleDraft draft;
  final String? errorMessage;

  const AppointmentState({
    required this.status,
    this.appointments = const [],
    this.selectedAppointment,
    this.draft = const ScheduleDraft(),
    this.errorMessage,
  });

  AppointmentState copyWith({
    AppointmentStatus? status,
    List<AppointmentDTO>? appointments,
    AppointmentDTO? selectedAppointment,
    ScheduleDraft? draft,
    String? errorMessage,
  }) {
    return AppointmentState(
      status: status ?? this.status,
      appointments: appointments ?? this.appointments,
      selectedAppointment: selectedAppointment ?? this.selectedAppointment,
      draft: draft ?? this.draft,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  factory AppointmentState.initial() =>
      const AppointmentState(status: AppointmentStatus.initial);

  factory AppointmentState.loading() =>
      const AppointmentState(status: AppointmentStatus.loading);

  factory AppointmentState.loaded(List<AppointmentDTO> appointments) =>
      AppointmentState(status: AppointmentStatus.loaded, appointments: appointments);

  factory AppointmentState.error(String message) =>
      AppointmentState(status: AppointmentStatus.error, errorMessage: message);

  bool get isLoading => status == AppointmentStatus.loading;
  bool get hasError => status == AppointmentStatus.error;

  /// Upcoming appointment for the customer home screen.
  AppointmentDTO? get upcomingAppointment {
    final active = appointments.where(
      (a) => a.status != 'completed',
    );
    return active.isNotEmpty ? active.first : null;
  }
}
