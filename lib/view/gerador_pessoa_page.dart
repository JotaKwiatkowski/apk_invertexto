import 'package:flutter/material.dart';
import 'package:apk_invertexto/service/invertexto_service.dart';

class GeradorPessoaPage extends StatefulWidget {
  const GeradorPessoaPage({super.key});

  @override
  State<GeradorPessoaPage> createState() => _GeradorPessoaPageState();
}

class _GeradorPessoaPageState extends State<GeradorPessoaPage> {
  final apiService = InvertextiService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text("Gerador de Pessoas"),
        centerTitle: true,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back, color: Colors.white),
        ),
      ),
      backgroundColor: Colors.black,
      
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: FutureBuilder(
          future: apiService.geradorPessoas(
            locale: "pt_BR",
            fields: "name,cpf",
            quantity: 5,
          ),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  strokeWidth: 5.0,
                ),
              );
            }
            if (snapshot.hasError) {
              return Center(
                child: Text(
                  "Erro: ${snapshot.error}",
                  style: TextStyle(color: Colors.red, fontSize: 18),
                ),
              );
            }

            final pessoas = snapshot.data as List<Map<String, dynamic>>;

            return ListView.builder(
              itemCount: pessoas.length,
              itemBuilder: (context, index) {
                final pessoa = pessoas[index];
                return Card(
                  color: Colors.grey[900],
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  child: ListTile(
                    title: Text(
                      pessoa["name"],
                      style: const TextStyle(color: Colors.white),
                    ),
                    subtitle: Text(
                      "CPF: ${pessoa["cpf"]}",
                      style: const TextStyle(color: Colors.grey),
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );

  }

  Widget exibeResultado(AsyncSnapshot snapshot) {
    if (snapshot.data != null && snapshot.data is List) {
      final List pessoas = snapshot.data;

      return ListView.builder(
        itemCount: pessoas.length,
        itemBuilder: (context, index) {
          final pessoa = pessoas[index] as Map;
          String resultado = "";
          pessoa.forEach((key, value) {
            resultado += "$key: $value\n";
          });

          return Card(
            color: Colors.grey[900],
            margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 5),
            child: Padding(
              padding: const EdgeInsets.all(10.0),
              child: Text(
                resultado,
                style: const TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
          );
        },
      );
    }

    return const Padding(
      padding: EdgeInsets.only(top: 20.0),
      child: Text(
        "Nenhum dado encontrado",
        style: TextStyle(color: Colors.white, fontSize: 18),
      ),
    );
  }


}
