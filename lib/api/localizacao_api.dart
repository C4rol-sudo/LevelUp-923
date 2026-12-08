import 'package:dio/dio.dart';
import '../domain/localizacao_uni.dart';
import '../domain/universidade.dart';

class LocalizacaoApi {
  final dio = Dio();

  Future<LocalizacaoUni?> findByCep(String cep) async {
    try {

      final cepLimpo = cep.replaceAll(RegExp(r'\D'), '');

      final resposta = await dio.get('https://brasilapi.com.br/api/cep/v2/$cepLimpo');

      if (resposta.statusCode == 200) {
        return LocalizacaoUni.fromjson(resposta.data);
      }
    } catch (e) {
      print('Erro ao buscar CEP $cep: $e');
    }
    return null;
  }
  Future<LocalizacaoUni?> findByUniversidade(Universidade universidade) async {
    return await findByCep(universidade.cep);
  }

  }
