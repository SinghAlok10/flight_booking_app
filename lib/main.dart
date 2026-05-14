import 'package:flight_booking_app/screens/details/flight_details_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import 'core/theme/app_theme.dart';
import 'providers/flight_provider.dart';
import 'screens/home/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => FlightProvider())],

      child: ScreenUtilInit(
        designSize: const Size(375, 812),

        minTextAdapt: true,

        splitScreenMode: true,

        builder: (_, child) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,

            theme: AppTheme.darkTheme,

            home: const HomeScreen(),

            onGenerateRoute: (settings) {
              if (settings.name == "/details") {
                final id = settings.arguments as int;

                return MaterialPageRoute(
                  builder: (_) => FlightDetailsScreen(id: id),
                );
              }

              return null;
            },
          );
        },
      ),
    );
  }
}
