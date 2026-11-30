import 'package:flutter/material.dart';

void main(){
  runApp(MyApp());
}

class Item{
  final String codigo;
  final String descricao;
  final String campoObrigatorio;
  final int qte;

  Item({required this.codigo, required this.descricao, required this.campoObrigatorio, required this.qte});
}

class MyApp extends StatelessWidget{
  const MyApp({super.key});

  @override
  Widget build(BuildContext context){
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: TelaMaterial(),
    );
  }
}

class TelaMaterial extends StatefulWidget{
  const new({super.key});

  @override
  State<TelaMaterial> createState() => _TelaMaterialState();
}

class _TelaMaterialState extends State<TelaMaterial>{
  final TextEditingController codigoController = TextEditingController();
  final TextEditingController descricaoController = TextEditingController();
  final TextEditingController categoriaController = TextEditingController();
  final TextEditingController qteController = TextEditingController();

  final List<Item> itens = [];

  int qte = 0;
  int total = 0;
  String mensagem = '';

  void adicionarItem(){
    String codigo = codigoController.text;
    String descricao = descricaoController.text;
    String categoria = categoriaController.text;
    qte = int.tryParse(qteController.text) ?? 0;

    bool codigoRepetido = false;

    for(Item item in itens){
      if(item.codigo == codigo){
        codigoRepetido = true;
      }
    }

    setState((){
      if(codigo.trim().isEmpty){
        mensagem = 'Informe o código';
      }
      else if(descricao.trim().isEmpty){
        mensagem = 'Informe a descrição';
      }
      else if(categoria.trim().isEmpty){
        mensagem = 'Informe a categoria';
      }
      else if(qte <= 0){
        mensagem = 'A quantidade deve ser maior que zero';
      }
      else if(codigoRepetido){
        mensagem = 'Código já cadastrado';
      }
      else{
        Item novoItem = Item(codigo: codigo, descricao: descricao, campoObrigatorio: categoria, qte: qte);
        itens.add(novoItem);
        total = 0;
        for(Item item in itens){
          total += item.qte;
        }
        mensagem = 'Item cadastrado com sucesso';
        codigoController.clear();
        descricaoController.clear();
        categoriaController.clear();
        qteController.clear();
      }
    });
  }


  void excluirItem(int index){
    setState((){
      itens.removeAt(index);
      total = 0;
      for(Item item in itens){
        total += item.qte;
      }
      mensagem = 'Item excluído';
    });
  }

  @override
  void dispose(){
    codigoController.dispose();
    descricaoController.dispose();
    categoriaController.dispose();
    qteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(title: Text('Controle de Papelaria')),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              'Registros: ${itens.length}',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 5),
            Text('Quantidade total: $total', style: TextStyle(fontSize: 18)),
            SizedBox(height: 20),
            TextField(
              controller: codigoController,
              decoration: InputDecoration(
                labelText: 'Código',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 15),
            TextField(
              controller: descricaoController,
              decoration: InputDecoration(
                labelText: 'Descrição',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 15),
            TextField(
              controller: categoriaController,
              decoration: InputDecoration(
                labelText: 'Categoria do material',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 15),
            TextField(
              controller: qteController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Quantidade',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 15),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: adicionarItem,
                  child: Text('Adicionar item'),
                ),
              ],
            ),
            SizedBox(height: 15),
            Text(mensagem, style: TextStyle(fontSize: 15)),
            SizedBox(height: 15),
            Expanded(
              child: ListView.builder(
                padding: EdgeInsets.all(12),
                itemCount: itens.length,
                itemBuilder: (context, index){
                  Item item = itens[index];
                  bool estoqueBaixo = item.qte < 3;
                  return Card(
                    color: estoqueBaixo ? Colors.red.shade100 : null,
                    child: ListTile(
                      leading: Icon(Icons.school, size: 40),
                      title: Text(item.descricao),
                      subtitle: Text(
                        'Código: ${item.codigo}\n'
                        'Categoria: ${item.campoObrigatorio}',
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Qtd: ${item.qte}',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          SizedBox(width: 10),
                          IconButton(
                            onPressed: (){
                              excluirItem(index);
                            },
                            icon: Icon(Icons.delete),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
