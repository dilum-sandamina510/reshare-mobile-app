import 'package:flutter/material.dart';
import 'repositories/user_repository.dart';
import 'controllers/auth_controller.dart';
import 'services/localization_service.dart';
import 'views/auth/otp_verification_view.dart';

void main() {
  runApp(const ReShareApp());
}

class ReShareApp extends StatefulWidget {
  const ReShareApp({super.key});

  @override
  State<ReShareApp> createState() => _ReShareAppState();
}

class _ReShareAppState extends State<ReShareApp> {
  late final UserRepository _userRepository;
  late final AuthController _authController;

  @override
  void initState() {
    super.initState();
    _userRepository = UserRepository();
    _authController = AuthController(userRepository: _userRepository);
  }

  @override
  Widget build(BuildContext context) {
    final loc = LocalizationService.instance;

    return ListenableBuilder(
      listenable: loc,
      builder: (context, _) {
        return MaterialApp(
          title: 'ReShare - Recycling & Item Sharing Platform',
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            useMaterial3: true,
            colorScheme: ColorScheme.fromSeed(
              seedColor: const Color(0xFF65B32E),
              primary: const Color(0xFF65B32E),
              secondary: Colors.amber[800],
            ),
            scaffoldBackgroundColor: Colors.grey[50],
            appBarTheme: const AppBarTheme(
              elevation: 0,
              centerTitle: false,
            ),
          ),
          home: OTPVerificationView(
            authController: _authController,
          ),
        );
      },
    );
  }
}
