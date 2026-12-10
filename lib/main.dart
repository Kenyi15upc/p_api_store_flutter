import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TiendaPage(),
    ),
  );
}

class TiendaPage extends StatefulWidget {
  const TiendaPage({super.key});

  @override
  State<TiendaPage> createState() => _TiendaPageState();
}

class _TiendaPageState extends State<TiendaPage> {
  List<dynamic> productos = [];
  bool cargando = true;

  Future<void> cargarProductos() async {
    final url = Uri.parse('https://fakestoreapi.com/products');

    try {
      final respuesta = await http.get(url);

      if (respuesta.statusCode == 200 && mounted) {
        setState(() {
          productos = jsonDecode(respuesta.body);
          cargando = false;
        });
      } else if (mounted) {
        setState(() {
          cargando = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          cargando = false;
        });
      }
    }
  }

  @override
  void initState() {
    super.initState();
    cargarProductos();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Mi tienda Fake"),
        backgroundColor: Colors.redAccent,
        foregroundColor: Colors.white,
      ),
      body: cargando
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
        itemCount: productos.length,
        itemBuilder: (context, index) {
          final producto = productos[index];

          return Card(
            child: ListTile(
              leading: Image.network(
                producto['image'],
                width: 60,
                height: 60,
                fit: BoxFit.contain,
              ),
              title: Text(producto['title']),
              subtitle: Text(producto['category']),
              trailing: Text("\$${producto['price']}"),
            ),
          );
        },
      ),
    );
  }
}