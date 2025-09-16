import 'package:apk_invertexto/service/invertexto_service.dart';
import 'package:flutter/material.dart';

class ConversorMoedaPage extends StatefulWidget {
  const ConversorMoedaPage({super.key});

  @override
  State<ConversorMoedaPage> createState() => _ConversorMoedaPageState();
}

class _ConversorMoedaPageState extends State<ConversorMoedaPage> {
  String? moedaEntrada = "BRL"; // Padrão: Reais
  String? moedaSaida = "USD";   // Padrão: Dólar
  String? campo;
  Future<Map<String, dynamic>>? resultado;
  final apiService = InvertextiService();

  final List<String> moedas = [
    "AED", "AFN", "ALL", "AMD", "ANG", "AOA", "ARS", "AUD", "AWG", "AZN",
    "BAM", "BBD", "BDT", "BGN", "BHD", "BIF", "BMD", "BND", "BOB", "BRL",
    "BSD", "BTN", "BWP", "BYN", "BZD", "CAD", "CDF", "CHF", "CLP", "CNY", 
    "COP", "CRC", "CUP", "CVE", "CZK", "DJF", "DKK", "DOP", "DZD", "EGP",
    "ERN", "ETB", "EUR", "FJD", "FKP", "GBP", "GEL", "GHS", "GIP", "GMD",
    "GNF", "GTQ", "GYD", "HKD", "HNL", "HRK", "HTG", "HUF", "IDR", "ILS",
    "INR", "IQD", "IRR", "ISK", "JMD", "JOD", "JPY", "KES", "KGS", "KHR",
    "KMF", "KRW", "KWD", "KYD", "KZT", "LAK", "LBP", "LKR", "LRD", "LSL",
    "LYD", "MAD", "MDL", "MGA", "MKD", "MMK", "MNT", "MOP", "MRU", "MUR", 
    "MVR", "MWK", "MXN", "MYR", "MZN", "NAD", "NGN", "NIO", "NOK", "NPR",
    "NZD", "OMR", "PAB", "PEN", "PGK", "PHP", "PKR", "PLN", "PYG", "QAR",
    "RON", "RSD", "RUB", "RWF", "SAR", "SBD", "SCR", "SDG", "SEK", "SGD",
    "SHP", "SLL", "SOS", "SRD", "SSP", "STD", "STN", "SVC", "SYP", "SZL",
    "THB", "TJS", "TOP", "TRY", "TTD", "TWD", "TZS", "UAH", "UGX", "USD",
    "UYU", "UZS", "VES", "VND", "VUV", "WST", "XAF", "XCD", "XOF", "XPF", 
    "XSU", "XUA", "XDR", "YER", "ZAR", "ZMW", "ZWL"
  ];

  void converter() {
    if (campo != null && campo!.isNotEmpty) {
      setState(() {
        resultado = apiService.converteMoeda(
          campo!,
          moedaEntrada!,
          moedaSaida!,
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/imgs/logo.png',
              fit: BoxFit.contain,
              height: 40,
            )
          ],
        ),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back, color: Colors.white),
        ),
      ),
      backgroundColor: Colors.black,
      body: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          children: <Widget>[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                DropdownButton<String>(
                  value: moedaEntrada,
                  dropdownColor: Colors.black,
                  style: const TextStyle(color: Colors.white, fontSize: 16),
                  items: moedas
                      .map((e) => DropdownMenuItem(
                            value: e,
                            child: Text(e, style: const TextStyle(color: Colors.white)),
                          ))
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      moedaEntrada = value;
                    });
                  },
                ),
                const Icon(Icons.arrow_forward, color: Colors.white),
                DropdownButton<String>(
                  value: moedaSaida,
                  dropdownColor: Colors.black,
                  style: const TextStyle(color: Colors.white, fontSize: 16),
                  items: moedas
                      .map((e) => DropdownMenuItem(
                            value: e,
                            child: Text(e, style: const TextStyle(color: Colors.white)),
                          ))
                      .toList(),
                  onChanged: (value) {
                    setState(() {
                      moedaSaida = value;
                    });
                  },
                ),
              ],
            ),
            const SizedBox(height: 15),
            TextField(
              decoration: const InputDecoration(
                labelText: "Digite o valor",
                labelStyle: TextStyle(color: Colors.white),
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
              style: const TextStyle(color: Colors.white, fontSize: 18),
              onChanged: (value) {
                campo = value;
              },
              onSubmitted: (_) => converter(),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: converter,
              style: ElevatedButton.styleFrom(backgroundColor: Colors.white),
              child: const Text("Converter", style: TextStyle(color: Colors.black)),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: resultado == null
                  ? const Center(
                      child: Text(
                        "Digite um valor e converta",
                        style: TextStyle(color: Colors.white),
                      ),
                    )
                  : FutureBuilder(
                      future: resultado,
                      builder: (context, snapshot) {
                        switch (snapshot.connectionState) {
                          case ConnectionState.waiting:
                            return const Center(
                              child: CircularProgressIndicator(
                                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                              ),
                            );
                          default:
                            if (snapshot.hasError) {
                              return const Center(
                                child: Text("Erro ao buscar cotação",
                                    style: TextStyle(color: Colors.red)),
                              );
                            } else if (!snapshot.hasData ||
                                !snapshot.data!.containsKey("result")) {
                              return const Center(
                                child: Text("Nenhum dado disponível",
                                    style: TextStyle(color: Colors.white)),
                              );
                            } else {
                              return Center(
                                child: Text(
                                  "${campo ?? "0"} $moedaEntrada = ${(snapshot.data!["result"] as num).toStringAsFixed(2)} $moedaSaida",
                                  style: const TextStyle(
                                      color: Colors.white, fontSize: 20),
                                ),
                              );
                            }
                        }
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
