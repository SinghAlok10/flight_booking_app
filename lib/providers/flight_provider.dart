import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/models/aircraft_model.dart';
import '../data/models/airline_model.dart';
import '../data/models/airport_model.dart';
import '../data/models/flight_model.dart';
import '../data/services/flight_service.dart';

class FlightProvider extends ChangeNotifier {
  final FlightService service = FlightService();

  bool isLoading = false;
  bool isPaginationLoading = false;
  bool isAirportLoading = false;

  List<FlightModel> flights = [];

  List<AirportModel> departureAirports = [];
  List<AirportModel> arrivalAirports = [];
  List<AirlineModel> airlines = [];
  List<AircraftModel> aircraftTypes = [];

  String fromAirport = "CGK";
  String toAirport = "NRT";
  int passengers = 1;
  DateTime travelDate = DateTime.now();

  String selectedAirline = "";
  String selectedAircraft = "";
  int selectedStops = 0;
  String selectedSort = "price_asc";
  int priceMin = 0;
  int priceMax = 2000;

  int currentPage = 1;
  int limit = 10;
  bool hasMore = true;

  String? errorMessage;

  FlightProvider() {
    //  safe async call
    Future.microtask(() => _loadPreferences());
  }

  // LOAD PREFS

  Future<void> _loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();

    fromAirport = prefs.getString('fromAirport') ?? "CGK";
    toAirport = prefs.getString('toAirport') ?? "NRT";
    passengers = prefs.getInt('passengers') ?? 1;

    final dateStr = prefs.getString('travelDate');
    if (dateStr != null) {
      travelDate = DateTime.parse(dateStr);
    }

    selectedSort = prefs.getString('selectedSort') ?? "price_asc";

    notifyListeners();
  }

  // SAVE PREFS

  Future<void> _savePreferences() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString('fromAirport', fromAirport);
    await prefs.setString('toAirport', toAirport);
    await prefs.setInt('passengers', passengers);
    await prefs.setString('travelDate', travelDate.toIso8601String());
    await prefs.setString('selectedSort', selectedSort);
  }


  // UPDATE METHODS

  void updatePassengers(int value) {
    passengers = value;
    _savePreferences();
    notifyListeners();
  }

  void updateTravelDate(DateTime date) {
    travelDate = date;
    _savePreferences();
    notifyListeners();
  }

  void updateAirline(String value) {
    selectedAirline = value;
    notifyListeners();
  }

  void updateAircraft(String value) {
    selectedAircraft = value;
    notifyListeners();
  }

  void updateStops(int value) {
    selectedStops = value;
    notifyListeners();
  }

  void updateSort(String value) {
    selectedSort = value;
    _savePreferences();
    notifyListeners();
  }

  void updatePriceRange(int min, int max) {
    priceMin = min;
    priceMax = max;
    notifyListeners();
  }

  void resetFilters() {
    selectedAirline = "";
    selectedAircraft = "";
    selectedStops = 0;
    selectedSort = "price_asc";
    priceMin = 0;
    priceMax = 2000;
    notifyListeners();
  }

  void updateFromAirport(String code) {
    fromAirport = code;
    _savePreferences();
    notifyListeners();
  }

  void updateToAirport(String code) {
    toAirport = code;
    _savePreferences();
    notifyListeners();
  }


  // FILTER DATA

  Future<void> getFiltersData() async {
    try {
      airlines = await service.getAirlines();
      aircraftTypes = await service.getAircraftTypes();
      notifyListeners();
    } catch (e) {
      debugPrint(e.toString());
    }
  }


  // AIRPORT SEARCH

  Future<void> searchDepartureAirport(String search) async {
    try {
      isAirportLoading = true;
      notifyListeners();

      departureAirports = await service.getDepartureAirports(search);
    } catch (e) {
      debugPrint(e.toString());
    } finally {
      isAirportLoading = false;
      notifyListeners();
    }
  }

  Future<void> searchArrivalAirport(String search) async {
    try {
      isAirportLoading = true;
      notifyListeners();

      arrivalAirports = await service.getArrivalAirports(search);
    } catch (e) {
      debugPrint(e.toString());
    } finally {
      isAirportLoading = false;
      notifyListeners();
    }
  }


  /// FLIGHT SEARCH (PAGINATION)

  Future<void> searchFlights({
    bool isLoadMore = false,
  }) async {
    try {
      errorMessage = null;

      if (isLoadMore) {
        isPaginationLoading = true;
        currentPage++;
      } else {
        isLoading = true;
        currentPage = 1;
        hasMore = true;
      }

      notifyListeners();

      final newFlights = await service.searchFlights(
        from: fromAirport,
        to: toAirport,
        date:
        "${travelDate.year}-${travelDate.month.toString().padLeft(2, '0')}-${travelDate.day.toString().padLeft(2, '0')}",
        passengers: passengers,
        sortBy: selectedSort,
        airline: selectedAirline,
        aircraftType: selectedAircraft,
        stops: selectedStops,
        priceMin: priceMin,
        priceMax: priceMax,
        page: currentPage,
        limit: limit,
      );

      if (isLoadMore) {
        flights.addAll(newFlights);
      } else {
        flights = newFlights;
      }

      if (newFlights.length < limit) {
        hasMore = false;
      }
    } catch (e) {
      errorMessage = e.toString();
      debugPrint(e.toString());
    } finally {
      isLoading = false;
      isPaginationLoading = false;
      notifyListeners();
    }
  }
}