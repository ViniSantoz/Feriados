import 'dart:convert';

import 'package:flutterapp/models/feriado_model.dart';
import 'package:flutterapp/utils/constants.dart';
import 'package:http/http.dart' as http;

class FeriadoRepository {
  final url = Uri.parse('$URL_FERIADO');

  Future<List<FeriadoModel>> getAll() async {
    final feriadoList = <FeriadoModel>[];
    final response = await http.get(url);
    if (response.statusCode == 200) {
      final jsonData = jsonDecode(response.body) as List;

      for (var feriado in jsonData) {
        feriadoList.add(FeriadoModel.fromJson(feriado));
      }
      return feriadoList;
    }
    throw Exception('Problemas ao carregar feriados');
  }
}
