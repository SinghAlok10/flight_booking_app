import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EmptyState extends StatelessWidget {

  final VoidCallback onRetry;

  const EmptyState({
    super.key,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {

    return Center(

      child: Column(

        mainAxisAlignment:
        MainAxisAlignment.center,

        children: [

          Icon(
            Icons.flight_takeoff,
            size: 90.sp,
            color: Colors.white24,
          ),

          SizedBox(height: 20.h),

          Text(
            "No Flights Found",
            style: TextStyle(
              fontSize: 22.sp,
              fontWeight: FontWeight.bold,
            ),
          ),

          SizedBox(height: 10.h),

          Text(
            "Try changing filters or search",
            style: TextStyle(
              fontSize: 15.sp,
              color: Colors.white54,
            ),
          ),

          SizedBox(height: 24.h),

          ElevatedButton(
            onPressed: onRetry,
            child: const Text("Retry"),
          )
        ],
      ),
    );
  }
}