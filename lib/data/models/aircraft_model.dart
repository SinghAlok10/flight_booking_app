class AircraftModel {

  final String aircraft;

  AircraftModel({
    required this.aircraft,
  });

  factory AircraftModel.fromJson(
      Map<String, dynamic> json) {

    return AircraftModel(
      aircraft: json['aircraft'] ?? '',
    );
  }
}