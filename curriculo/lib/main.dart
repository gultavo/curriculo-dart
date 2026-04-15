import 'package:flutter/material.dart';

Map<String, List<String>> dicio = {
  'projetos': [
    'Katowice 2014 BOT Searcher',
    'Infomapa Geográfico Catarinense',
    'Jogo da Velha Triangular',
    'Sudoku',
    'Campo minado',
    'Cinema JS',
    'Ronei Vidros',
  ],
  'escolaridade': [
    'Ensino Fundamental',
    'Inglês Fluente',
    'Arduino Básico',
    'Excel Intermediário',
  ],
  'recomendacao': ['IFC: Campus Concórdia'],
};

void main() {
  runApp(MaterialApp(home: PaginaInicial(), debugShowCheckedModeBanner: false));
}

class PaginaInicial extends StatefulWidget {
  const PaginaInicial({super.key});

  @override
  State<PaginaInicial> createState() => _PaginaInicialState();
}

class _PaginaInicialState extends State<PaginaInicial> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => AdicionarInfo()),
              );
            },
            icon: Icon(Icons.add_circle),
          ),
        ],
        centerTitle: true,
        backgroundColor: Colors.green,
        title: Text("Currículo"),
      ),
      body: ListView(
        padding: EdgeInsets.all(25.0),
        children: [
          FittedBox(
            fit: BoxFit.contain,
            child: 
            CircleAvatar(
            backgroundImage: AssetImage("images/eu.jpeg"),
            radius: 110,
          ),
          ),
          

          Container(
            padding: EdgeInsets.all(20.0),
            child: Center(
              child: Text(
                "Gustavo Borsatto Ritter",
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 20),
              ),
            ),
          ),

          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Escolaridade()),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green[400],
              fixedSize: Size(10, 60),
            ),
            child: Text(
              "Escolaridade",
              style: TextStyle(
                fontWeight: FontWeight.w400,
                fontSize: 20,
                color: Colors.white,
              ),
            ),
          ),

          SizedBox(height: 8.0),

          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Projetos()),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green[400],
              fixedSize: Size(10, 60),
            ),
            child: Text(
              "Projetos",
              style: TextStyle(
                fontWeight: FontWeight.w400,
                fontSize: 20,
                color: Colors.white,
              ),
            ),
          ),

          SizedBox(height: 8.0),

          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Recomendacao()),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green[400],
              fixedSize: Size(10, 60),
            ),
            child: Text(
              "Recomendação",
              style: TextStyle(
                fontWeight: FontWeight.w400,
                fontSize: 20,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class AdicionarInfo extends StatefulWidget {
  const AdicionarInfo({super.key});

  @override
  State<AdicionarInfo> createState() => _AdicionarInfoState();
}

class _AdicionarInfoState extends State<AdicionarInfo> {

  @override
  Widget build(BuildContext context) {
    TextEditingController recomendacao = TextEditingController();
    TextEditingController projetos = TextEditingController();
    TextEditingController escolaridade = TextEditingController();

    return Scaffold(
      appBar: AppBar(
        title: Text("Adicionar Informações"),
        backgroundColor: Colors.green[400],
        centerTitle: true,
      ),
      body: ListView(
        padding: EdgeInsets.all(30.0),
        children: [
          TextField(
            controller: recomendacao,
            decoration: InputDecoration(
              labelText: "Recomendação",
              border: OutlineInputBorder()
            ),
          ),
          SizedBox(height: 10),
          TextField(
            controller: projetos,
            decoration: InputDecoration(
              labelText: "Projetos",
              border: OutlineInputBorder()
            ),
          ),
          SizedBox(height: 10),
          TextField(
            controller: escolaridade,
            decoration: InputDecoration(
              labelText: "Escolaridade",
              border: OutlineInputBorder()
            ),
          ),
          SizedBox(height: 10),
          ElevatedButton(style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green[400],
              fixedSize: Size(10, 60),
            ), onPressed: () {
            if (escolaridade.text.isNotEmpty) {
              dicio['escolaridade']!.add(escolaridade.text);
            }
            if (projetos.text.isNotEmpty) {
              dicio['projetos']!.add(projetos.text);
            }
            if (recomendacao.text.isNotEmpty) {
              dicio['recomendacao']!.add(recomendacao.text);
            }
            Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => PaginaInicial()),
              );
          }, 
          child: Text('Adicionar', style: TextStyle(color: Colors.white, fontSize: 22),))
        ],
      ),
    );
  }
}

class Escolaridade extends StatefulWidget {
  const Escolaridade({super.key});

  @override
  State<Escolaridade> createState() => _EscolaridadeState();
}

class _EscolaridadeState extends State<Escolaridade> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Escolaridade"),
        backgroundColor: Colors.green[700],
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(30.0),
        itemCount: dicio['escolaridade']!.length,
        itemBuilder: (BuildContext context, int index) {
          return Dismissible(
            key: Key(dicio['escolaridade']![index]),
            background: Container(color: Colors.red,),
            onDismissed: (DismissDirection direction) {
              setState(() {
                dicio['escolaridade']!.removeAt(index);
              });
            },
            child: ListTile(
              title: Text(dicio['escolaridade']![index])
            ),
          );
        },
      ),
    );
  }
}

class Projetos extends StatefulWidget {
  const Projetos({super.key});

  @override
  State<Projetos> createState() => _ProjetosState();
}

class _ProjetosState extends State<Projetos> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Projetos"),
        backgroundColor: Colors.blue[700],
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(30.0),
        itemCount: dicio['projetos']!.length,
        itemBuilder: (BuildContext context, int index) {
          return Dismissible(
            key: Key(dicio['projetos']![index]),
            background: Container(color: Colors.red,),
            onDismissed: (DismissDirection direction) {
              setState(() {
                dicio['projetos']!.removeAt(index);
              });
            },
            child: ListTile(
              title: Text(dicio['projetos']![index])
            ),
          );
        },
      ),
    );
  }
}

class Recomendacao extends StatefulWidget {
  const Recomendacao({super.key});

  @override
  State<Recomendacao> createState() => _RecomendacaoState();
}

class _RecomendacaoState extends State<Recomendacao> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Recomendação"),
        backgroundColor: const Color.fromARGB(255, 55, 92, 255),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(30.0),
        itemCount: dicio['recomendacao']!.length,
        itemBuilder: (BuildContext context, int index) {
          return Dismissible(
            key: Key(dicio['recomendacao']![index]),
            background: Container(color: Colors.red,),
            onDismissed: (DismissDirection direction) {
              setState(() {
                dicio['recomendacao']!.removeAt(index);
              });
            },
            child: ListTile(
              title: Text(dicio['recomendacao']![index])
            ),
          );
        },
      ),
    );
  }
}
