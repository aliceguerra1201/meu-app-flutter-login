import 'package:flutter/material.dart';

// Criação de um widget personalizado reutilizavel

class CampoTexto extends StatefulWidget{
  // Texto que aparecde dentro do app
  final String hint;
  // Icone que aparece a esquerda
  final IconData icone;
  // Define se o campo será de snenha ou ñ 
  final bool senha;
  // Construtor de Widget
  const CampoTexto({
    super.key,
    required this.hint,
    required this.icone,
    this.senha = false, //Valor padrao da senha é false 
  });

  // Cria o estado do Widget
  @override
  State<CampoTexto> createState() => _CampoTextoState();
}

// Classe que controla o estado do CampoTexto

class _CampoTextoState extends State<CampoTexto>{
  // Controle se a senha sera visivel ou oculta 
  bool ocultarSenha = true;
  @override

  Widget build(BuildContext contex){
    return TextField(
      // Se for senha,use obscureText 
      obscureText: widget.senha ? ocultarSenha: false,

      decoration:InputDecoration(
        // Texto de dica
        hintText: widget.hint,
        // Fundo Branco
        filled: true,
        fillColor: Colors.white,
        // Icone a esquerda
        prefixIcon: Icon(widget.icone),

        // Se for senha ,adiciona o botao de vizualizar
        suffixIcon: widget.senha ? IconButton(

          
        // Icone muda conforme o estado 
          icon: Icon(
            ocultarSenha ? Icons.visibility: Icons.visibility_off
          ),
          // ao clicar altera a visibilidade 
          onPressed: (){
            setState(() {
              ocultarSenha = !ocultarSenha;
            });
          },
        ): null,
        // Borda arredondada
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide.none,
        ),

      ),
    );
  }
}


