import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../models/paquete.dart';

class MapaScreen extends StatefulWidget {
  final Paquete paquete;
  final double? lat;
  final double? lng;

  const MapaScreen({
    Key? key,
    required this.paquete,
    this.lat,
    this.lng,
  }) : super(key: key);

  @override
  State<MapaScreen> createState() => _MapaScreenState();
}

class _MapaScreenState extends State<MapaScreen> {
  late LatLng _posicionActual;
  final List<Marker> _markers = [];

  @override
  void initState() {
    super.initState();
    _configurarMapa();
  }

  void _configurarMapa() {
    // si tenemos coordenadas, usarlas
    if (widget.lat != null && widget.lng != null) {
      _posicionActual = LatLng(widget.lat!, widget.lng!);
    } else {
      // ubicacion por defecto queretaro centro
      _posicionActual = LatLng(20.5888, -100.3899);
    }

    // marcador
    _markers.add(
      Marker(
        point: _posicionActual,
        width: 80,
        height: 80,
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.2),
                    blurRadius: 4,
                  ),
                ],
              ),
              child: Text(
                widget.paquete.idUnico,
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const Icon(
              Icons.location_on,
              color: Colors.red,
              size: 40,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Ubicación - ${widget.paquete.idUnico}',
          style: const TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.deepPurple.shade700,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Column(
        children: [
          // info del paquete
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.deepPurple.shade50, Colors.blue.shade50],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.paquete.destinatario,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    const Icon(Icons.location_on, size: 16, color: Colors.grey),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        widget.paquete.direccion,
                        style: const TextStyle(fontSize: 14),
                      ),
                    ),
                  ],
                ),
                if (widget.lat != null && widget.lng != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    'Coordenadas: ${_posicionActual.latitude.toStringAsFixed(6)}, ${_posicionActual.longitude.toStringAsFixed(6)}',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade700,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ],
            ),
          ),

          // mapa
          Expanded(
            child: FlutterMap(
              options: MapOptions(
                initialCenter: _posicionActual,
                initialZoom: 15.0,
                minZoom: 5.0,
                maxZoom: 18.0,
              ),
              children: [
                TileLayer(
                  urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName: 'com.paquexpress.app',
                ),
                MarkerLayer(
                  markers: _markers,
                ),
              ],
            ),
          ),

          // boton para cerrar
          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple.shade700,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text(
                  'Cerrar Mapa',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}