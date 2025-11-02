
import 'package:flutter/material.dart';

class DonneesMeteoWidget extends StatelessWidget {
  final Map<String, dynamic> donneesMeteo;

  const DonneesMeteoWidget({super.key, required this.donneesMeteo});

  @override
  Widget build(BuildContext context) {
    final double temperature = donneesMeteo['main']['temp'];
    final String description = donneesMeteo['weather'][0]['description'];
    final String ville = donneesMeteo['name'];
    final String iconCode = donneesMeteo['weather'][0]['icon'];
    final String iconUrl = 'https://openweathermap.org/img/wn/$iconCode@2x.png';

    return Container(
      decoration: BoxDecoration(
        color: const Color.fromARGB(68, 255, 255, 255),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color.fromARGB(148, 255, 255, 255)),
      ),
      margin: const EdgeInsets.symmetric(vertical: 10),
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          Text(ville,
              style: const TextStyle(
                  fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white)),
          const SizedBox(height: 10),
          Image.network(iconUrl, width: 80),
          const SizedBox(height: 10),
          Text('${temperature.toStringAsFixed(1)} °C',
              style: const TextStyle(fontSize: 24, color: Colors.white)),
          const SizedBox(height: 6),
          Text(description,
              style: const TextStyle(
                  fontSize: 16, fontStyle: FontStyle.italic, color: Colors.white)),
        ],
      ),
    );
  }
}
