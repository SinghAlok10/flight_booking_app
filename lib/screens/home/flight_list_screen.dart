import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_colors.dart';
import '../../providers/flight_provider.dart';
import '../../widgets/filter_bottomsheet.dart';
import '../../widgets/flight_card.dart';
import '../../widgets/flight_card_shimmer.dart';

class FlightListScreen extends StatefulWidget {
  const FlightListScreen({super.key});

  @override
  State<FlightListScreen> createState() => _FlightListScreenState();
}

class _FlightListScreenState extends State<FlightListScreen> {
  final ScrollController scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    final provider = Provider.of<FlightProvider>(context, listen: false);
    provider.searchFlights();

    scrollController.addListener(() {
      if (scrollController.position.pixels >= scrollController.position.maxScrollExtent - 200) {
        if (!provider.isPaginationLoading && provider.hasMore) {
          provider.searchFlights(isLoadMore: true);
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Flights"),
        actions: [
          IconButton(
            onPressed: () {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                backgroundColor: Colors.transparent,
                builder: (_) => const FilterBottomSheet(),
              );
            },
            icon: const Icon(Icons.tune),
          )
        ],
      ),
      body: Consumer<FlightProvider>(
        builder: (context, provider, child) {
          if (provider.isLoading) {
            return ListView.builder(
              padding: EdgeInsets.all(16.w),
              itemCount: 5,
              itemBuilder: (context, index) => const FlightCardShimmer(),
            );
          }

          if (provider.errorMessage != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline, color: Colors.redAccent, size: 48),
                  SizedBox(height: 16.h),
                  Text(
                    provider.errorMessage!,
                    style: const TextStyle(color: Colors.white70),
                    textAlign: TextAlign.center,
                  ),
                  TextButton(
                    onPressed: () => provider.searchFlights(),
                    child: const Text("Retry"),
                  ),
                ],
              ),
            );
          }

          if (provider.flights.isEmpty) {
            return RefreshIndicator(
              onRefresh: () => provider.searchFlights(),
              child: Stack(
                children: [
                  ListView(),
                  Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.flight_takeoff, color: Colors.white24, size: 80.sp),
                        SizedBox(height: 20.h),
                        Text(
                          "No Flights Found",
                          style: TextStyle(
                            fontSize: 20.sp,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 10.h),
                        const Text(
                          "Try adjusting your filters",
                          style: TextStyle(color: Colors.white54),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              await provider.searchFlights();
            },
            child: ListView.builder(
              controller: scrollController,
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.all(16.w),
              itemCount: provider.flights.length + (provider.isPaginationLoading ? 1 : 0),
              itemBuilder: (context, index) {
                if (index >= provider.flights.length) {
                  return Padding(
                    padding: EdgeInsets.all(20.w),
                    child: const Center(
                      child: CircularProgressIndicator(),
                    ),
                  );
                }

                final flight = provider.flights[index];
                return TweenAnimationBuilder(
                  duration: Duration(milliseconds: 400 + (index * 100)),
                  tween: Tween<double>(begin: 0, end: 1),
                  builder: (context, double value, child) {
                    return Opacity(
                      opacity: value,
                      child: Transform.translate(
                        offset: Offset(0, 30 * (1 - value)),
                        child: child,
                      ),
                    );
                  },
                  child: FlightCard(
                    flight: flight,
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        "/details",
                        arguments: flight.id,
                      );
                    },
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }

  Widget airportSection(String code, String time) {
    return Column(
      children: [
        Text(
          code,
          style: TextStyle(
            fontSize: 28.sp,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 8.h),
        Text(
          time,
          style: const TextStyle(
            color: AppColors.textGrey,
          ),
        ),
      ],
    );
  }
}