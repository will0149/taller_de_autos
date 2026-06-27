// Mock mode: always returns hardcoded data matching the PitStop design spec.
const _mockEnabled = true;

// ignore_for_file: unused_field
class VehicleAdapter {
  final String _baseUrl; // used when _mockEnabled is false

  VehicleAdapter(this._baseUrl);

  Future<List<Map<String, dynamic>>> getVehicles(String token) async {
    if (_mockEnabled) {
      return [
        {
          'id': 'v1',
          'brand': 'Toyota',
          'model': 'Land Cruiser',
          'trim': 'Prado',
          'year': 2021,
          'mileage_km': 68420,
          'engine': '2.8L Turbo Diésel',
          'fuel_type': 'Diésel',
          'transmission': 'Automático 6 vel.',
          'vin': 'JTEBH3FJ90X44712',
          'plate': 'ABC-1234',
          'color': 'Plata',
          'photo_url': null,
          'health_status': 'ok',
          'last_service_date': '14 Mar, 2026',
        },
        {
          'id': 'v2',
          'brand': 'Honda',
          'model': 'Civic',
          'trim': 'Sport',
          'year': 2022,
          'mileage_km': 32100,
          'engine': '1.5L Turbo',
          'fuel_type': 'Gasolina',
          'transmission': 'CVT',
          'vin': 'JHMFC1F37NX001234',
          'plate': 'HND-507',
          'color': 'Azul',
          'photo_url': null,
          'health_status': 'due_soon',
          'last_service_date': '02 Ene, 2026',
        },
        {
          'id': 'v3',
          'brand': 'Ford',
          'model': 'F-150',
          'trim': 'XLT',
          'year': 2019,
          'mileage_km': 95300,
          'engine': '3.5L EcoBoost V6',
          'fuel_type': 'Gasolina',
          'transmission': 'Automático 10 vel.',
          'vin': '1FTFW1E52KFA01234',
          'plate': 'TRK-882',
          'color': 'Blanco',
          'photo_url': null,
          'health_status': 'overdue',
          'last_service_date': '15 Jun, 2025',
        },
      ];
    }
    throw UnimplementedError('Real API not implemented');
  }

  Future<Map<String, dynamic>> addVehicle(
    String token,
    Map<String, dynamic> data,
  ) async {
    if (_mockEnabled) {
      return {...data, 'id': 'v${DateTime.now().millisecondsSinceEpoch}', 'health_status': 'ok'};
    }
    throw UnimplementedError('Real API not implemented');
  }
}
