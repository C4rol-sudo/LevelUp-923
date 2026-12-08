class Universidade{

  late String uf;
  late String cep;
  late String municipio;
  late String nome_fantasia;

  Universidade.fromjson(Map<String, dynamic>json ){
    nome_fantasia = json['nome_fantasia'];
    uf = json['uf'];
    municipio = json['municipio'];
    cep = json['cep'];
  }

}