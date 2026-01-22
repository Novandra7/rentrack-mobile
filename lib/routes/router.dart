// lib/routes/router.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:rentrack/models/detail_rental_model.dart';
import 'package:rentrack/screens/account/edit_profile_screen.dart';
import 'package:rentrack/screens/home/show_detail_screen.dart';
import 'package:rentrack/screens/home/view_all_screen.dart';
import 'package:rentrack/screens/image_viewer_screen.dart';
import 'package:rentrack/screens/index_screen.dart';
import 'package:rentrack/screens/notification_screen.dart';
import 'package:rentrack/screens/pdf_viewer_screen.dart';
import '../screens/login_screen.dart';

final GoRouter router = GoRouter(
  initialLocation: '/login',
  routes: [
    GoRoute(
      path: '/login',
      name: 'login',
      builder: (context, state) => const LoginScreen(),
    ),

    GoRoute(
      path: '/',
      name: 'index',
      builder: (context, state) => const IndexScreen(),
    ),
    GoRoute(
      path: '/view',
      name: 'view',
      builder: (context, state) =>
          ViewAllScreen(data: state.extra as List<dynamic>),
    ),
    GoRoute(
      path: '/detail',
      name: 'detail',
      builder: (context, state) =>
          ShowDetailScreen(data: state.extra as DetailRentalModel),
    ),
    GoRoute(
      path: '/notification',
      name: 'notification',
      builder: (context, state) => const NotificationScreen(),
    ),
    GoRoute(
      path: '/view-image',
      name: 'view-image',
      builder: (context, state) {
        final data = state.extra as Map<String, dynamic>;
        return ImageViewerScreen(
          imageProvider: data['imageProvider'] as ImageProvider,
          imageName: data['imageName'],
        );
      },
    ),
    GoRoute(
      path: '/view-pdf',
      name: 'view-pdf',
      builder: (context, state) {
        final data = state.extra as Map<String, dynamic>;
        return PdfViewerScreen(url: data['url']);
      },
    ),
    GoRoute(
      path: '/edit-profile',
      name: 'edit-profile',
      builder: (context, state) => EditProfileScreen(),
    ),
  ],
);
