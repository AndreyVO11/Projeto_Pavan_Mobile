import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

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

  // Formatar data de nascimento
  String get dataNascimentoFormatada {
    if (_dataNascimento == null) {
      return '';
    }
    return DateFormat('dd/MM/yyyy').format(_dataNascimento!);
  }

  // Validar idade >= 18
  bool idadeMaiorDezoito() {
    if (_dataNascimento == null) return false;
    final hoje = DateTime.now();
    int idade = hoje.year - _dataNascimento!.year;
    if (hoje.month < _dataNascimento!.month ||
        (hoje.month == _dataNascimento!.month && hoje.day < _dataNascimento!.day)) {
      idade--;
    }
    return idade >= 18;
  }

  // Mostrar data picker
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

  // Quando o botão for pressionado
  void cadastrar() {
    if (_nomeController.text.isEmpty) {
      print("Por favor, informe o nome.");
      return;
    }
    if (_dataNascimento == null) {
      print("Por favor, selecione a data de nascimento.");
      return;
    }
    if (_sexoSelecionado == null) {
      print("Por favor, selecione o sexo.");
      return;
    }
    if (!idadeMaiorDezoito()) {
      print("Você deve ter pelo menos 18 anos.");
      return;
    }

    print("Cadastro realizado!");
    print("Nome: ${_nomeController.text}");
    print("Nascimento: ${dataNascimentoFormatada}");
    print("Sexo: $_sexoSelecionado");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Cadastro Simples'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Campo Nome
            TextField(
              controller: _nomeController,
              decoration: InputDecoration(
                labelText: 'Nome Completo',
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),

            // Campo Data de Nascimento
            GestureDetector(
              onTap: selecionarData,
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 16, horizontal: 12),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      dataNascimentoFormatada.isEmpty
                          ? 'Selecione a data de nascimento'
                          : dataNascimentoFormatada,
                    ),
                    Icon(Icons.calendar_today),
                  ],
                ),
              ),
            ),
            SizedBox(height: 16),

            // Dropdown Sexo
            DropdownButton<String>(
              isExpanded: true,
              hint: Text('Selecione o sexo'),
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
            SizedBox(height: 24),

            // Botão Cadastrar
            ElevatedButton(
              onPressed: cadastrar,
              child: Text('Cadastrar'),
            ),
          ],
        ),
      ),
    );
  }
}
