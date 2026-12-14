import 'package:flutter/material.dart';
import 'package:levelup/api/conquistas_api.dart';

  class ConquistasProvider extends ChangeNotifier{
    final List<AlunoDestaque> _favoritosConquistas = [];

    void addFavorito (AlunoDestaque aluno) {
      bool jaExiste = _favoritosConquistas.any(
          (c) => c.nome == aluno.nome && c.conquista == aluno.conquista,
      );
      if (!jaExiste) {
        _favoritosConquistas.add(aluno);
        notifyListeners();
      }
    }
    void removeFavorito(AlunoDestaque aluno) {
      _favoritosConquistas.removeWhere(
          (c) => c.nome == aluno.nome && c.conquista == aluno.conquista,
      );
      notifyListeners();
    }
    List<AlunoDestaque> get favoritosConquistas => _favoritosConquistas;

  }
