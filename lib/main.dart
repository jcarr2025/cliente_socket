import 'package:flutter/material.dart';
import 'package:socket_io_client/socket_io_client.dart' as IO;

void main() => runApp(MaterialApp(home: SocketApp()));

class SocketApp extends StatefulWidget {
  @override
  _SocketAppState createState() => _SocketAppState();
}

class _SocketAppState extends State<SocketApp> {
  late IO.Socket socket;
  String numero = "0";

  @override
  void initState() {
    super.initState();
    conectarServidor();
  }

  void conectarServidor() {
    // IMPORTANTE: Si usas emulador Android usa 10.0.2.2
    // Si usas iPhone o dispositivo real, usa la IP de tu PC (ej: 192.168.1.X)
    socket = IO.io('http://192.168.100.217:3000',
        IO.OptionBuilder()
            .setTransports(['websocket']) // Obligatorio para evitar errores
            .build()
    );

    socket.onConnect((_) => print('¡Conectado desde Flutter!'));

    // Escuchamos el evento que creamos en Node.js
    socket.on('datos_servidor', (data) {
      setState(() {
        numero = data['valor'].toString();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(title: Text("Receptor en Tiempo Real")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Número recibido:", style: TextStyle(fontSize: 20)),
            Text(numero, style: TextStyle(fontSize: 80, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}