import 'package:vehicle_radar/services/api.dart';

Future<Map<String, dynamic>> login({
  required String name,
  required String platNomor,
  required String merk,
  required String tipe,
  required String warna,
}) async {
  // Simulate a network call
  await Future.delayed(Duration(seconds: 2));

  final response = await apiClient.post(
    "/register",
    data: {
      "nama": name,
      "plat_nomor": platNomor,
      "merk": merk,
      "tipe": tipe,
      "warna": warna,
    },
  );

  return response.data['data'];
}
