import 'package:vehicle_radar/services/api.dart';

abstract class MarkerService {
  static Future<Map<String, dynamic>?> getMyMarkerDetail() async {
    return {
      "id": 'me',
      "latitude": -5.3792850,
      "longitude": 105.252555,
      "heading": 5,
      "detail": {
        "nama": "Tito Alfarabi",
        "plat_nomor": "BE 1234 ABC",
        "warna": "SILVER",
        "merk": "DAIHATSU",
        "tipe": "XENIA",
      },
    };
  }

  static Future<List<Map<String, dynamic>>> getRealtimeMarkers({
    required double latitude,
    required double longitude,
    required double heading,
  }) async {
    final response = await apiClient.post(
      '/update-locations',
      data: {"latitude": latitude, "longitude": longitude, "heading": heading},
    );
    final data = List<Map<String, dynamic>>.from(
      response.data['data']['locations'],
    );
    return data.map((item) {
      return {
        "id": item['id'],
        "latitude": item['latitude'],
        "longitude": item['longitude'],
        "heading": item['heading'],
        "detail": {
          "nama": item['nama'],
          "plat_nomor": item['plat_nomor'],
          "warna": item['warna'],
          "merk": item['merk'],
          "tipe": item['tipe'],
        },
      };
    }).toList();

    // return [
    //   {
    //     "id": '1',
    //     "latitude": -5.3792850,
    //     "longitude": 105.252555,
    //     "heading": 5,
    //     "detail": {
    //       "nama": "Kendaraan 1",
    //       "plat_nomor": "B 1234 ABC",
    //       "warna": "MERAH",
    //       "merk": "TOYOTA",
    //       "tipe": "AVANZA",
    //     },
    //   },
    //   {
    //     "id": '2',
    //     "latitude": -5.3793850,
    //     "longitude": 105.253555,
    //     "heading": 33,
    //     "detail": {
    //       "nama": "Kendaraan 2",
    //       "plat_nomor": "B 1234 FGH",
    //       "warna": "MERAH",
    //       "merk": "HONDA",
    //       "tipe": "VARIO",
    //     },
    //   },
    //   {
    //     "id": '3',
    //     "latitude": -5.3791850,
    //     "longitude": 105.251555,
    //     "heading": 23,
    //     "detail": {
    //       "nama": "Kendaraan 3",
    //       "plat_nomor": "B 1234 ABC",
    //       "warna": "MERAH",
    //       "merk": "TOYOTA",
    //       "tipe": "AVANZA",
    //     },
    //   },
    //   {
    //     "id": '4',
    //     "latitude": -5.3791850,
    //     "longitude": 105.250555,
    //     "heading": 102,
    //     "detail": {
    //       "nama": "Kendaraan 4",
    //       "plat_nomor": "B 1234 ABC",
    //       "warna": "MERAH",
    //       "merk": "TOYOTA",
    //       "tipe": "AVANZA",
    //     },
    //   },
    //   {
    //     "id": '5',
    //     "latitude": -5.3785850,
    //     "longitude": 105.251555,
    //     "heading": 143,
    //     "detail": {
    //       "nama": "Kendaraan 5",
    //       "plat_nomor": "B 1234 ABC",
    //       "warna": "MERAH",
    //       "merk": "TOYOTA",
    //       "tipe": "AVANZA",
    //     },
    //   },
    // ];
  }
}
