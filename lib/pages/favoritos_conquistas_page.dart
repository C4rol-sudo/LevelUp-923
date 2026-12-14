import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:levelup/provider/conquistas_provider.dart';

class FavoritosConquistasPage extends StatelessWidget {
  const FavoritosConquistasPage ({super.key});

  @override
  Widget build(BuildContext context){
    final provider = context.watch<ConquistasProvider>();
    final favoritos = provider.favoritosConquistas;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Conquistas Favoritas'),
        backgroundColor: Colors.teal,
      ),
      body: favoritos.isEmpty
        ? const Center(
        child: Text('Nenhuma conquista favoritada ainda.'),
      )
          : ListView.builder(
        itemCount: favoritos.length,
        itemBuilder: (context, index){
          final aluno = favoritos[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: ListTile(
              leading: const CircleAvatar(
                backgroundColor: Colors.amber,
                child: Icon(Icons.star, color: Colors.white),
              ),
              title: Text(
                aluno.nome,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text('${aluno.conquista} • ${aluno.estado}'),
              trailing: IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: () {
                  provider.removeFavorito(aluno);
                },
              ),
            )
          );
        }
      )
    );

  }

}
