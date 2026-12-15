import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefs {//SERVE PARA LEMBRAR SE JÁ FOI FEITO LOGIN ANTES
  Future<void> setUserStatus(bool value) async {//abrir a caixa de memória e gravar true(logado) ou false (deslogado)
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setBool('USER', value);
  }

  Future<bool> getUserStatus() async {//Vai procurar na memória o que está salvo na etiqueta USER
    SharedPreferences prefs = await SharedPreferences.getInstance();
    bool? status = prefs.getBool('USER');

    // if (status == null) {
    //   return false;
    // } else {
    //   return status; // true ou false
    // }
    return status ?? false;
  }
}
