import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../core/theme/app_colors.dart';
import '../providers/flight_provider.dart';

class FilterBottomSheet
    extends StatefulWidget {

  const FilterBottomSheet({
    super.key,
  });

  @override
  State<FilterBottomSheet> createState() =>
      _FilterBottomSheetState();
}

class _FilterBottomSheetState
    extends State<FilterBottomSheet> {

  double minPrice = 0;
  double maxPrice = 2000;
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      final provider = Provider.of<FlightProvider>(context, listen: false);
      provider.getFiltersData();
      setState(() {
        minPrice = provider.priceMin.toDouble();
        maxPrice = provider.priceMax.toDouble();
      });
    });
  }

  @override
  Widget build(BuildContext context) {

    return Consumer<FlightProvider>(

      builder: (context, provider, child) {

        return Container(

          height: 720.h,

          padding: EdgeInsets.all(20.w),

          decoration: BoxDecoration(

            color: AppColors.background,

            borderRadius:
            BorderRadius.vertical(
              top: Radius.circular(30.r),
            ),
          ),

          child: SingleChildScrollView(

            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,

              children: [

                Center(
                  child: Container(
                    width: 70.w,
                    height: 5.h,

                    decoration: BoxDecoration(
                      color: Colors.grey,

                      borderRadius:
                      BorderRadius.circular(
                          20.r),
                    ),
                  ),
                ),

                SizedBox(height: 20.h),

                Text(
                  "Filters",

                  style: TextStyle(
                    fontSize: 28.sp,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 30.h),

                /// SORT
                title("Sort By"),

                SizedBox(height: 16.h),

                Wrap(
                  spacing: 10.w,

                  children: [

                    sortChip(
                      provider,
                      "Price ↑",
                      "price_asc",
                    ),

                    sortChip(
                      provider,
                      "Price ↓",
                      "price_desc",
                    ),

                    sortChip(
                      provider,
                      "Duration",
                      "duration_asc",
                    ),

                    sortChip(
                      provider,
                      "Departure",
                      "departure_asc",
                    ),
                  ],
                ),

                SizedBox(height: 30.h),

                /// AIRLINES
                title("Airlines"),

                SizedBox(height: 16.h),

                Wrap(
                  spacing: 10.w,
                  runSpacing: 10.h,

                  children: provider.airlines
                      .map(
                        (e) => filterChip(
                      provider,
                      e.airline,
                      provider.selectedAirline ==
                          e.airline,

                          () {

                        provider.updateAirline(
                          e.airline,
                        );
                      },
                    ),
                  )
                      .toList(),
                ),

                SizedBox(height: 30.h),

                /// AIRCRAFT
                title("Aircraft"),

                SizedBox(height: 16.h),

                Wrap(
                  spacing: 10.w,
                  runSpacing: 10.h,

                  children: provider
                      .aircraftTypes
                      .map(
                        (e) => filterChip(
                      provider,
                      e.aircraft,
                      provider.selectedAircraft ==
                          e.aircraft,

                          () {

                        provider.updateAircraft(
                          e.aircraft,
                        );
                      },
                    ),
                  )
                      .toList(),
                ),

                SizedBox(height: 30.h),

                /// STOPS
                title("Stops"),

                SizedBox(height: 16.h),

                Wrap(
                  spacing: 10.w,

                  children: [

                    stopChip(
                      provider,
                      "Direct",
                      0,
                    ),

                    stopChip(
                      provider,
                      "1 Stop",
                      1,
                    ),

                    stopChip(
                      provider,
                      "2 Stops",
                      2,
                    ),
                  ],
                ),

                SizedBox(height: 40.h),
                SizedBox(height: 30.h),

                /// PRICE RANGE
                title("Price Range"),

                SizedBox(height: 20.h),

                RangeSlider(

                  values: RangeValues(
                    minPrice,
                    maxPrice,
                  ),

                  min: 0,
                  max: 2000,

                  divisions: 20,

                  labels: RangeLabels(
                    "\$${minPrice.toInt()}",
                    "\$${maxPrice.toInt()}",
                  ),

                  activeColor: AppColors.primary,

                  onChanged: (values) {
                    setState(() {
                      minPrice = values.start;
                      maxPrice = values.end;
                    });
                    provider.updatePriceRange(
                      minPrice.toInt(),
                      maxPrice.toInt(),
                    );
                  },
                ),

                Row(

                  mainAxisAlignment:
                  MainAxisAlignment.spaceBetween,

                  children: [

                    Text(
                      "\$${minPrice.toInt()}",
                    ),

                    Text(
                      "\$${maxPrice.toInt()}",
                    ),
                  ],
                ),

                /// APPLY

                SizedBox(
                  width: double.infinity,
                  height: 56.h,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18.r),
                      ),
                    ),
                    onPressed: () {
                      provider.searchFlights();
                      Navigator.pop(context);
                    },
                    child: const Text(
                      "Apply Filters",
                      style: TextStyle(color: Colors.white),
                    ),
                  ),
                ),

                SizedBox(height: 16.h),

                SizedBox(
                  width: double.infinity,
                  height: 56.h,
                  child: OutlinedButton(
                    onPressed: () {
                      provider.resetFilters();
                      setState(() {
                        minPrice = 0;
                        maxPrice = 2000;
                      });
                    },
                    child: const Text(
                      "Reset Filters",
                    ),
                  ),
                ),

                SizedBox(height: 16.h),              ],
            ),
          ),
        );
      },
    );
  }

  Widget title(String title) {

    return Text(
      title,

      style: TextStyle(
        fontSize: 20.sp,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget filterChip(
      FlightProvider provider,
      String label,
      bool selected,
      VoidCallback onTap,
      ) {

    return GestureDetector(

      onTap: onTap,

      child: Container(

        padding: EdgeInsets.symmetric(
          horizontal: 18.w,
          vertical: 12.h,
        ),

        decoration: BoxDecoration(

          color: selected
              ? AppColors.primary
              : AppColors.cardColor,

          borderRadius:
          BorderRadius.circular(20.r),
        ),

        child: Text(label),
      ),
    );
  }

  Widget sortChip(
      FlightProvider provider,
      String label,
      String value,
      ) {

    final selected =
        provider.selectedSort == value;

    return GestureDetector(

      onTap: () {
        provider.updateSort(value);
      },

      child: Container(

        padding: EdgeInsets.symmetric(
          horizontal: 18.w,
          vertical: 12.h,
        ),

        decoration: BoxDecoration(

          color: selected
              ? AppColors.primary
              : AppColors.cardColor,

          borderRadius:
          BorderRadius.circular(20.r),
        ),

        child: Text(label),
      ),
    );
  }

  Widget stopChip(
      FlightProvider provider,
      String label,
      int value,
      ) {

    final selected =
        provider.selectedStops == value;

    return GestureDetector(

      onTap: () {
        provider.updateStops(value);
      },

      child: Container(

        padding: EdgeInsets.symmetric(
          horizontal: 18.w,
          vertical: 12.h,
        ),

        decoration: BoxDecoration(

          color: selected
              ? AppColors.primary
              : AppColors.cardColor,

          borderRadius:
          BorderRadius.circular(20.r),
        ),

        child: Text(label),
      ),
    );
  }
}