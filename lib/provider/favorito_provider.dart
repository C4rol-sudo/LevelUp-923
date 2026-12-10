import 'package:flutter/material.dart';
import '../domain/universidade.dart';

class FavoritoProvider extends ChangeNotifier{

  final List<Universidade> _favoritosUni = [];

  void addFavorito(Universidade universidade){
    bool jaExiste = _favoritosUni.any((u) => u.razao_social == universidade.razao_social);
    if (!jaExiste) {
      _favoritosUni.add(universidade);
      notifyListeners();
    }
  }

  void removeFavorito(Universidade universidade){
    _favoritosUni.removeWhere((u) => u.razao_social == universidade.razao_social);
    notifyListeners();
  }

  List<Universidade> get favoritosUni => _favoritosUni;

}