class ApiEndpoints {
  // Base URL konfigurasi backend tim
  // Untuk emulator Android gunakan: http://10.0.2.2:5000/api
  // Untuk device nyata / jaringan lokal gunakan IP PC: http://192.168.x.x:5000/api
  // Untuk deployment (Render/Railway): https://your-backend.up.railway.app/api
  static const String baseUrl = 'http://10.0.2.2:5000/api';

  // Toggle mock data ketika backend belum selesai didevelop
  static const bool useMockData = true;

  // Auth Endpoints
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String profile = '/auth/profile';

  // Products Endpoints
  static const String products = '/products';
  static const String categories = '/categories';
}
