import 'package:flutter/material.dart';

// main() - ponto de entrada do sistema
// runApp() - iniciar o app
// Material - visual padrao (botoes, textos, icones, AppBar)
void main() { // void - nao retorna, main - obrigatorio
// Inicia o app
  runApp(const MyApp()); // Receber um Widget
}
//raiz ados widgets, o primeiro de todos
//StatelessWidgets - widget sem estado 
class MyApp extends StatelessWidget {
  const MyApp({super.key}); //Construtor do Widget

  // This widget is the root of your application.
  @override
  //O metodo build e o responsavel por desenhar a tela
  Widget build(BuildContext context) {
    //MaterialApp - representa o apricativo completo (tela, navegacao, idioma, rotas)
    return MaterialApp(
      title: 'Meu primeiro App',
      theme: ThemeData( //Configurando um tema
        primarySwatch: Colors.blue, //definindo uma cor principal
        colorScheme: .fromSeed(
          seedColor: const Color.fromARGB(255, 18, 184, 9)
          ),
      ),
      //Definido tela inicial
      home: const MyHomePage(title: 'Clicker game'),
    );
  }
}
//Criacao de tela inicial - MyHomePage
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    //Scarffold - Estrutura da tela
    return Scaffold(
      //Barra superior - AppBar
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary, // controla a cor dado no inicio
        title: Text(widget.title), // chama o titulo
      ),
      body: Center( // alinhamento do body

        child: Column( //como se fossem divisoes em colunas
          //dentro de um filho podem ter varios outros filhos

          mainAxisAlignment: .center,
          children: [
            const Text('So you have pushed the button this many times:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Click here',
        child: const Icon(Icons.add),
      ),
    );
  }
}
