import 'package:activite4dclic/widgets/donnees_meteos.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class PrevisionInterface extends StatefulWidget {
  const PrevisionInterface({super.key});

  @override
  State<PrevisionInterface> createState() => _PrevisionInterfaceState();
}

class _PrevisionInterfaceState extends State<PrevisionInterface> {
  final TextEditingController _controllerVille = TextEditingController();
  bool _isLoading = false;
  Map<String, dynamic>? _donneesMeteo;

  Future<void> _recupererDonnees() async {
    final String ville = _controllerVille.text.trim();
    if (ville.isEmpty) return;

    setState(() {
      _isLoading = true;
      _donneesMeteo = null;
    });

    const String apiKey = 'cléapi';
    final String url =
        'https://api.openweathermap.org/data/2.5/weather?q=${Uri.encodeComponent(ville)}&appid=$apiKey&units=metric&lang=fr';

    http.Response? response;

    try {
      response = await http.get(Uri.parse(url));
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Erreur de connexion')),
        );
      }
    }

    if (!mounted) return;

    if (response != null) {
      if (response.statusCode == 200) {
        final body = response.body;
        if (body.isNotEmpty) {
          setState(() {
            _donneesMeteo = json.decode(body);
          });
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Ville non trouvée ou erreur serveur')),
        );
      }
    }

    if (mounted) {
      setState(() {
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Prévisions Météo'),
        foregroundColor: Colors.white,
        backgroundColor: const Color(0xFF0288D1),
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFB3E5FC), Color(0xFF0288D1)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                TextField(
                  controller: _controllerVille,
                  decoration: const InputDecoration(
                    labelText: 'Entrez le nom de la ville',
                    border: OutlineInputBorder(),
                    filled: true,
                    fillColor: Colors.white,
                  ),
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: _recupererDonnees,
                  child: const Text('Obtenir la météo'),
                ),
                const SizedBox(height: 20),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 500),
                  child: _isLoading
                      ? const CircularProgressIndicator()
                      : _donneesMeteo != null
                          ? DonneesMeteoWidget (donneesMeteo: _donneesMeteo!)
                          : const SizedBox.shrink(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}