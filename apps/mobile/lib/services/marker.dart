abstract class MarkerService {
  static Future<Map<String, dynamic>?> getMyMarkerDetail() async {
    return {
      "id": 'me',
      "latitude": -5.3792850,
      "longitude": 105.252555,
      "heading": 5,
      "detail": {
        "nama": "Tito Alfarabi",
        "jenis_kendaraan": "MOBIL",
        "plat_nomor": "BE 1234 ABC",
        "warna": "SILVER",
        "merk": "DAIHATSU",
        "tipe": "XENIA",
      },
    };
  }

  static Future<List<Map<String, dynamic>>> getRealtimeMarkers() async {
    return [
      {
        "id": '1',
        "latitude": -5.3792850,
        "longitude": 105.252555,
        "heading": 5,
        "detail": {
          "nama": "Kendaraan 1",
          "jenis_kendaraan": "MOBIL",
          "plat_nomor": "B 1234 ABC",
          "warna": "MERAH",
          "merk": "TOYOTA",
          "tipe": "AVANZA",
        },
      },
      {
        "id": '2',
        "latitude": -5.3793850,
        "longitude": 105.253555,
        "heading": 33,
        "detail": {
          "nama": "Kendaraan 2",
          "jenis_kendaraan": "MOTOR",
          "plat_nomor": "B 1234 FGH",
          "warna": "MERAH",
          "merk": "HONDA",
          "tipe": "VARIO",
        },
      },
      {
        "id": '3',
        "latitude": -5.3791850,
        "longitude": 105.251555,
        "heading": 23,
        "detail": {
          "nama": "Kendaraan 3",
          "jenis_kendaraan": "MOBIL",
          "plat_nomor": "B 1234 ABC",
          "warna": "MERAH",
          "merk": "TOYOTA",
          "tipe": "AVANZA",
        },
      },
      {
        "id": '4',
        "latitude": -5.3791850,
        "longitude": 105.250555,
        "heading": 102,
        "detail": {
          "nama": "Kendaraan 4",
          "jenis_kendaraan": "MOBIL",
          "plat_nomor": "B 1234 ABC",
          "warna": "MERAH",
          "merk": "TOYOTA",
          "tipe": "AVANZA",
        },
      },
      {
        "id": '5',
        "latitude": -5.3785850,
        "longitude": 105.251555,
        "heading": 143,
        "detail": {
          "nama": "Kendaraan 5",
          "jenis_kendaraan": "MOBIL",
          "plat_nomor": "B 1234 ABC",
          "warna": "MERAH",
          "merk": "TOYOTA",
          "tipe": "AVANZA",
        },
      },
    ];
  }
}
