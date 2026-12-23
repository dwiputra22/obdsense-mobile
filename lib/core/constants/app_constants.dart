class AppConstants {
  static const String appName = 'RushSense AI';
  static const String appFileSlug = 'rushsense';

  static const String apiBaseUrl = 'https://rushsense-api-production.up.railway.app/api';

  static const Duration telemetryPollInterval = Duration(seconds: 2);
  static const Duration obdCommandTimeout = Duration(seconds: 3);
  static const Duration obdReconnectInterval = Duration(seconds: 5);

  static const String activeVehicleIdKey = 'active_vehicle_id';
  static const String activeVinKey = 'active_vin';

  /// Diisi saat build: --dart-define-from-file=dart_defines.json (tidak di-commit).
  static const String deviceApiKey = String.fromEnvironment('DEVICE_API_KEY');

  static const double highCoolantTempC = 100;
  static const double lowBatteryVoltage = 12.3;
}
