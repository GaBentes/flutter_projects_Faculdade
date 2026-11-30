import 'package:flutter/material.dart';
 
void main() {
  runApp(MyApp());
}
 
class MyApp extends StatelessWidget {
  const new({super.key});
 
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TelaCursos(),
    );
  }
}
 
class TelaCursos extends StatelessWidget {
  const new({super.key});
 
  @override
  Widget build(BuildContext context) {
    final List<String> cursos = [
      'Flutter',
      'Python',
      'Redes',
      'IA',
      'SI',
      'Flutter',
      'Python',
      'Redes',
      'IA',
      'SI',
    ];
    return Scaffold(
      appBar: AppBar(title: Text('Lista de Cursos')),
      body: ListView.builder(
        padding: EdgeInsets.all(18),
        itemCount: cursos.length,
        itemBuilder: (context, index) {
          return Card(
            child: ListTile(
              leading: Icon(Icons.computer, size: 35),
              title: Text(
                cursos[index],
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text('Curso ${index + 1}'),
              trailing: Icon(Icons.arrow_forward_ios),
            ),
          );
        },
      ),
    );
  }
}