import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_colors.dart';
import '../../providers/flight_provider.dart';
import '../../widgets/airport_bottomsheet.dart';
import 'flight_list_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<FlightProvider>(context);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 10.h),

              /// TOP BAR
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Good Morning",
                        style: TextStyle(
                          color: AppColors.textGrey,
                          fontSize: 14.sp,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        "Book Flights ✈",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 30.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  PopupMenuButton<String>(
                    onSelected: (value) {
                      // Handle selection
                    },
                    itemBuilder: (context) => [
                      const PopupMenuItem(
                        value: 'profile',
                        child: Row(
                          children: [
                            Icon(Icons.person_outline, color: Colors.white70),
                            SizedBox(width: 8),
                            Text('My Profile'),
                          ],
                        ),
                      ),
                      const PopupMenuItem(
                        value: 'bookings',
                        child: Row(
                          children: [
                            Icon(Icons.airplane_ticket_outlined, color: Colors.white70),
                            SizedBox(width: 8),
                            Text('My Bookings'),
                          ],
                        ),
                      ),
                      const PopupMenuItem(
                        value: 'logout',
                        child: Row(
                          children: [
                            Icon(Icons.logout, color: Colors.redAccent),
                            SizedBox(width: 8),
                            Text('Logout', style: TextStyle(color: Colors.redAccent)),
                          ],
                        ),
                      ),
                    ],
                    child: CircleAvatar(
                      radius: 24.r,
                      backgroundColor: AppColors.cardColor,
                      child: const Icon(Icons.person),
                    ),
                  )
                ],
              ),
              SizedBox(height: 30.h),

              /// SEARCH CARD
              Container(
                padding: EdgeInsets.all(20.w),
                decoration: BoxDecoration(
                  color: AppColors.cardColor,
                  borderRadius: BorderRadius.circular(32.r),
                  border: Border.all(
                    color: AppColors.border,
                  ),
                ),
                child: Column(
                  children: [
                    /// FROM
                    GestureDetector(
                      onTap: () {
                        showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          backgroundColor: Colors.transparent,
                          builder: (_) => const AirportBottomSheet(
                            isFrom: true,
                          ),
                        );
                      },
                      child: airportTile(
                        title: "From",
                        code: provider.fromAirport,
                        city: "Departure",
                      ),
                    ),
                    SizedBox(height: 16.h),

                    /// FLIGHT ICON
                    Container(
                      width: 50.w,
                      height: 50.w,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.primary,
                      ),
                      child: const Icon(
                        Icons.flight_takeoff,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 16.h),

                    /// TO
                    GestureDetector(
                      onTap: () {
                        showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          backgroundColor: Colors.transparent,
                          builder: (_) => const AirportBottomSheet(
                            isFrom: false,
                          ),
                        );
                      },
                      child: airportTile(
                        title: "To",
                        code: provider.toAirport,
                        city: "Arrival",
                      ),
                    ),
                    SizedBox(height: 20.h),

                    /// DATE + PASSENGERS
                    Row(
                      children: [
                        // Expanded(
                        //   child: GestureDetector(
                        //     onTap: () async {
                        //       final now = DateTime.now();
                        //       DateTime? pickedDate = await showDatePicker(
                        //         context: context,
                        //         initialDate: now,
                        //         firstDate: now,
                        //         lastDate: DateTime(2030),
                        //         builder: (context, child) {
                        //           return Theme(
                        //             data: Theme.of(context).copyWith(
                        //               colorScheme: const ColorScheme.dark(
                        //                 primary: AppColors.primary,
                        //                 surface: Color(0xFF1B2336),
                        //               ),
                        //             ),
                        //             child: child!,
                        //           );
                        //         },
                        //       );
                        //       if (pickedDate != null) {
                        //         provider.updateTravelDate(pickedDate);
                        //       }
                        //     },
                        //     child: infoCard(
                        //       title: "Date",
                        //       value: "\${provider.travelDate.day} \${_monthName(provider.travelDate.month)}",
                        //       icon: Icons.calendar_month,
                        //     ),
                        //   ),
                        // ),

                        Expanded(

                          child: GestureDetector(

                            onTap: () async {

                              final now = DateTime.now();

                              DateTime? pickedDate =
                              await showDatePicker(

                                context: context,

                                initialDate: provider.travelDate,

                                firstDate: now,

                                lastDate: DateTime(2030),

                                builder: (context, child) {

                                  return Theme(

                                    data: Theme.of(context).copyWith(

                                      colorScheme:
                                      const ColorScheme.dark(

                                        primary:
                                        AppColors.primary,

                                        surface:
                                        Color(0xFF1B2336),
                                      ),
                                    ),

                                    child: child!,
                                  );
                                },
                              );

                              if (pickedDate != null) {

                                provider.updateTravelDate(
                                  pickedDate,
                                );
                              }
                            },

                            child: infoCard(

                              title: "Date",

                              value:
                              "${provider.travelDate.day} "
                                  "${_monthName(provider.travelDate.month)}",

                              icon:
                              Icons.calendar_month,
                            ),
                          ),
                        ),
                        SizedBox(width: 16.w),
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              showModalBottomSheet(
                                context: context,
                                backgroundColor: AppColors.cardColor,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.vertical(
                                    top: Radius.circular(30.r),
                                  ),
                                ),
                                builder: (_) {
                                  return StatefulBuilder(
                                    builder: (context, setBottomState) {
                                      return Container(
                                        padding: EdgeInsets.all(24.w),
                                        height: 260.h,
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [

                                            Center(
                                              child: Container(
                                                width: 60.w,
                                                height: 5.h,
                                                decoration: BoxDecoration(
                                                  color: Colors.grey,
                                                  borderRadius:
                                                  BorderRadius.circular(20.r),
                                                ),
                                              ),
                                            ),

                                            SizedBox(height: 30.h),

                                            Text(
                                              "Passengers",
                                              style: TextStyle(
                                                fontSize: 24.sp,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),

                                            SizedBox(height: 35.h),

                                            Row(
                                              mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,

                                              children: [

                                                Text(
                                                  "Adults",
                                                  style: TextStyle(
                                                    fontSize: 18.sp,
                                                  ),
                                                ),

                                                Row(
                                                  children: [

                                                    /// MINUS BUTTON
                                                    GestureDetector(
                                                      onTap: () {

                                                        if (provider.passengers > 1) {

                                                          provider.updatePassengers(
                                                            provider.passengers - 1,
                                                          );

                                                          setBottomState(() {});
                                                        }
                                                      },

                                                      child: Container(
                                                        width: 42.w,
                                                        height: 42.w,

                                                        decoration: BoxDecoration(
                                                          color: AppColors.primary,
                                                          borderRadius:
                                                          BorderRadius.circular(14.r),
                                                        ),

                                                        child: const Icon(
                                                          Icons.remove,
                                                          color: Colors.white,
                                                        ),
                                                      ),
                                                    ),

                                                    SizedBox(width: 20.w),

                                                    /// PASSENGER COUNT
                                                    Text(
                                                      "${provider.passengers}",
                                                      style: TextStyle(
                                                        fontSize: 22.sp,
                                                        fontWeight: FontWeight.bold,
                                                      ),
                                                    ),

                                                    SizedBox(width: 20.w),

                                                    /// ADD BUTTON
                                                    GestureDetector(
                                                      onTap: () {

                                                        provider.updatePassengers(
                                                          provider.passengers + 1,
                                                        );

                                                        setBottomState(() {});
                                                      },

                                                      child: Container(
                                                        width: 42.w,
                                                        height: 42.w,

                                                        decoration: BoxDecoration(
                                                          color: AppColors.primary,
                                                          borderRadius:
                                                          BorderRadius.circular(14.r),
                                                        ),

                                                        child: const Icon(
                                                          Icons.add,
                                                          color: Colors.white,
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                )
                                              ],
                                            ),

                                            const Spacer(),

                                            SizedBox(
                                              width: double.infinity,
                                              height: 56.h,

                                              child: ElevatedButton(

                                                style: ElevatedButton.styleFrom(
                                                  backgroundColor: AppColors.primary,

                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                    BorderRadius.circular(18.r),
                                                  ),
                                                ),

                                                onPressed: () {
                                                  Navigator.pop(context);
                                                },

                                                child: Text(
                                                  "Done",
                                                  style: TextStyle(
                                                    fontSize: 18.sp,
                                                    color: Colors.white,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ),
                                            )
                                          ],
                                        ),
                                      );
                                    },
                                  );
                                },
                              );
                            },

                            child: infoCard(
                              title: "Passengers",
                              value: "${provider.passengers}",
                              icon: Icons.people,
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 30.h),

                    /// SEARCH BUTTON
                    SizedBox(
                      width: double.infinity,
                      height: 58.h,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20.r),
                          ),
                        ),
                        onPressed: () async {
                          provider.resetFilters();
                          await provider.searchFlights();
                          if (!context.mounted) return;
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const FlightListScreen(),
                            ),
                          );
                        },
                        child: Text(
                          "Search Flights",
                          style: TextStyle(
                            fontSize: 18.sp,
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
              SizedBox(height: 30.h),

              /// POPULAR SECTION
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Popular Flights",
                    style: TextStyle(
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  GestureDetector(
                    onTap: () async {
                      provider.resetFilters();
                      await provider.searchFlights();
                      if (!context.mounted) return;
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const FlightListScreen(),
                        ),
                      );
                    },
                    child: const Text(
                      "View All",
                      style: TextStyle(
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20.h),

              /// PREMIUM CARD
              Container(
                padding: EdgeInsets.all(20.w),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [
                      Color(0xFF5B8CFF),
                      Color(0xFF7B61FF),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(30.r),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        airportCode("CGK"),
                        Expanded(
                          child: Padding(
                            padding: EdgeInsets.symmetric(horizontal: 10.w),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Divider(
                                    color: Colors.white.withValues(alpha: 0.5),
                                  ),
                                ),
                                Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 10.w),
                                  child: const Icon(
                                    Icons.flight,
                                    color: Colors.white,
                                  ),
                                ),
                                Expanded(
                                  child: Divider(
                                    color: Colors.white.withValues(alpha: 0.5),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        airportCode("NRT"),
                      ],
                    ),
                    SizedBox(height: 25.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Jakarta",
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 14.sp,
                          ),
                        ),
                        const Text(
                          "8h 30m",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          "Tokyo",
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 14.sp,
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget airportTile({
    required String title,
    required String code,
    required String city,
  }) {
    return Container(
      padding: EdgeInsets.all(18.w),
      decoration: BoxDecoration(
        color: const Color(0xFF1B2336),
        borderRadius: BorderRadius.circular(24.r),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: AppColors.textGrey,
                ),
              ),
              SizedBox(height: 6.h),
              Text(
                code,
                style: TextStyle(
                  fontSize: 28.sp,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                city,
                style: const TextStyle(
                  color: AppColors.textGrey,
                ),
              ),
            ],
          ),
          const Icon(
            Icons.flight,
            color: Colors.white54,
          )
        ],
      ),
    );
  }

  Widget infoCard({
    required String title,
    required String value,
    required IconData icon,
  }) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: const Color(0xFF1B2336),
        borderRadius: BorderRadius.circular(22.r),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            color: AppColors.primary,
          ),
          SizedBox(height: 12.h),
          Text(
            title,
            style: const TextStyle(
              color: AppColors.textGrey,
            ),
          ),
          SizedBox(height: 6.h),
          Text(
            value,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18.sp,
            ),
          )
        ],
      ),
    );
  }

  Widget airportCode(String code) {
    return Text(
      code,
      style: TextStyle(
        fontSize: 28.sp,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),
    );
  }

  String _monthName(int month) {
    switch (month) {
      case 1:
        return "Jan";
      case 2:
        return "Feb";
      case 3:
        return "Mar";
      case 4:
        return "Apr";
      case 5:
        return "May";
      case 6:
        return "Jun";
      case 7:
        return "Jul";
      case 8:
        return "Aug";
      case 9:
        return "Sep";
      case 10:
        return "Oct";
      case 11:
        return "Nov";
      case 12:
        return "Dec";
      default:
        return "";
    }
  }
}
