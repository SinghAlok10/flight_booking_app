class FlightModel {

  final int id;

  final String airlineName;

  final String airlineLogo;

  final String flightNumber;

  final String departureTime;

  final String departureCode;

  final String arrivalTime;

  final String arrivalCode;

  final String duration;

  final int stops;

  final String aircraftType;

  final double price;

  FlightModel({

    required this.id,

    required this.airlineName,

    required this.airlineLogo,

    required this.flightNumber,

    required this.departureTime,

    required this.departureCode,

    required this.arrivalTime,

    required this.arrivalCode,

    required this.duration,

    required this.stops,

    required this.aircraftType,

    required this.price,
  });

  factory FlightModel.fromJson(
      Map<String, dynamic> json,
      ) {

    return FlightModel(

      id: json['id'],

      airlineName:
      json['airline_name'] ?? "",

      airlineLogo:
      json['airline_logo'] ?? "",

      flightNumber:
      json['flight_number'] ?? "",

      departureTime:
      json['departure']['time'] ?? "",

      departureCode:
      json['departure']['airport_code']
          ?? "",

      arrivalTime:
      json['arrival']['time'] ?? "",

      arrivalCode:
      json['arrival']['airport_code']
          ?? "",

      duration:
      json['duration'] ?? "",

      stops:
      json['stops'] ?? 0,

      aircraftType:
      json['aircraft_type'] ?? "",

      price: json['price'] != null
          ? (json['price'] is Map
              ? double.parse((json['price']['amount'] ?? 0).toString())
              : double.parse(json['price'].toString()))
          : 0.0,
    );
  }
}