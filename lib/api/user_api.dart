import 'package:dio/dio.dart';
import 'package:levelup/domain/user.dart';




class UserApi {
  final dio = Dio();//instância que o aplicativo tem capacidade de conversar com internet.
  final String urlApi = 'https://github.com/ssm17-cmd/fake-api';//endereço da API fake




  Future<bool> login(String username, String password) async {//indica que a chamada é assíncrona e irá retornar um valor do tipo bool
    final response = await dio.get(urlApi);
//Acessa o endereço na internet, baixa os dados e guarda a lista de usuários recebida dentro de listaJson

    //a api responde e entrega os dados em várias listas:
    List<dynamic> listaJson = response.data;




    for (var json in listaJson) {//olha ficha por ficha
      User usuario = User.fromJson(json);//pega a ficha atual e converte em um objeto do tipo da classe user




      if (usuario.usuario == username && usuario.senha == password) {//Compara usuario.usuario == username
        // && usuario.senha == password
        return true;

      }
    }




    return false;
  }
}
