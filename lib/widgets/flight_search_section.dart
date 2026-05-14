import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../core/theme/app_colors.dart';
import '../providers/flight_provider.dart';

class FlightSearchSection extends StatelessWidget {

  const FlightSearchSection({super.key});

  @override
  Widget build(BuildContext context) {

    final provider =
    Provider.of<FlightProvider>(context);

    return Container(

      width: double.infinity,

      padding: EdgeInsets.all(24.w),

      decoration: BoxDecoration(

        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF5B8CFF),
            Color(0xFF7B61FF),
          ],
        ),

        borderRadius:
        BorderRadius.circular(34.r),
      ),

      child: Column(

        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          /// TOP
          Row(

            mainAxisAlignment:
            MainAxisAlignment.spaceBetween,

            children: [

              Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                  Text(

                    "Find Your",

                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 18.sp,
                    ),
                  ),

                  SizedBox(height: 4.h),

                  Text(

                    "Next Flight",

                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 32.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              Container(

                width: 52.w,
                height: 52.w,

                decoration: BoxDecoration(

                  color: Colors.white
                      .withOpacity(0.18),

                  shape: BoxShape.circle,
                ),

                child: Icon(
                  Icons.notifications_none,
                  color: Colors.white,
                  size: 28.sp,
                ),
              )
            ],
          ),

          SizedBox(height: 34.h),

          /// FROM & TO
          Container(

            padding: EdgeInsets.all(18.w),

            decoration: BoxDecoration(

              color: Colors.white
                  .withOpacity(0.12),

              borderRadius:
              BorderRadius.circular(28.r),
            ),

            child: Column(

              children: [

                /// FROM
                Row(

                  children: [

                    Container(

                      width: 48.w,
                      height: 48.w,

                      decoration: BoxDecoration(

                        color: Colors.white
                            .withOpacity(0.15),

                        borderRadius:
                        BorderRadius.circular(
                            16.r),
                      ),

                      child: Icon(
                        Icons.flight_takeoff,
                        color: Colors.white,
                        size: 24.sp,
                      ),
                    ),

                    SizedBox(width: 14.w),

                    Expanded(

                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,

                        children: [

                          Text(

                            "From",

                            style: TextStyle(
                              color:
                              Colors.white60,
                              fontSize: 13.sp,
                            ),
                          ),

                          SizedBox(height: 4.h),

                          Text(

                            provider.fromAirport,

                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 22.sp,
                              fontWeight:
                              FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),

                Padding(

                  padding:
                  EdgeInsets.symmetric(
                    vertical: 18.h,
                  ),

                  child: Row(

                    children: [

                      Expanded(
                        child: Divider(
                          color: Colors.white24,
                        ),
                      ),

                      Container(

                        margin:
                        EdgeInsets.symmetric(
                          horizontal: 12.w,
                        ),

                        padding:
                        EdgeInsets.all(10.w),

                        decoration:
                        const BoxDecoration(

                          color: Colors.white,

                          shape: BoxShape.circle,
                        ),

                        child: Icon(
                          Icons.sync_alt,
                          color: Color(0xFF6C63FF),
                          size: 22.sp,
                        ),
                      ),

                      Expanded(
                        child: Divider(
                          color: Colors.white24,
                        ),
                      ),
                    ],
                  ),
                ),

                /// TO
                Row(

                  children: [

                    Container(

                      width: 48.w,
                      height: 48.w,

                      decoration: BoxDecoration(

                        color: Colors.white
                            .withOpacity(0.15),

                        borderRadius:
                        BorderRadius.circular(
                            16.r),
                      ),

                      child: Icon(
                        Icons.flight_land,
                        color: Colors.white,
                        size: 24.sp,
                      ),
                    ),

                    SizedBox(width: 14.w),

                    Expanded(

                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,

                        children: [

                          Text(

                            "To",

                            style: TextStyle(
                              color:
                              Colors.white60,
                              fontSize: 13.sp,
                            ),
                          ),

                          SizedBox(height: 4.h),

                          Text(

                            provider.toAirport,

                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 22.sp,
                              fontWeight:
                              FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ],
            ),
          ),

          SizedBox(height: 26.h),

          /// SEARCH BUTTON
          SizedBox(

            width: double.infinity,
            height: 60.h,

            child: ElevatedButton(

              style:
              ElevatedButton.styleFrom(

                backgroundColor: Colors.white,

                elevation: 0,

                shape:
                RoundedRectangleBorder(

                  borderRadius:
                  BorderRadius.circular(
                      22.r),
                ),
              ),

              onPressed: () {

                provider.searchFlights();
              },

              child: Text(

                "Search Flights",

                style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          )
        ],
      ),
    );
  }
}