import 'package:flutter/material.dart';

class PrimeiraTelaState extends StatefulWidget {
  const PrimeiraTelaState({super.key});

  @override
  State<PrimeiraTelaState> createState() => _PrimeiraTelaState();
}

class _PrimeiraTelaState extends State<PrimeiraTelaState> {
  // Controladores dos campos de texto
  final TextEditingController _nomeController = TextEditingController();
  DateTime? _dataNascimento;
  String? _sexoSelecionado;

  String get dataNascimentoFormatada {
    if (_dataNascimento == null) return '';
    String dia = _dataNascimento!.day.toString().padLeft(2, '0');
    String mes = _dataNascimento!.month.toString().padLeft(2, '0');
    String ano = _dataNascimento!.year.toString();
    return "$dia/$mes/$ano";
  }

  void selecionarData() async {
    DateTime hoje = DateTime.now();
    DateTime? dataEscolhida = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1900),
      lastDate: hoje,
    );

    if (dataEscolhida != null) {
      setState(() {
        _dataNascimento = dataEscolhida;
      });
    }
  }

  void cadastrar() {
    if (_nomeController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Informe o nome.")),
      );
      return;
    }
    if (_dataNascimento == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Selecione a data de nascimento.")),
      );
      return;
    }
    if (_sexoSelecionado == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Selecione o sexo.")),
      );
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Cadastro realizado com sucesso!")),
    );
    print("Nome: ${_nomeController.text}");
    print("Nascimento: $dataNascimentoFormatada");
    print("Sexo: $_sexoSelecionado");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Cadastro em Carrossel')),
      body: Column(
        children: [
          SizedBox(
            height: 180,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: [
                // Card Nome Completo
                SizedBox(
                  width: 300,
                  child: Card(
                    elevation: 3,
                    margin: EdgeInsets.all(12),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Nome Completo',
                              style: TextStyle(fontWeight: FontWeight.bold)),
                          SizedBox(height: 8),
                          TextField(
                            controller: _nomeController,
                            decoration: InputDecoration(
                              border: OutlineInputBorder(),
                              hintText: 'Digite seu nome',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // Card Data de Nascimento
                SizedBox(
                  width: 300,
                  child: Card(
                    elevation: 3,
                    margin: EdgeInsets.all(12),
                    child: InkWell(
                      onTap: selecionarData,
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Data de Nascimento',
                                style: TextStyle(fontWeight: FontWeight.bold)),
                            SizedBox(height: 8),
                            Container(
                              height: 48,
                              padding: EdgeInsets.symmetric(horizontal: 12),
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey),
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    dataNascimentoFormatada.isEmpty
                                        ? 'Selecionar data'
                                        : dataNascimentoFormatada,
                                  ),
                                  Icon(Icons.calendar_today),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),

                // Card Sexo
                SizedBox(
                  width: 300,
                  child: Card(
                    elevation: 3,
                    margin: EdgeInsets.all(12),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Sexo',
                              style: TextStyle(fontWeight: FontWeight.bold)),
                          SizedBox(height: 8),
                          DropdownButton<String>(
                            isExpanded: true,
                            hint: Text('Selecione'),
                            value: _sexoSelecionado,
                            items: ['Homem', 'Mulher'].map((sexo) {
                              return DropdownMenuItem(
                                value: sexo,
                                child: Text(sexo),
                              );
                            }).toList(),
                            onChanged: (valor) {
                              setState(() {
                                _sexoSelecionado = valor;
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: cadastrar,
            child: Text('Cadastrar'),
          ),
        ],
      ),
    );
  }
}
