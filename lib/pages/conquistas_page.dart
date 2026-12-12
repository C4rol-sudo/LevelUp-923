import 'package:flutter/material.dart';
import 'package:levelup/api/conquistas_api.dart';

class ConquistasPage extends StatefulWidget {
  const ConquistasPage({super.key});

  @override
  State<ConquistasPage> createState() => _ConquistasPageState();
}

class _ConquistasPageState extends State<ConquistasPage> {
  final ConquistasApi _conquistasApi = ConquistasApi();
  late Future<List<AlunoDestaque>> _futureConquistas;

  @override
  void initState() {
    super.initState();
    _futureConquistas = _ConquistasApi.fetchConquistasEnem();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Conquistas ENEM 2026'),
        backgroundColor: Colors.teal,
      ),
      body: FutureBuilder<List<AlunoDestaque>>(
        future: _futureConquistas,
        builder: (context, snapshot) {

          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(
                'Erro ao carregar conquistas: ${snapshot.error}',
                style: const TextStyle(color: Colors.red),
              ),
            );
          }
          if (snapshot.hasData && snapshot.data!.isNotEmpty) {
            final alunos = snapshot.data!;

            return ListView.builder(
              itemCount: alunos.length,
              itemBuilder: (context, index) {
                final aluno = alunos[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.amber,
                      child: Text('#${index + 1}'),
                    ),
                    title: Text(
                      aluno.nome,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text('${aluno.conquista} • ${aluno.estado}'),
                    trailing: Text(
                      '${aluno.pontuacao} pts',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.deepPurple,
                      ),
                    ),
                  ),
                );
              },
            );
          }
          return const Center(
            child: Text('Nenhuma conquista de aluno encontrado.'),
          );
        },
      ),
    );
  }
}
