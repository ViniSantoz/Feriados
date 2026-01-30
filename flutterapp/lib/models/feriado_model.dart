class FeriadoModel {
  String? id;
  String? date;
  String? type;
  String? name;
  String? fullName;

  FeriadoModel({this.id,this.date, this.type, this.name, this.fullName});

  static FeriadoModel fromJson(Map<String, dynamic> json) {
    return FeriadoModel(
      id: json['id'] ?? '',
      date: json['date'] ?? '',
      type: json['type'] ?? '',
      name: json['name'] ?? '',
      fullName: json['fullName'] ?? '',
    );
  }

  static Map<String, dynamic> toJson(FeriadoModel feriadoModel) {
    Map<String, dynamic> json = {
      'date':feriadoModel.date,
      'name': feriadoModel.name,
      'type': feriadoModel.type,
      'fullName': feriadoModel.fullName,
    };
    return json;
  }
}
