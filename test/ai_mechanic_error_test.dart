import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rushsenseai/core/i18n/app_language.dart';
import 'package:rushsenseai/core/i18n/translations.dart';
import 'package:rushsenseai/services/api/ai_mechanic_error.dart';

DioException _http(int status, {Object? data, Map<String, List<String>> headers = const {}}) {
  final options = RequestOptions(path: '/vehicles/1/ai-mechanic');
  return DioException.badResponse(
    statusCode: status,
    requestOptions: options,
    response: Response(requestOptions: options, statusCode: status, data: data, headers: Headers.fromMap(headers)),
  );
}

DioException _type(DioExceptionType type) =>
    DioException(requestOptions: RequestOptions(path: '/'), type: type);

void main() {
  tearDown(() => AppLanguage.current = AppLang.id);

  const quota = 'Kuota AI Mechanic hari ini sudah habis - coba lagi besok.';

  test('404 Railway dan 404 kendaraan dibedakan', () {
    expect(aiMechanicErrorMessage(_http(404, headers: {'x-railway-fallback': ['true']})), contains('Server sedang tidak aktif'));
    expect(aiMechanicErrorMessage(_http(404)), contains('Kendaraan belum terdaftar'));
  });

  test('429 memakai pesan backend, dengan cadangan bila bukan JSON', () {
    expect(aiMechanicErrorMessage(_http(429, data: {'error': quota})), quota);
    expect(aiMechanicErrorMessage(_http(429, data: '<html>')), contains('sedang ramai'));
  });

  test('semua pesan bebas teks teknis dan punya terjemahan Inggris', () {
    final errors = <Object>[
      for (final s in [401, 404, 422, 429, 500, 502, 503, 504]) _http(s),
      _http(404, headers: {'x-railway-fallback': ['true']}),
      _http(429, data: {'error': quota}),
      for (final t in DioExceptionType.values) _type(t),
      StateError('x'),
    ];
    for (final e in errors) {
      final message = aiMechanicErrorMessage(e);
      expect(message, isNot(contains('Exception')));
      AppLanguage.current = AppLang.en;
      expect(tr(message), isNot(message), reason: message);
      AppLanguage.current = AppLang.id;
      expect(tr(message), isNot(contains('AI Mechanic')));
    }
  });
}
