import 'package:flutter/material.dart';
 
void main() {
  runApp(const MyApp());
}
 
class MyApp extends StatelessWidget {
  const new({super.key});
 
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TelaPrincipal(),
    );
  }
}
 
class TelaPrincipal extends StatelessWidget {
  const new({super.key});
 
  void abrirSegundaTela(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const TelaDetalhes()),
    );
  }
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tela Principal')),
      body: Center(
        child: Card(
          child: ListTile(
            leading: const Icon(Icons.open_in_new),
            title: const Text('Abrir página Detalhes'),
            subtitle: const Text('Toque para abrir a outra tela'),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () {
              abrirSegundaTela(context);
            },
          ),
        ),
      ),
    );
  }
}
 
class TelaDetalhes extends StatelessWidget {
  const new({super.key});
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Detalhes')),
      body: Center(
        child: Column(
          children: [
            const Icon(Icons.info_outline, size: 80),
            const SizedBox(height: 20),
            const Text('Esta é a segunda Tela', style: TextStyle(fontSize: 22)),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Voltar'),
            ),
          ],
        ),
      ),
    );
  }
}