// Importar biblioteca principal do flutter com os camponentes visuais
import 'package:flutter/material.dart';
// Importa widget personalizado que criamos na pasta Widget
import 'widgets/campo_texto.dart';

// Função principal
void main() {
  // Inicia o app chamando a Widget raiz 
  runApp(const MeuApp());
}
// widget raiz do app
// Stateless porque aqui nada muda dinamicamente
class MeuApp extends StatelessWidget{
  const MeuApp({super.key});

  @override
  Widget build(BuildContext context){
    return const MaterialApp(
    // Remove a faixa DEBUG do canto da tela
    debugShowCheckedModeBanner: false,
    // Define qual sera a primeira tela exibida
    home:TelaLogin(),
    );
  }
}

// Tela principal de login 
// Stateful porque teremos mudanças de estado (radio e senha)
class TelaLogin extends StatefulWidget{
  const TelaLogin({super.key});
  @override 
  State<TelaLogin> createState() => _TelaLoginState();
  
}

// Classe que controla o estado da tela
class _TelaLoginState extends State<TelaLogin>{
  // Guarda qual o tipo de usuario selecionado no Radio
  String tipoUsuario = 'Aluno';

  // Controla se a senha esta visivel  ou Oculto
  bool ocultarSenha = true;

  @override 
  Widget build(BuildContext context) {
    return Scaffold(
      body:Stack( //Stack permite sobrepor elementos (fundo+conteudo)
          children: [
        // == FUNDO GRADIENTE==
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color.fromARGB(255, 28, 102, 5), 
                  Color.fromARGB(255, 5, 130, 49),Color.fromARGB(255, 79, 183, 70)],
              )
            )
          ),
          // ======= CONTEÚDO PRINCIPAL ======
          SingleChildScrollView(
            // permite rolagem caso a tela seja pequena
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Column(
                children: [
                  const SizedBox(height:80), //Espaçamento superior
                  // === ICONE (LOGO SIMPLES) ===
                  const Icon(
                    Icons.person, //figura
                    size: 120, // tamaho da figura
                    color: Colors.white,
                  ),
                  
                  const SizedBox(height: 30), //Espaçamento superior 
                  // === TITULO COM AS DUAS CORES ===
                  RichText(
                    text: const TextSpan(
                      children: [
                      // Parte branca
                        TextSpan(
                          text: "Aluno ",
                          style: TextStyle(
                            fontSize: 40,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),

                         // Parte 
                        TextSpan(
                          text: "Online",
                          style: TextStyle(
                            fontSize: 40,
                            fontWeight: FontWeight.bold,
                            color: Colors.orange,
                          ),
                        ),
                      ],
                    ),
                  ),
                  

                  const SizedBox(height: 10), //Espaçamento Superior
                  // === SUBTITULO === 
                  const Text(
                    "O portal do aluno da rede estadual",
                    style: TextStyle(color: Colors.white70),
                  ),

                  const SizedBox(height: 40),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Radio Aluno
                      Radio(
                        value: "Aluno", // Valor deste botão
                        groupValue: tipoUsuario, // Valor selecionado atual
                        activeColor: Colors.blue,
                        onChanged: (value){
                          setState(() {
                            // Atualiza o valor selecionado
                            tipoUsuario = value!;
                          });
                        }
                      ),
                      const Text(
                          "Aluno",
                          style: TextStyle(color: Colors.white)
                        ),
                      

                      // Radio Responsável
                      Radio(
                        value: "Responsável", // Valor deste botão
                        groupValue: tipoUsuario, // Valor selecionado atual
                        activeColor: Colors.blue,
                        onChanged: (value){
                          setState(() {
                            // Atualiza o valor selecionado
                            tipoUsuario = value!;
                          });
                        }
                      ),
                      const Text(
                          "Responsável",
                          style: TextStyle(color: Colors.white)
                        )
                    ],
                  ),


                  const SizedBox(width: 20), //espaçamento entre
                  // === CAMPO USUARIO === 
                  CampoTexto(
                    hint: "matricula, CPF ou E-mail",
                    icone:Icons.person,
                  ),
                  const SizedBox(height: 20),
                  // === CAMPO SENHA ===
                  CampoTexto(
                    hint: "Senha",
                    icone: Icons.lock,
                    senha: true, // define que este campo é de senha
                  ),

                    SizedBox(height:8),
                  TextButton (
                    onPressed: () {
                   // ação ao clicar
                    },
                  child: Text(
                    "Esqueci minha senha",
                    style: TextStyle(
                    color: Colors.blue, // cor do texto
                      ),
                    ),
                  )
                ],
              ),
            ),
          )
        ],
      )
    );
  }
  // === METODOS REUTILIZAVEIS ===

}