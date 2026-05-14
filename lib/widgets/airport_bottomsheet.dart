import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../core/theme/app_colors.dart';
import '../providers/flight_provider.dart';

class AirportBottomSheet
    extends StatefulWidget {

  final bool isFrom;

  const AirportBottomSheet({
    super.key,
    required this.isFrom,
  });

  @override
  State<AirportBottomSheet> createState() =>
      _AirportBottomSheetState();
}

class _AirportBottomSheetState
    extends State<AirportBottomSheet> {

  final TextEditingController controller =
  TextEditingController();

  Timer? debounce;

  @override
  void initState() {
    super.initState();

    Future.microtask(() {

      if (widget.isFrom) {

        Provider.of<FlightProvider>(
          context,
          listen: false,
        ).searchDepartureAirport("");

      } else {

        Provider.of<FlightProvider>(
          context,
          listen: false,
        ).searchArrivalAirport("");
      }
    });
  }

  @override
  Widget build(BuildContext context) {

    return Container(

      height: 650.h,

      padding: EdgeInsets.all(20.w),

      decoration: BoxDecoration(

        color: AppColors.background,

        borderRadius: BorderRadius.vertical(
          top: Radius.circular(30.r),
        ),
      ),

      child: Column(

        children: [

          Container(
            width: 80.w,
            height: 5.h,

            decoration: BoxDecoration(
              color: Colors.grey,

              borderRadius:
              BorderRadius.circular(20.r),
            ),
          ),

          SizedBox(height: 20.h),

          Text(
            widget.isFrom
                ? "Select Departure"
                : "Select Arrival",

            style: TextStyle(
              fontSize: 24.sp,
              fontWeight: FontWeight.bold,
            ),
          ),

          SizedBox(height: 20.h),

          /// SEARCH FIELD
          TextField(

            controller: controller,

            onChanged: (value) {

              if (debounce?.isActive ?? false) {
                debounce?.cancel();
              }

              debounce = Timer(
                const Duration(milliseconds: 500),

                    () {

                  if (widget.isFrom) {

                    Provider.of<FlightProvider>(
                      context,
                      listen: false,
                    ).searchDepartureAirport(
                      value,
                    );

                  } else {

                    Provider.of<FlightProvider>(
                      context,
                      listen: false,
                    ).searchArrivalAirport(
                      value,
                    );
                  }
                },
              );
            },

            decoration: InputDecoration(

              hintText: "Search airport",

              filled: true,

              fillColor: AppColors.cardColor,

              border: OutlineInputBorder(
                borderRadius:
                BorderRadius.circular(20.r),

                borderSide: BorderSide.none,
              ),

              prefixIcon:
              const Icon(Icons.search),
            ),
          ),

          SizedBox(height: 20.h),

          Expanded(

            child: Consumer<FlightProvider>(

              builder:
                  (context, provider, child) {

                final airports = widget.isFrom
                    ? provider.departureAirports
                    : provider.arrivalAirports;

                if (provider.isAirportLoading) {

                  return const Center(
                    child:
                    CircularProgressIndicator(),
                  );
                }

                return ListView.builder(

                  itemCount: airports.length,

                  itemBuilder: (context, index) {

                    final airport =
                    airports[index];

                    return GestureDetector(

                      onTap: () {

                        if (widget.isFrom) {

                          provider.updateFromAirport(
                            airport.airportCode,
                          );

                        } else {

                          provider.updateToAirport(
                            airport.airportCode,
                          );
                        }

                        Navigator.pop(context);
                      },

                      child: Container(

                        margin: EdgeInsets.only(
                            bottom: 14.h),

                        padding: EdgeInsets.all(18.w),

                        decoration: BoxDecoration(

                          color: AppColors.cardColor,

                          borderRadius:
                          BorderRadius.circular(
                              22.r),
                        ),

                        child: Row(

                          children: [

                            Container(

                              width: 55.w,
                              height: 55.w,

                              decoration:
                              BoxDecoration(

                                color: AppColors
                                    .primary
                                    .withOpacity(
                                    0.15),

                                borderRadius:
                                BorderRadius
                                    .circular(
                                    18.r),
                              ),

                              child: const Icon(
                                Icons.flight,
                                color:
                                AppColors.primary,
                              ),
                            ),

                            SizedBox(width: 16.w),

                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                CrossAxisAlignment
                                    .start,

                                children: [

                                  Text(
                                    airport.city,

                                    style: TextStyle(
                                      fontWeight:
                                      FontWeight
                                          .bold,

                                      fontSize:
                                      18.sp,
                                    ),
                                  ),

                                  SizedBox(
                                      height: 4.h),

                                  Text(
                                    airport
                                        .airportCode,

                                    style:
                                    const TextStyle(
                                      color: AppColors
                                          .textGrey,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            Text(
                              "${airport.flightCount} Flights",

                              style: const TextStyle(
                                color:
                                AppColors.textGrey,
                              ),
                            )
                          ],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          )
        ],
      ),
    );
  }
}