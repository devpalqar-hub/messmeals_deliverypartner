import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:messmeals_deliverypaartner/DashBoard/DashboardScreen.dart';
import 'package:messmeals_deliverypaartner/HomeScreen/HomeScreen.dart';
import 'package:messmeals_deliverypaartner/LoginScreen/LoginScreen.dart';
import 'package:messmeals_deliverypaartner/LoginScreen/Service/LoginController.dart';

String? accessToken;
String baseUrl =  "https://staging-api.messmeals.com";

Future<void> main() async {

  WidgetsFlutterBinding.ensureInitialized();

  final authController = Get.put(AuthenticationController());


  await authController.checkLoginStatus();

  runApp(const MessmealPartner());
}

class MessmealPartner extends StatelessWidget {
  const MessmealPartner({super.key});

  @override
  Widget build(BuildContext context) {

    final authController = Get.find<AuthenticationController>();

    return ScreenUtilInit(
      designSize: const Size(390, 850),
      builder: (context, child) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          title: "Mess Meals",
          home: Obx(() {
         
            return authController.isLoggedIn.value
                ? const  DashboardScreen() 
                : const LoginScreen();
          }),
        );
      },
    );
  }
}
