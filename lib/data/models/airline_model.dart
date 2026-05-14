class AirlineModel {

  final String airline;

  AirlineModel({
    required this.airline,
  });

  factory AirlineModel.fromJson(
      Map<String, dynamic> json) {

    return AirlineModel(
      airline: json['airline'] ?? '',
    );
  }
}