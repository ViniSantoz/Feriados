import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:flutterapp/home.dart';
import 'package:flutterapp/models/feriado_model.dart';
import 'package:flutterapp/repository/feriado_repository.dart';

class FeriadoPage extends StatefulWidget {
  const FeriadoPage({super.key});

  @override
  State<FeriadoPage> createState() => _FeriadoPageState();
}

class _FeriadoPageState extends State<FeriadoPage> {
  final repository = FeriadoRepository();
  late Future<List<FeriadoModel>> feriados;

  Future<List<FeriadoModel>> getFeriados() async {
    return await repository.getAll();
  }

  @override
  void initState() {
    feriados = getFeriados();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.purple),
              child: Text('Menu'),
            ),
            ListTile(
              title: const Text('Cursos'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => HomePage()),
                );
              },
            ),
            ListTile(
              title: const Text('Feriados'),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const FeriadoPage()),
                );
              },
            ),
          ],
        ),
      ),
      appBar: AppBar(title: Text("Lista de Feriados")),
      body: FutureBuilder(
        future: feriados,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Problemas ao carregar feriados"));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text("Nenhum feriado encontrado"));
          }
          return buildFeriadoList(snapshot.data);
        },
      ),
    );
  }

  Widget buildFeriadoList(feriados) {
    return ListView.builder(
      itemCount: feriados.length,
      itemBuilder: (context, index) {
        return Card(
          elevation: 5,
          child: Slidable(
            child: ListTile(
              leading: CircleAvatar(child: Text("CC")),
              title: Text(feriados[index].name ?? ''),
              subtitle: Text(feriados[index].date ?? ''),
            ),
          ),
        );
      },
    );
  }
}
