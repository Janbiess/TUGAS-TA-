import 'package:flutter/material.dart';
import 'package:vehicle_radar/components/detail_vehicle.dart';

void showKendaraanTerdekatBottomSheet(
  BuildContext context,
  List<Map<String, dynamic>> data,
) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    builder: (context) {
      return Container(
        padding: const EdgeInsets.all(16),
        width: double.infinity,
        height: MediaQuery.of(context).size.height * 0.8,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Kendaraan Terdekat",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),
            Expanded(
              child: ListView.builder(
                itemCount: data.length,
                itemBuilder: (context, index) {
                  final vehicle = data[index];
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: ListTile(
                      title: Text(vehicle['detail']['plat_nomor'] ?? '-'),
                      subtitle: Text(vehicle['jarak'] ?? '-'),
                      trailing: IconButton(
                        icon: Icon(Icons.arrow_forward),
                        onPressed: () {
                          showDetailVehicleBottomSheet(context, vehicle);
                        },
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 50),
          ],
        ),
      );
    },
  );
}
