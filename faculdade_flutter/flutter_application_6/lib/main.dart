import 'package:flutter/material.dart';
 
void main() {
  runApp(MeuApp());
}
 
class MeuApp extends StatelessWidget {
  const new({super.key});
 
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TelaDisciplinas(),
    );
  }
}
 
class TelaDisciplinas extends StatelessWidget {
  const new({super.key});
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Minhas Disciplinas')),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          Text('Programação', style: TextStyle(fontSize: 20)),
          Divider(),
          Text('Banco de Dados', style: TextStyle(fontSize: 20)),
          Divider(),
          Text('Redes de Computadores', style: TextStyle(fontSize: 20)),
          Divider(),
          Text('Flutter', style: TextStyle(fontSize: 20)),
          Divider(),
          Text('Segurança de Sistemas', style: TextStyle(fontSize: 20)),
          Text('Programação', style: TextStyle(fontSize: 20)),
          Divider(),
          Text('Banco de Dados', style: TextStyle(fontSize: 20)),
          Divider(),
          Text('Redes de Computadores', style: TextStyle(fontSize: 20)),
          Divider(),
          Text('Flutter', style: TextStyle(fontSize: 20)),
          Divider(),
          Text('Segurança de Sistemas', style: TextStyle(fontSize: 20)),
          Text('Programação', style: TextStyle(fontSize: 20)),
          Divider(),
          Text('Banco de Dados', style: TextStyle(fontSize: 20)),
          Divider(),
          Text('Redes de Computadores', style: TextStyle(fontSize: 20)),
          Divider(),
          Text('Flutter', style: TextStyle(fontSize: 20)),
          Divider(),
          Text('Segurança de Sistemas', style: TextStyle(fontSize: 20)),
          Text('Programação', style: TextStyle(fontSize: 20)),
          Divider(),
          Text('Banco de Dados', style: TextStyle(fontSize: 20)),
          Divider(),
          Text('Redes de Computadores', style: TextStyle(fontSize: 20)),
          Divider(),
          Text('Flutter', style: TextStyle(fontSize: 20)),
          Divider(),
          Text('Segurança de Sistemas', style: TextStyle(fontSize: 20)),
        ],
      ),
    );
  }
}