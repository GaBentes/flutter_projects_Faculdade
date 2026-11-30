import 'package:flutter/material.dart';
 
void main() {
  runApp(MyApp());
}
 
class Produto {
  final String nome;
  final double preco;
  final int quantidade;
 
  Produto({required this.nome, required this.preco, required this.quantidade});
}
 
class MyApp extends StatelessWidget {
  const new({super.key});
 
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TelaProdutos(),
    );
  }
}
 
class TelaProdutos extends StatelessWidget {
  const new({super.key});
 
  @override
  Widget build(BuildContext context) {
    final List<Produto> produtos = [
      Produto(nome: 'Teclado', preco: 120.00, quantidade: 5),
      Produto(nome: 'Mouse', preco: 80.00, quantidade: 10),
      Produto(nome: 'Monitor', preco: 500.00, quantidade: 5),
      Produto(nome: 'Headset', preco: 250.00, quantidade: 15),
      Produto(nome: 'Mousepad', preco: 30.00, quantidade: 50),
    ];
    return Scaffold(
      appBar: AppBar(title: Text('Produtos')),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: produtos.length,
        itemBuilder: (context, index) {
          final Produto produto = produtos[index];
 
          return Card(
            child: ListTile(
              leading: Icon(Icons.inventory, size: 40),
              title: Text(
                produto.nome,
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                'R\$ ${produto.preco.toStringAsFixed(2)}'
                '  '
                'Estoque: ${produto.quantidade}',
              ),
              trailing: Icon(Icons.arrow_forward_ios),
            ),
          );
        },
      ),
    );
  }
}