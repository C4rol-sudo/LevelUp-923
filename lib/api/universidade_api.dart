import 'package:dio/dio.dart';
import '../domain/universidade.dart';

class UniversidadeApi {
  final dio = Dio();

  Future<Universidade?> findByCnpj(String cnpj) async {
    try {
      final cnpjLimpo = cnpj.replaceAll(RegExp(r'\D'), '');

      final resposta = await dio.get('https://brasilapi.com.br/api/cnpj/v1/$cnpjLimpo');

      if (resposta.statusCode == 200) {
        return Universidade.fromjson(resposta.data);
      }
    } catch (e) {
      print('Erro ao buscar CNPJ $cnpj: $e');
    }
    return null;
  }

  Future<List<Universidade>> listarUniversidades() async {

    List<String> listaCnpjs = [
      '24464109000148',
      '02436870000133',
      '12.517.793/0001-08',
      '24134488000108',
      '24.134.488/0001-08',
      '63.025.530/0001-04',
    ];

    try {

      final resultados = await Future.wait(
        listaCnpjs.map((cnpj) => findByCnpj(cnpj)),
      );

      return resultados.whereType<Universidade>().toList();
    } catch (e) {
      print('Erro ao carregar lista de universidades: $e');
      return [];
    }
  }
}