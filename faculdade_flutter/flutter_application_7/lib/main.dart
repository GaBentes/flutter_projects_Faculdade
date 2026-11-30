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
      'Java',
      'Banco de Dados',
      'Redes',
      'Inteligência Artificial',
      'Desenvolvimento Web',
      'Flutter',
      'Python',
      'Java',
      'Banco de Dados',
      'Redes',
      'Inteligência Artificial',
      'Desenvolvimento Web',
      'Flutter',
      'Python',
      'Java',
      'Banco de Dados',
      'Redes',
      'Inteligência Artificial',
      'Desenvolvimento Web',
    ];
    return Scaffold(
      appBar: AppBar(title: Text('Lista de Cursos')),
      body: ListView.builder(
        itemCount: cursos.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: Icon(Icons.school),
            title: Text(cursos[index]),
          );
        },
      ),
    );
  }
}
 
 