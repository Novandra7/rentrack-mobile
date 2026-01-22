import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:rentrack/providers/api/avg_duration_provider.dart';
import 'package:rentrack/providers/api/detail_rental_provider.dart';
import 'package:rentrack/providers/api/notification_provider.dart';
import 'package:rentrack/providers/api/vehicle_active_provider.dart';
import 'package:rentrack/providers/api/vehicle_rent_provider.dart';
import 'package:rentrack/providers/user_provider.dart';
import 'package:rentrack/services/auth_service.dart';
import 'package:rentrack/widgets/input_field_widget.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool _isLoading = false;
  // Providers
  late UserProvider userProvider;
  late VehicleActiveProvider vehicleActiveProvider;
  late VehicleRentProvider vehicleRentProvider;
  late AvgDurationProvider avgDuration;
  late DetailRentalProvider vehicleRent;
  late NotificationProvider notifications;

  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  void didChangeDependencies() {
    userProvider = context.read<UserProvider>();
    vehicleActiveProvider = context.read<VehicleActiveProvider>();
    vehicleRentProvider = context.read<VehicleRentProvider>();
    avgDuration = context.read<AvgDurationProvider>();
    vehicleRent = context.read<DetailRentalProvider>();
    notifications = context.read<NotificationProvider>();
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.primary,
              ),
              child: Opacity(
                opacity: 0.5,
                child: Image.asset(
                  'assets/img/login_bg.jpg',
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: MediaQuery.of(context).size.height * 0.45,
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 45, vertical: 25),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(topLeft: Radius.circular(40)),
              ),
              child: Column(
                spacing: 30,
                children: [
                  Column(
                    spacing: 15,
                    children: [
                      Text(
                        "Login",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 24,
                        ),
                      ),
                      InputFieldWidget(
                        label: 'username',
                        controller: usernameController,
                      ),
                      InputFieldWidget(
                        label: 'Password',
                        controller: passwordController,
                        obscureText: true,
                      ),
                    ],
                  ),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).colorScheme.primary,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: () {
                        _isLoading
                            ? null
                            : setState(() {
                                _isLoading = true;
                              });
                        AuthService.login(
                              usernameController.text,
                              passwordController.text,
                              context,
                            )
                            .then((user) {
                              userProvider.setUser(user);
                              vehicleActiveProvider.initialize(user.token);
                              vehicleRentProvider.initialize(user.token);
                              vehicleRent.initialize(user.token);
                              avgDuration.initialize(user.token);
                              notifications.initialize(user.token);
                              context.goNamed('index');
                            })
                            .catchError((error) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text(error.toString())),
                              );
                            })
                            .whenComplete(() {
                              setState(() {
                                _isLoading = false;
                              });
                            });
                      },
                      child: _isLoading
                          ? const SizedBox(
                              height: 22,
                              width: 22,
                              child: CircularProgressIndicator(
                                strokeWidth: 3,
                                valueColor: AlwaysStoppedAnimation<Color>(
                                  Colors.white,
                                ),
                              ),
                            )
                          : Text(
                              'Login',
                              style: TextStyle(color: Colors.white),
                            ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
