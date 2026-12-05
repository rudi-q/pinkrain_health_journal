// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:pinkrain/features/journal/presentation/journal_screen_wrapper.dart';

import '../../features/breathing/presentation/breathing_screen.dart';
import '../../features/guided-meditation/guided_audio.dart';
import '../../features/mindfulness/presentation/mindfulness_screen.dart';
import '../../features/pillbox/presentation/medicine_detail_screen.dart';
import '../../features/pillbox/presentation/pillbox_screen.dart';
import '../../features/profile/presentation/profile.dart';
import '../../features/splash/splash_screen.dart';
import '../../features/treatment/domain/treatment_manager.dart';
import '../../features/treatment/presentation/duration.dart';
import '../../features/treatment/presentation/edit_treatment.dart';
import '../../features/treatment/presentation/new_treatment.dart';
import '../../features/treatment/presentation/one_time_take.dart';
import '../../features/treatment/presentation/schedule.dart';
import '../../features/wellness/presentation/wellness_screen.dart';
import '../models/medicine_model.dart';

final List<GoRoute> routes = [
  GoRoute(path: '/', builder: (context, state) => SplashScreen()),
  GoRoute(path: '/journal', builder: (context, state) => JournalScreenWrapper()),
  GoRoute(path: '/pillbox', builder: (context, state) => PillboxScreen()),
  GoRoute(path: '/breath', builder: (context, state) => BreathBreakScreen()),
  GoRoute(path: '/meditation', builder: (context, state) => GuidedMeditationScreen()),
  GoRoute(path: '/mindfulness', builder: (context, state) => MindfulnessScreen()),
  GoRoute(
      path: '/wellness', builder: (context, state) => WellnessTrackerScreen()),
  GoRoute(path: '/profile', builder: (context, state) => ProfileScreen()),
  GoRoute(
      path: '/new_treatment',
      builder: (context, state) => NewTreatmentScreen()),
  GoRoute(
      path: '/one_time_take',
      builder: (context, state) => OneTimeTakeScreen()),
  GoRoute(
      path: '/schedule',
      builder: (context, state) {
        Treatment treatment;
        if (state.extra is Treatment) {
          treatment = state.extra as Treatment;
        } else if (state.extra is Map<String, dynamic>) {
          // Convert Map to Treatment object
          treatment = Treatment.fromJson(state.extra as Map<String, dynamic>);
        } else {
          // Fallback - create a default treatment
          throw Exception('Invalid treatment data passed to schedule screen');
        }
        return ScheduleScreen(treatment: treatment);
      }),
  GoRoute(
    path: '/duration',
    builder: (context, state) {
      Treatment treatment;
      if (state.extra is Treatment) {
        treatment = state.extra as Treatment;
      } else if (state.extra is Map<String, dynamic>) {
        // Convert Map to Treatment object
        treatment = Treatment.fromJson(state.extra as Map<String, dynamic>);
      } else {
        // Fallback - create a default treatment
        throw Exception('Invalid treatment data passed to duration screen');
      }
      return DurationScreen(treatment: treatment);
    },
  ),
  GoRoute(
    path: '/medicine_detail/:id',
    builder: (context, state) {
      try {
        final inventory = state.extra as MedicineInventory;
        return MedicineDetailScreen(
          inventory: inventory,
        );
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
        return Container();
      }
    },
  ),
  GoRoute(
      path: '/edit_treatment',
      builder: (context, state) {
        Treatment treatment;
        if (state.extra is Treatment) {
          treatment = state.extra as Treatment;
        } else if (state.extra is Map<String, dynamic>) {
          // Convert Map to Treatment object
          treatment = Treatment.fromJson(state.extra as Map<String, dynamic>);
        } else {
          // Fallback - create a default treatment
          throw Exception('Invalid treatment data passed to edit treatment screen');
        }
        return EditTreatmentScreen(treatment: treatment);
      }),
];

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

final GoRouter router = GoRouter(
  routerNeglect: true,
  navigatorKey: navigatorKey,
  routes: routes,
);
