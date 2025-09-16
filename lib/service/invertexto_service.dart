import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;

class InvertextiService{
  final String _token="21576|AYJMECISfpkyezU6u32FU2aY9AD1VJKy";
  Future<Map<String, dynamic>> convertePorExtenso(String? valor, String moeda) async {
    try {
      final uri = Uri.parse(
        "https://api.invertexto.com/v1/number-to-words"
        "?token=${_token}"
        "&number=${valor}"
        "&language=pt"
        "&currency=$moeda", // aqui recebe a moeda dinamicamente
      );

      final response = await http.get(uri);

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Erro ${response.statusCode}: ${response.body}');
      }
    } on SocketException {
      throw Exception('Erro de conexão com a Internet.');
    } catch (e) {
      rethrow;
    }
  }

  Future<Map<String,dynamic>> buscaCEP(String? valor) async{
    try{
      final uri =Uri.parse("https://api.invertexto.com/v1/cep/${valor}?token=${_token}");
      final response =await http.get(uri);
      if(response.statusCode==200){
        return json.decode(response.body);
      }else{
        throw Exception('Erro ${response.statusCode}: ${response.body}');
      }
    }on SocketException{
      throw Exception('Erro de conexão com a Internet.');
    }catch(e){
      rethrow;
    }
  }
  
  Future<List<Map<String, dynamic>>> geradorPessoas({
    String locale = "pt_BR",
    String fields = "name,cpf",
    int quantity = 5,
    }) async {
    List<Map<String, dynamic>> pessoas = [];

    for (int i = 0; i < quantity; i++) {
      final uri = Uri.parse(
          "https://api.invertexto.com/v1/faker?token=${_token}&locale=${locale}&fields=${fields}");

      final response = await http.get(uri);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data is Map) {
          pessoas.add(Map<String, dynamic>.from(data));
        }
      } else {
        throw Exception('Erro ${response.statusCode}: ${response.body}');
      }
    }

    return pessoas;
  }


  Future<Map<String, dynamic>> converteMoeda(
      String valor, String de, String para) async {
    try {
      final symbols = "${de}_${para}";
      final uri = Uri.parse(
          "https://api.invertexto.com/v1/currency/$symbols?token=${_token}");

      final response = await http.get(uri);
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);       
        final taxa = data[symbols]["price"];
        final convertido = double.parse(valor) * taxa;

        return {
          "result": convertido, 
          "taxa": taxa,
          "valor": valor,
          "de": de,
          "para": para,
        };
      } else {
        throw Exception('Erro ${response.statusCode}: ${response.body}');
      }
    } on SocketException {
      throw Exception('Erro de conexão com a Internet.');
    } catch (e) {
      rethrow;
    }
  }
}






