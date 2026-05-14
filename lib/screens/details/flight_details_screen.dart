import 'package:barcode_widget/barcode_widget.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shimmer/shimmer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../core/network/api_service.dart';
import '../../core/theme/app_colors.dart';

class FlightDetailsScreen extends StatefulWidget {
  final int id;

  const FlightDetailsScreen({
    super.key,
    required this.id,
  });

  @override
  State<FlightDetailsScreen> createState() => _FlightDetailsScreenState();
}

class _FlightDetailsScreenState extends State<FlightDetailsScreen> {
  bool isLoading = true;
  Map<String, dynamic>? flightData;

  @override
  void initState() {
    super.initState();
    getFlightDetails();
  }

  Future<void> getFlightDetails() async {
    try {
      final response = await ApiService().post(
        "/flight",
        {"id": widget.id},
      );
      flightData = response.data['data'];
    } catch (e) {
      debugPrint(e.toString());
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Scaffold(
        body: Center(
          child: Shimmer.fromColors(
            baseColor: Colors.white.withValues(alpha: 0.05),
            highlightColor: Colors.white.withValues(alpha: 0.1),
            child: SingleChildScrollView(
              padding: EdgeInsets.all(24.w),
              child: Column(
                children: [
                  Container(
                    height: 400.h,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(30.r),
                    ),
                  ),
                  SizedBox(height: 30.h),
                  Container(
                    height: 100.h,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    if (flightData == null) {
      return const Scaffold(
        body: Center(
          child: Text("Failed to load flight details"),
        ),
      );
    }

    final details = flightData!['flight_details'];
    final passengers = flightData!['passengers'];
    final booking = flightData!['booking_info'];

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// TOP BAR
              Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Container(
                      width: 45.w,
                      height: 45.w,
                      decoration: BoxDecoration(
                        color: AppColors.cardColor,
                        borderRadius: BorderRadius.circular(14.r),
                      ),
                      child: const Icon(Icons.arrow_back_ios_new),
                    ),
                  ),
                  SizedBox(width: 16.w),
                  Text(
                    "Flight Details",
                    style: TextStyle(
                      fontSize: 24.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  )
                ],
              ),
              SizedBox(height: 30.h),

              /// PREMIUM TICKET CARD
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(24.w),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFF5B8CFF),
                      Color(0xFF7B61FF),
                      Color(0xFF9B6DFF),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(40.r),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF7B61FF).withValues(alpha: 0.35),
                      blurRadius: 40,
                      spreadRadius: 2,
                      offset: const Offset(0, 20),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    /// TOP AIRLINE
                    Row(
                      children: [
                        Container(
                          width: 64.w,
                          height: 64.w,
                          padding: EdgeInsets.all(10.w),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(22.r),
                          ),
                          child: CachedNetworkImage(
                            imageUrl: details?['airline_logo'] ?? '',
                            fit: BoxFit.contain,
                            errorWidget: (_, __, ___) {
                              return const Icon(
                                Icons.flight,
                                color: Colors.white,
                              );
                            },
                          ),
                        ),
                        SizedBox(width: 16.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                details?['airline_name'] ?? 'Unknown',
                                style: TextStyle(
                                  fontSize: 20.sp,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                              SizedBox(height: 6.h),
                              Text(
                                details?['flight_number'] ?? '',
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  color: Colors.white70,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 14.w,
                            vertical: 10.h,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(18.r),
                          ),
                          child: Text(
                            details?['class'] ?? 'N/A',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: 13.sp,
                            ),
                          ),
                        )
                      ],
                    ),
                    SizedBox(height: 40.h),

                    /// AIRPORT SECTION
                    Row(
                      children: [
                        /// LEFT
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              details?['departure']?['airport_code'] ?? '-',
                              style: TextStyle(
                                fontSize: 34.sp,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(height: 8.h),
                            Text(
                              details?['departure']?['city'] ?? '-',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 15.sp,
                              ),
                            ),
                            SizedBox(height: 6.h),
                            Text(
                              details?['departure']?['time'] ?? '-',
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 16.sp,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                        Expanded(
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 14.w),
                            child: Column(
                              children: [
                                Text(
                                  details['duration'],
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 13.sp,
                                  ),
                                ),
                                SizedBox(height: 14.h),
                                Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    Container(
                                      height: 2.h,
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: [
                                            Colors.white.withValues(alpha: 0.2),
                                            Colors.white,
                                            Colors.white.withValues(alpha: 0.2),
                                          ],
                                        ),
                                      ),
                                    ),
                                    Container(
                                      padding: EdgeInsets.all(10.w),
                                      decoration: const BoxDecoration(
                                        shape: BoxShape.circle,
                                        color: Colors.white,
                                      ),
                                      child: Icon(
                                        Icons.flight_takeoff,
                                        color: const Color(0xFF7B61FF),
                                        size: 20.sp,
                                      ),
                                    )
                                  ],
                                ),
                                SizedBox(height: 14.h),
                                Text(
                                  "${details?['stops'] ?? 0} Stops",
                                  style: TextStyle(
                                    color: Colors.white70,
                                    fontSize: 13.sp,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),

                        /// RIGHT
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              details?['arrival']?['airport_code'] ?? '-',
                              style: TextStyle(
                                fontSize: 34.sp,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(height: 8.h),
                            Text(
                              details?['arrival']?['city'] ?? '-',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 15.sp,
                              ),
                            ),
                            SizedBox(height: 6.h),
                            Text(
                              details?['arrival']?['time'] ?? '-',
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 16.sp,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: 36.h),
                    Divider(
                      color: Colors.white.withValues(alpha: 0.2),
                    ),
                    SizedBox(height: 28.h),

                    /// BOTTOM INFO
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        detailsItem(
                          "Terminal",
                          details?['terminal'],
                        ),
                        detailsItem(
                          "Gate",
                          details?['gate'],
                        ),
                        detailsItem(
                          "Class",
                          details?['class'],
                        ),
                      ],
                    ),

                    SizedBox(height: 28.h),

                    /// BARCODE WIDGET
                    Container(
                      padding: EdgeInsets.all(12.w),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      child: (booking?['barcode'] != null && booking!['barcode'].toString().startsWith('<svg'))
                          ? SvgPicture.string(
                              booking!['barcode'],
                              width: double.infinity,
                              height: 60.h,
                              fit: BoxFit.contain,
                            )
                          : BarcodeWidget(
                              barcode: Barcode.code128(),
                              data: booking?['booking_reference'] ?? "FLIGHT-${details?['flight_number'] ?? ''}",
                              width: double.infinity,
                              height: 60.h,
                              color: Colors.black,
                              drawText: false,
                            ),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      booking?['booking_reference'] ?? "FLIGHT-${details?['flight_number'] ?? ''}",
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 12.sp,
                        letterSpacing: 2,
                      ),
                    )
                  ],
                ),
              ),
              SizedBox(height: 30.h),

              /// PASSENGERS
              Text(
                "Passengers",
                style: TextStyle(
                  fontSize: 22.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 18.h),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: passengers.length,
                itemBuilder: (context, index) {
                  final passenger = passengers[index];
                  return Container(
                    margin: EdgeInsets.only(bottom: 18.h),
                    padding: EdgeInsets.all(18.w),
                    decoration: BoxDecoration(
                      color: AppColors.cardColor,
                      borderRadius: BorderRadius.circular(24.r),
                    ),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 24.r,
                          backgroundColor: AppColors.primary.withValues(alpha: 0.1),
                          backgroundImage: passenger['profile_picture'] != null
                              ? CachedNetworkImageProvider(passenger['profile_picture'])
                              : null,
                          child: passenger['profile_picture'] == null
                              ? Icon(
                                  Icons.person,
                                  color: AppColors.primary,
                                  size: 24.sp,
                                )
                              : null,
                        ),
                        SizedBox(width: 16.w),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                passenger['name'] ?? 'Passenger',
                                style: TextStyle(
                                  fontSize: 18.sp,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 4.h),
                              Text(
                                passenger['type'] ?? 'Economy',
                                style: TextStyle(
                                  color: AppColors.textGrey,
                                  fontSize: 14.sp,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              "Seat",
                              style: TextStyle(
                                color: AppColors.textGrey,
                                fontSize: 13.sp,
                              ),
                            ),
                            SizedBox(height: 4.h),
                            Text(
                              passenger['seat'] ?? passenger['seat_number'] ?? '-',
                              style: TextStyle(
                                fontSize: 18.sp,
                                fontWeight: FontWeight.bold,
                                color: AppColors.primary,
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  );
                },
              ),
              SizedBox(height: 20.h),

              /// BOOKING INFO
              Container(
                padding: EdgeInsets.all(24.w),
                decoration: BoxDecoration(
                  color: AppColors.cardColor,
                  borderRadius: BorderRadius.circular(24.r),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Booking PNR",
                          style: TextStyle(
                            color: AppColors.textGrey,
                            fontSize: 15.sp,
                          ),
                        ),
                        Text(
                          booking?['booking_reference'] ?? '-',
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 4.h),
                        Text(
                          booking?['booking_date'] ?? '',
                          style: TextStyle(
                            color: AppColors.textGrey,
                            fontSize: 13.sp,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Status",
                          style: TextStyle(
                            color: AppColors.textGrey,
                            fontSize: 15.sp,
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 12.w,
                            vertical: 6.h,
                          ),
                          decoration: BoxDecoration(
                            color: _getStatusColor(booking?['status']).withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          child: Text(
                            booking?['status'] ?? 'Confirmed',
                            style: TextStyle(
                              color: _getStatusColor(booking?['status']),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 30.h),
            ],
          ),
        ),
      ),
    );
  }

  Color _getStatusColor(String? status) {
    switch (status?.toLowerCase()) {
      case 'confirmed':
      case 'success':
        return AppColors.green;
      case 'pending':
        return Colors.orange;
      case 'cancelled':
        return Colors.redAccent;
      default:
        return AppColors.green;
    }
  }

  Widget detailsItem(String title, String? value) {
    return Column(
      children: [
        Text(
          title,
          style: TextStyle(
            color: Colors.white70,
            fontSize: 14.sp,
          ),
        ),
        SizedBox(height: 8.h),
        Text(
          value ?? "-",
          style: TextStyle(
            fontSize: 18.sp,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ],
    );
  }
}