import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerFlightCard extends StatelessWidget {
  const ShimmerFlightCard({super.key});

  @override
  Widget build(BuildContext context) {

    return Shimmer.fromColors(

      baseColor: Colors.grey.shade800,

      highlightColor: Colors.grey.shade700,

      child: Container(

        margin: EdgeInsets.only(bottom: 20.h),

        padding: EdgeInsets.all(20.w),

        decoration: BoxDecoration(

          color: Colors.black,

          borderRadius: BorderRadius.circular(28.r),
        ),

        child: Column(

          children: [

            Row(

              children: [

                Container(
                  width: 50.w,
                  height: 50.w,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                ),

                SizedBox(width: 16.w),

                Expanded(
                  child: Column(

                    crossAxisAlignment:
                    CrossAxisAlignment.start,

                    children: [

                      Container(
                        width: 120.w,
                        height: 14.h,
                        color: Colors.white,
                      ),

                      SizedBox(height: 10.h),

                      Container(
                        width: 80.w,
                        height: 12.h,
                        color: Colors.white,
                      ),
                    ],
                  ),
                ),
              ],
            ),

            SizedBox(height: 30.h),

            Row(

              mainAxisAlignment:
              MainAxisAlignment.spaceBetween,

              children: [

                Container(
                  width: 60.w,
                  height: 20.h,
                  color: Colors.white,
                ),

                Container(
                  width: 80.w,
                  height: 2.h,
                  color: Colors.white,
                ),

                Container(
                  width: 60.w,
                  height: 20.h,
                  color: Colors.white,
                ),
              ],
            ),

            SizedBox(height: 30.h),

            Container(
              width: double.infinity,
              height: 50.h,
              color: Colors.white,
            )
          ],
        ),
      ),
    );
  }
}