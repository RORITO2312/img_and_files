import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Lector de Archivos',
      home: TextReaderScreen(),
    );
  }
}

class TextReaderScreen extends StatefulWidget {
  const TextReaderScreen({super.key});

  @override
  State<TextReaderScreen> createState() => _TextReaderScreenState();
}

class _TextReaderScreenState extends State<TextReaderScreen> {
  String _fileContent = 'Cargando contenido del archivo...';

  @override
  void initState() {
    super.initState();
    _loadTextFile();
  }

  // Esta función ahora buscará el archivo con el nombre corregido.
  Future<void> _loadTextFile() async {
    try {
      // La ruta debe coincidir exactamente con tu estructura: carpeta/archivo.txt
      final String content = await rootBundle.loadString('assets/informacion.txt');

      setState(() {
        _fileContent = content;
      });
    } catch (e) {
      // Este error se mostrará si el archivo aún no se encuentra.
      setState(() {
        _fileContent = 'Error al cargar el archivo: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Contenido de Archivo Local'),
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Contenido de "informacion.txt":',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 15),
              Text(
                _fileContent,
                style: const TextStyle(fontSize: 18, height: 1.5),
                textAlign: TextAlign.justify,
              ),
            ],
          ),
        ),
      ),
    );
  }
}