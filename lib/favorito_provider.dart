import 'package:flutter/material.dart';
import '../domain/universidade.dart';

class FavoritoProvider extends ChangeNotifier{

  List<Universidade> _favoritosUni = [];
  addFavorito(Universidade universidade){
    _favoritosUni.add(universidade);
  }

  List<Universidade> get favoritosUni => _favoritosUni;

}