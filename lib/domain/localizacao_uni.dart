class LocalizacaoUni {
  double? latitude;
  double? longitude;
  late String cep;

  LocalizacaoUni.fromjson(Map<String, dynamic> json) {
    final coordinates = json['location']?['coordinates'];

    cep = json['cep']?.toString() ?? '';
    latitude = coordinates?['latitude'] != null
        ? double.tryParse(coordinates['latitude'].toString())
        : null;
    longitude = coordinates?['longitude'] != null
        ? double.tryParse(coordinates['longitude'].toString())
        : null;
  }
}