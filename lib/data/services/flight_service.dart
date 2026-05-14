import '../../core/network/api_service.dart';
import '../models/aircraft_model.dart';
import '../models/airline_model.dart';
import '../models/airport_model.dart';
import '../models/flight_model.dart';

class FlightService {

  final ApiService apiService =
  ApiService();


  Future<List<AirlineModel>>
  getAirlines() async {

    final response = await apiService.post(
      "/airlines",
      {
        "search": "",
        "limit": 20,
        "page": 1,
      },
    );

    final airlines =
    response.data['data']['airlines'];

    return List.generate(
      airlines.length,
          (index) => AirlineModel.fromJson(
        airlines[index],
      ),
    );
  }

  Future<List<AircraftModel>>
  getAircraftTypes() async {

    final response = await apiService.post(
      "/aircraft-types",
      {
        "search": "",
        "limit": 20,
        "page": 1,
      },
    );

    final aircrafts =
    response.data['data']
    ['aircraft_types'];

    return List.generate(
      aircrafts.length,
          (index) => AircraftModel.fromJson(
        aircrafts[index],
      ),
    );
  }

  Future<List<AirportModel>>
  getDepartureAirports(
      String search,
      ) async {

    final response = await apiService.post(
      "/airports/from",
      {
        "search": search,
        "limit": 10,
        "page": 1,
      },
    );

    final airports =
    response.data['data']['airports'];

    return List.generate(
      airports.length,
          (index) => AirportModel.fromJson(
        airports[index],
      ),
    );
  }

  Future<List<AirportModel>>
  getArrivalAirports(
      String search,
      ) async {

    final response = await apiService.post(
      "/airports/to",
      {
        "search": search,
        "limit": 10,
        "page": 1,
      },
    );

    final airports =
    response.data['data']['airports'];

    return List.generate(
      airports.length,
          (index) => AirportModel.fromJson(
        airports[index],
      ),
    );
  }



  Future<List<FlightModel>>
  searchFlights({

    String from = "CGK",

    String to = "NRT",
    
    String date = "",

    int passengers = 1,

    String sortBy = "price_asc",

    String airline = "",

    int priceMin = 0,

    int priceMax = 2000,

    int stops = 0,

    String aircraftType = "",

    int page = 1,

    int limit = 10,

  }) async {

    final response = await apiService.post(

      "/search",

      {

        "from": from,

        "to": to,
        
        "date": date,

        "passengers": passengers,

        "sort_by": sortBy,

        "page": page,

        "limit": limit,

        "filters": {

          "airline": airline,

          "price_min": priceMin,

          "price_max": priceMax,

          "stops": stops,

          "aircraft_type": aircraftType,
        }
      },
    );

    final flights =
    response.data['data']['flights'];

    return List.generate(

      flights.length,

          (index) => FlightModel.fromJson(
        flights[index],
      ),
    );
  }



  Future<List<FlightModel>> getFlightList({
    String sortBy = "price_asc",
    int page = 1,
    int limit = 10,
    String airline = "",
    int priceMin = 0,
    int priceMax = 2000,
    int stops = 0,
    String aircraftType = "",
  }) async {
    final response = await apiService.post(
      "/list",
      {
        "sort_by": sortBy,
        "page": page,
        "limit": limit,
        "filters": {
          "airline": airline,
          "price_min": priceMin,
          "price_max": priceMax,
          "stops": stops,
          "aircraft_type": aircraftType,
        }
      },
    );

    final flights = response.data['data']['flights'];
    return List.generate(
      flights.length,
      (index) => FlightModel.fromJson(flights[index]),
    );
  }

  Future<FlightModel> getFlightDetails(int id) async {
    final response = await apiService.post(
      "/flight",
      {"id": id},
    );

    return FlightModel.fromJson(response.data['data']['flight']);
  }
}