import 'dart:convert';
import 'package:dio/dio.dart';

class AlunoDestaque {
  final String nome;
  final int pontuacao;
  final String estado;
  final String conquista;
  final double latitude;
  final double longitude;

  AlunoDestaque({
    required this.nome,
    required this.pontuacao,
    required this.estado,
    required this.conquista,
    required this.latitude,
    required this.longitude,
  });

  factory AlunoDestaque.fromJson(Map<String, dynamic> json) {
    return AlunoDestaque(
      nome: json['nome'] ?? 'Estudante',
      pontuacao: json['pontuacao'] ?? 0,
      estado: json['estado'] ?? 'BR',
      conquista: json['conquista'] ?? 'Nota 1000',
      latitude: (json['latitude'] ?? -15.793889).toDouble(),
      longitude: (json['longitude'] ?? -47.882778).toDouble(),
    );
  }
}

class ConquistasApi {
  final dio = Dio();

  Future<List<AlunoDestaque>> fetchConquistasEnem() async {
    final response = await dio.get(
      'https://raw.githubusercontent.com/C4rol-sudo/LevelUp-923/refs/heads/main/enem_ranking.json',
    );

    if (response.statusCode == 200) {
      final decoded = response.data is String
          ? jsonDecode(response.data)
          : response.data;
      List<dynamic> data = decoded;
      return data.map((json) => AlunoDestaque.fromJson(json)).toList();
    } else {
      throw Exception('Falha ao carregar as conquistas do ENEM');
    }
  }
}
