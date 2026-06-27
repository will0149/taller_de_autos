// Mock mode: always returns hardcoded data matching the PitStop design spec.
const _mockEnabled = true;

// ignore_for_file: unused_field
class AppointmentAdapter {
  final String _baseUrl; // used when _mockEnabled is false

  AppointmentAdapter(this._baseUrl);

  Future<List<Map<String, dynamic>>> getAppointments(String token) async {
    if (_mockEnabled) {
      return [
        {
          'id': 'a1',
          'vehicle_id': 'v1',
          'customer_id': 'u1',
          'customer_name': 'Marcus Reyes',
          'vehicle_name': 'Toyota Land Cruiser',
          'vehicle_plate': 'ABC-1234',
          'service_type': 'Cambio de aceite e inspección',
          'date': '2 Jul, 2026',
          'time': '9:30 AM',
          'status': 'in_progress',
          'notes': null,
          'estimated_pickup': '2:30 PM',
          'services': ['Cambio de aceite y filtro', 'Inspección multipunto'],
          'cost': {
            'labor': [
              {'description': 'Cambio de aceite', 'amount': 45.0, 'quantity': 1},
              {'description': 'Inspección multipunto', 'amount': 30.0, 'quantity': 1},
            ],
            'parts': [
              {'description': 'Aceite sintético', 'amount': 108.0, 'quantity': 6},
              {'description': 'Filtro de aceite', 'amount': 18.0, 'quantity': 1},
            ],
            'total': 201.0,
          },
          'service_mileage_km': 68420,
          'service_date': '2 Jul, 2026',
          'rating': null,
          'mechanic_notes': 'Revisión en proceso. Se detectó desgaste leve en pastillas delanteras — se notificará al cliente.',
        },
        {
          'id': 'a2',
          'vehicle_id': 'v2',
          'customer_id': 'u2',
          'customer_name': 'Diana Cho',
          'vehicle_name': 'Honda Civic',
          'vehicle_plate': 'HND-507',
          'service_type': 'Frenos',
          'date': '2 Jul, 2026',
          'time': '10:15 AM',
          'status': 'pending',
          'notes': null,
          'estimated_pickup': null,
          'services': ['Revisión de frenos'],
          'cost': null,
          'service_mileage_km': null,
          'service_date': null,
          'rating': null,
          'mechanic_notes': null,
        },
        {
          'id': 'a3',
          'vehicle_id': 'v3',
          'customer_id': 'u3',
          'customer_name': 'Sam Okoro',
          'vehicle_name': 'Ford F-150',
          'vehicle_plate': 'TRK-882',
          'service_type': 'Carga de AC',
          'date': '2 Jul, 2026',
          'time': '11:00 AM',
          'status': 'completed',
          'notes': null,
          'estimated_pickup': '1:00 PM',
          'services': ['Recarga de refrigerante AC'],
          'cost': {
            'labor': [{'description': 'Recarga de AC', 'amount': 60.0, 'quantity': 1}],
            'parts': [{'description': 'Refrigerante R134a', 'amount': 35.0, 'quantity': 1}],
            'total': 95.0,
          },
          'service_mileage_km': 95300,
          'service_date': '2 Jul, 2026',
          'rating': 5,
          'mechanic_notes': null,
        },
        {
          'id': 'a4',
          'vehicle_id': 'v4',
          'customer_id': 'u4',
          'customer_name': 'Priya Nair',
          'vehicle_name': 'Mazda CX-5',
          'vehicle_plate': 'MZD-441',
          'service_type': 'Rotación de llantas',
          'date': '2 Jul, 2026',
          'time': '1:30 PM',
          'status': 'pending',
          'notes': null,
          'estimated_pickup': null,
          'services': ['Rotación de llantas'],
          'cost': null,
          'service_mileage_km': null,
          'service_date': null,
          'rating': null,
          'mechanic_notes': null,
        },
      ];
    }
    throw UnimplementedError('Real API not implemented');
  }

  Future<Map<String, dynamic>> createAppointment(
    String token,
    Map<String, dynamic> data,
  ) async {
    if (_mockEnabled) {
      return {...data, 'id': 'a${DateTime.now().millisecondsSinceEpoch}', 'status': 'scheduled'};
    }
    throw UnimplementedError('Real API not implemented');
  }

  Future<void> updateStatus(String token, String appointmentId, String status) async {
    if (_mockEnabled) return;
    throw UnimplementedError('Real API not implemented');
  }

  Future<void> saveMechanicRecord(
    String token,
    String appointmentId,
    Map<String, dynamic> record,
  ) async {
    if (_mockEnabled) return;
    throw UnimplementedError('Real API not implemented');
  }
}
