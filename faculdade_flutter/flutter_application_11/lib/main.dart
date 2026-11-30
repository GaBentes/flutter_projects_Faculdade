import 'package:flutter/material.dart';
 
void main() {
  runApp(const MyApp());
}
 
class Produto {
  final String nome;
  final double preco;
  final String descricao;
  Produto({required this.nome, required this.preco, required this.descricao});
}
 
class MyApp extends StatelessWidget {
  const new({super.key});
 
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: TelaProdutos());
  }
}
 
class TelaProdutos extends StatelessWidget {
  const new({super.key});
 
  @override
  Widget build(BuildContext context) {
    final List<Produto> produtos = [
      Produto(nome: 'Teclado', preco: 120.00, descricao: 'Teclado USB'),
      Produto(nome: 'Mouse', preco: 120.00, descricao: 'Teclado USB'),
      Produto(nome: 'Monitor', preco: 120.00, descricao: 'Teclado USB'),
    ];
    return Scaffold(
      appBar: AppBar(title: Text('Produtos')),
      body: ListView.builder(
        itemCount: produtos.length,
        itemBuilder: (context, index) {
          final Produto produto = produtos[index];
 
          return Card(
            child: ListTile(
              leading: const Icon(Icons.inventory_2),
              title: Text(produto.nome),
              subtitle: Text('R\$ ${produto.preco.toStringAsFixed(2)}'),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => TelaDetalhes(produto: produto),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
 
class TelaDetalhes extends StatelessWidget {
  final Produto produto;
  const TelaDetalhes({super.key, required this.produto});
 
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Detalhes do Produto')),
      body: Padding(
        padding: const EdgeInsets.all(20),
 
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
 
          children: [
            Icon(Icons.inventory_2),
            const SizedBox(height: 20),
            Text(
              produto.nome,
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
 
            const SizedBox(height: 20),
            Text(
              'R\$ ${produto.preco.toStringAsFixed(2)}',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Text(
              produto.descricao,
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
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