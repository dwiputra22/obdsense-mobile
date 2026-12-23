import 'package:dio/dio.dart';

/// Mengubah kegagalan AI Mechanic menjadi kalimat yang bisa dimengerti pengguna.
/// Teksnya diterjemahkan oleh widget Text (lihat translations_data.dart).
String aiMechanicErrorMessage(Object error) {
  if (error is! DioException) return 'Mekanik AI gagal memproses data. Coba lagi.';

  switch (error.type) {
    case DioExceptionType.connectionError:
    case DioExceptionType.connectionTimeout:
      return 'Tidak dapat terhubung ke server. Periksa koneksi internet Anda.';
    case DioExceptionType.sendTimeout:
    case DioExceptionType.receiveTimeout:
      return 'Mekanik AI terlalu lama merespons. Coba lagi sebentar.';
    default:
      break;
  }

  final response = error.response;
  final data = response?.data;
  switch (response?.statusCode) {
    case 401:
      return 'Aplikasi tidak diizinkan mengakses server. Perbarui aplikasi ke versi terbaru.';
    case 404:
      // Railway membalas 404 sendiri bila backend tidak aktif; 404 dari Laravel
      // berarti kendaraan ini belum terdaftar di server.
      if (response!.headers.value('x-railway-fallback') == 'true') {
        return 'Server sedang tidak aktif. Coba lagi nanti.';
      }
      return 'Kendaraan belum terdaftar di server. Sinkronkan dulu di Profil Kendaraan.';
    case 429:
      // Backend membedakan batas per menit dan kuota harian.
      final message = data is Map ? data['error'] : null;
      return message is String ? message : 'AI Mechanic sedang ramai - coba lagi sebentar.';
    case 502:
    case 503:
    case 504:
      return 'Layanan AI sedang bermasalah. Coba lagi sebentar.';
    case null:
      return 'Tidak dapat terhubung ke server. Periksa koneksi internet Anda.';
    default:
      return 'Mekanik AI gagal memproses data. Coba lagi.';
  }
}
