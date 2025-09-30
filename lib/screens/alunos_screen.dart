import 'package:flutter/material.dart';

class AlunosPage extends StatefulWidget {
  const AlunosPage({super.key});

  @override
  State<AlunosPage> createState() => _AlunosPageState();
}

class _AlunosPageState extends State<AlunosPage> {
  var _edtNome = TextEditingController();
  var _edtMatricula = TextEditingController();
  var _edtNota1 = TextEditingController();
  var _edtNota2 = TextEditingController();
  bool _exibirSit = false;
  String _situacao = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Aluno")),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Icon(
                  Icons.school, // Displays a school/student icon
                  size: 70.0,
                ),
                SizedBox(height: 8),
                TextField(
                  controller: _edtNome,
                  keyboardType: TextInputType.text,
                  decoration: InputDecoration(
                    label: Text("Nome:"),
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 8),
                TextField(
                  controller: _edtMatricula,
                  keyboardType: TextInputType.text,
                  decoration: InputDecoration(
                    label: Text("Matrícula:"),
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 8),
                TextField(
                  controller: _edtNota1,
                  keyboardType: TextInputType.text,
                  decoration: InputDecoration(
                    label: Text("Nota 1:"),
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 8),
                TextField(
                  controller: _edtNota2,
                  keyboardType: TextInputType.text,
                  decoration: InputDecoration(
                    label: Text("Nota 2:"),
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 8),
                Row(
                  children: [
                    Text("Exibir situação:"),
                    Switch(
                      value: _exibirSit,
                      onChanged: (value) {
                        setState(() {
                          _exibirSit = value;
                        });
                      },
                    ),
                    SizedBox(width: 8),
                  ],
                ),
                ElevatedButton(
                  onPressed: () {

                    double nota1 = double.parse(_edtNota1.text);
                    double nota2 = double.parse(_edtNota2.text);

                    double media = (nota1 + nota2) / 2;
                    setState(() {

                      if (media >= 7) {
                        _situacao = "Aprovado";
                      } else if(media >= 4 && media < 7) {
                        _situacao = "Recuperação";
                      } else{
                        _situacao = "Reprovado";
                      }
                    });

                    showDialog(
                        context: context,
                        builder: (BuildContext context){
                          return AlertDialog(
                            title: Text("Resultado Final"),
                            content: _exibirSit ?
                            Text(_situacao) :
                            Text("Para visualizar o resultado, marque a caixinha de exibir situação!"),
                            actions: [
                              TextButton(
                                child: const Text('Fechar'),
                                onPressed: () {
                                  Navigator.of(context).pop(); // Fecha o diálogo
                                },
                              ),
                            ],
                          );
                        }
                    );
                  },
                  child: Text("Processar"),

                ),
              ],
            ),
          ],
        ),

      ),

    );
  }
}
