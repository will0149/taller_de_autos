// Mock mode: always returns hardcoded data matching the PitStop design spec.
const _mockEnabled = true;

// ignore_for_file: unused_field
class NotificationAdapter {
  final String _baseUrl; // used when _mockEnabled is false

  NotificationAdapter(this._baseUrl);

  Future<List<Map<String, dynamic>>> getNotifications(String token) async {
    if (_mockEnabled) {
      return [
        {
          'id': 'n1',
          'type': 'maintenance',
          'title': 'Cambio de aceite pendiente',
          'body': 'Tu Toyota Prado alcanzó 5,000 km desde el último servicio.',
          'relative_time': 'Ahora',
          'is_read': false,
          'cta_label': 'Agendar ahora',
          'cta_route': '/customer/schedule',
        },
        {
          'id': 'n2',
          'type': 'ready',
          'title': 'Vehículo listo',
          'body': 'Tu Land Cruiser está listo para recoger en el taller.',
          'relative_time': 'Hace 2h',
          'is_read': false,
          'cta_label': null,
          'cta_route': null,
        },
        {
          'id': 'n3',
          'type': 'status',
          'title': 'Actualización de estado',
          'body': 'Tu cita pasó a "En reparación". El mecánico ya trabaja en tu vehículo.',
          'relative_time': 'Hace 5h',
          'is_read': true,
          'cta_label': null,
          'cta_route': null,
        },
        {
          'id': 'n4',
          'type': 'promo',
          'title': '20% de descuento en aceite',
          'body': 'Esta semana: 20% off en cambio de aceite para todos nuestros clientes.',
          'relative_time': 'Hace 1d',
          'is_read': true,
          'cta_label': null,
          'cta_route': null,
        },
        {
          'id': 'n5',
          'type': 'overdue',
          'title': 'Mantenimiento vencido — F-150',
          'body': 'Tu Ford F-150 lleva más de 10,000 km sin servicio. Agenda pronto.',
          'relative_time': 'Hace 3d',
          'is_read': false,
          'cta_label': 'Agendar ahora',
          'cta_route': '/customer/schedule',
        },
      ];
    }
    throw UnimplementedError('Real API not implemented');
  }

  Future<void> markAllRead(String token) async {
    if (_mockEnabled) return;
    throw UnimplementedError('Real API not implemented');
  }
}
