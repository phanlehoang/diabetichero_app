import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../authentication/login_screen/1_login_screen.dart';
import '../../logic/status_cubit/navigator_bar_cubit.dart';
import '../screens/1_patient_screens/medical_screen.dart';
import '../screens/1_patient_screens/procedures_screens/patient_procedures_screen.dart';
import '../screens/1_patient_screens/patient_profile_screen.dart';
import '../screens/2_doctor_screens/doctor_profile_screen.dart';
import '../screens/2_doctor_screens/doctor_screen.dart';
import '../screens/3_setting_screens/setting_screen.dart';
import '../screens/export_screen.dart'; // Chứa HomeScreen

class AppRouter {
  // 1. ĐỊNH NGHĨA CÁC HẰNG SỐ ROUTE Ở ĐÂY (Chống gõ sai chính tả)
  static const String home = '/';
  static const String login = '/login';
  static const String settings = '/settings';

  static const String patient = '/patient';
  static const String patientProcedures = '/patient/procedures';
  static const String patientProfile = '/patient/profile';

  static const String doctor = '/doctor';
  static const String doctorProfile = '/doctor/profile';

  // Khởi tạo Cubit dùng chung cho nhánh Doctor
  final DoctorNavigatorBarCubit doctorNavigatorBarCubit =
      DoctorNavigatorBarCubit();

  MaterialPageRoute? onGeneratedRoute(RouteSettings routeSettings) {
    switch (routeSettings.name) {
      // Home & Login
      case home:
        return MaterialPageRoute(builder: (_) => const HomeScreen());
      case login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case settings:
        return MaterialPageRoute(builder: (_) => const SettingScreen());

      // Patient Routes
      case patient:
        return MaterialPageRoute(builder: (_) => const PatientMedicalScreen());
      case patientProcedures:
        return MaterialPageRoute(
            builder: (_) => const PatientProceduresScreen());
      case patientProfile:
        return MaterialPageRoute(builder: (_) => const PatientProfileScreen());

      // Doctor Routes (Được bọc Cubit)
      case doctor:
        return MaterialPageRoute(
          builder: (_) => BlocProvider.value(
            value: doctorNavigatorBarCubit,
            child: const DoctorScreen(),
          ),
        );
      case doctorProfile:
        return MaterialPageRoute(
          builder: (_) => BlocProvider.value(
            value: doctorNavigatorBarCubit,
            child: const DoctorProfileScreen(),
          ),
        );

      // Default (Trường hợp gõ sai route hoặc route chưa tồn tại)
      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text('Route không tồn tại!')),
          ),
        );
    }
  }

  // Hàm này rất quan trọng để đóng Cubit khi app bị tắt, tránh tràn bộ nhớ (Memory Leak)
  void dispose() {
    doctorNavigatorBarCubit.close();
  }
}
