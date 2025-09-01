import 'package:flutter/material.dart';
import '../models/clima.dart';
import '../services/clima_service.dart';

class Appclima extends StatefulWidget {
  const Appclima({super.key});

  @override
  State<Appclima> createState() => AppclimaState();
}

class AppclimaState extends State<Appclima> {
  late Future<Clima> _futureClima;

  @override
  void initState() {
    super.initState();
    _futureClima = ApiServices().fetchClima();
  }

  void _recargarClima() {
    setState(() {
      _futureClima = ApiServices().fetchClima();
    });
  }

  Widget _detalleClima(String title, String value) {
    return Column(
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Color.fromARGB(179, 0, 0, 0),
            fontSize: 14,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            color: Color.fromARGB(255, 0, 0, 0),
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 248, 249, 255),
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Color.fromARGB(255, 255, 252, 50),
        title: const Text(
          'Clima App',
          style: TextStyle(
              color: Color.fromARGB(179, 0, 0, 0), fontSize: 40, fontWeight: FontWeight.bold),
        ),
      ),
      body: FutureBuilder<Clima>(
        future: _futureClima,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(
              child: Text('Error: ${snapshot.error}'),
            );
          } else if (snapshot.hasData) {
            final clima = snapshot.data!;
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    clima.name,
                    style: const TextStyle(
                      color: Color.fromARGB(255, 0, 0, 0),
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "${(clima.main.temp - 273.15).toStringAsFixed(0)}°C",
                            style: const TextStyle(
                              fontSize: 50,
                              color: Color.fromARGB(255, 255, 252, 50),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            clima.weather.first.description,
                            style: const TextStyle(
                                color: Color.fromARGB(179, 121, 121, 121),
                                fontSize: 16),
                          ),
                        ],
                      ),
                    ],
                  ),

                  const SizedBox(height: 40),
          
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.7), 
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: Colors.grey.withOpacity(0.2),
                        width: 1,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Detalles del Clima",
                          style: TextStyle(
                            color: Color.fromARGB(255, 0, 0, 0),
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 20),
                        
                        // Temperaturas
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            _detalleClima("Temperatura Mínima", "${(clima.main.tempMin - 273.15).toStringAsFixed(0)}°C"),
                            _detalleClima("Temperatura Máxima", "${(clima.main.tempMax - 273.15).toStringAsFixed(0)}°C"),
                          ],
                        ),
                        
                        const SizedBox(height: 20),
                        
                        // Presión y Humedad
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            _detalleClima("Presión", "${clima.main.pressure} Pa"),
                            _detalleClima("Humedad", "${clima.main.humidity}%"),
                          ],
                        ),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: 40),
                  
                  // Hora actual
                  Center(
                    child: Text(
                      DateTime.now().toString().substring(0, 19),
                      style: const TextStyle(
                        color: Color.fromARGB(179, 0, 0, 0),
                        fontSize: 16,
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 20),
                  
                  // Botón de actualizar
                  Center(
                    child: ElevatedButton(
                      onPressed: _recargarClima,
                      child: const Text('Actualizar Clima'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 255, 252, 50),
                        foregroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 24, vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(25),
                        ),
                      ),
                    ),
                  ),
                  
                  const SizedBox(height: 20),
                ],
              ),
            );
          } else {
            return const Center(child: Text('No hay datos disponibles'));
          }
        },
      ),
    );
  }
}