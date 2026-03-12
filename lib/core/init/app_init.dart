import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_template/app/config/localization/locale_constants.dart';
import 'package:flutter_template/app/config/theme/theme_cubit.dart';
import 'package:flutter_template/core/di/di_container.dart';
import 'package:flutter_template/core/notification/local_notification_service.dart';
import 'package:flutter_template/data/repository/auth_repository.dart';
import 'package:flutter_template/feature/auth/bloc/auth_cubit.dart';
import 'package:flutter_template/feature/layout/cubit/app_layout_cubit.dart';
import 'package:flutter_template/main.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract class AppInit {
  Future<void> initialize();
  Future<void> run();
  Widget getApp();
}

class AppInitImpl extends AppInit {
  AppInitImpl();

  @override
  Widget getApp() {
    return EasyLocalization(
      supportedLocales: const [LocaleConstants.trLocale, LocaleConstants.enLocale],
      path: LocaleConstants.localePath,
      fallbackLocale: LocaleConstants.enLocale,

      child: MultiBlocProvider(
        providers: [
          BlocProvider<ThemeCubit>(create: (context) => ThemeCubit()..loadTheme()),
          BlocProvider<AppLayoutCubit>(create: (context) => AppLayoutCubit()),
          BlocProvider<AuthCubit>(create: (context) => AuthCubit(authRepository: getIt<AuthRepository>())),
        ],
        child: const MyApp(),
      ),
    );
  }

  @override
  Future<void> initialize() async {
    WidgetsFlutterBinding.ensureInitialized();
    await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);
    await EasyLocalization.ensureInitialized();

    // Initialize Hive
    await Hive.initFlutter();

    // Initialize Supabase
    await Supabase.initialize(url: 'URL', anonKey: 'ANON_KEY');

    // Setup dependency injection
    await setupDI();

    // Load theme
    await ThemeCubit().loadTheme();

    // Initialize notification service without requesting permission
    // Permission will be requested when user wants to enable notifications
    await getIt<LocalNotificationService>().initialize();
  }

  @override
  Future<void> run() async {
    await initialize();
    runApp(getApp());
  }
}
