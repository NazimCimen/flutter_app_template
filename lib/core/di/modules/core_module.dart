import 'package:flutter_template/data/data_source/remote/user_service.dart';
import 'package:flutter_template/data/repository/auth_repository.dart';
import 'package:flutter_template/data/repository/url_repository.dart';
import 'package:flutter_template/data/repository/user_repository.dart';
import 'package:flutter_template/feature/auth/bloc/auth_cubit.dart';
import 'package:flutter_template/feature/layout/cubit/app_layout_cubit.dart';
import 'package:flutter_template/feature/layout/cubit/app_notification_cubit.dart';
import 'package:get_it/get_it.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:dio/dio.dart';
import 'package:flutter_template/core/connection/network_info.dart';
import 'package:flutter_template/core/notification/local_notification_service.dart';
import 'package:flutter_template/core/notification/notification_permission_service.dart';
import 'package:flutter_template/data/data_source/remote/auth_service.dart';
import 'package:flutter_template/data/data_source/remote/url_service.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Extension for registering core services and dependencies
extension CoreDIModule on GetIt {
  /// Registers all core services including Firebase, Network, Auth, and shared services
  Future<void> registerCoreServices() async {
    // SharedPreferences (must be async)
    final sharedPreferences = await SharedPreferences.getInstance();
    registerLazySingleton<SharedPreferences>(() => sharedPreferences);

    // Firebase Services
    registerLazySingleton<GoogleSignIn>(
      () => GoogleSignIn(
        scopes: ['email', 'profile'],
        serverClientId: '308813796579-bklhuhhe54umjdl4p46ce9b1p0c5oasf.apps.googleusercontent.com',
      ),
    );
    registerLazySingleton<SupabaseClient>(() => Supabase.instance.client);

    // Network Services
    registerLazySingleton<InternetConnectionChecker>(() => InternetConnectionChecker());
    registerLazySingleton<INetworkInfo>(() => NetworkInfo(get<InternetConnectionChecker>()));
    registerLazySingleton<Dio>(() => Dio());

    // Core Services
    registerLazySingleton<LocalNotificationService>(() => LocalNotificationServiceImpl());
    registerLazySingleton<NotificationPermissionService>(
      () => NotificationPermissionServiceImpl(notificationService: get<LocalNotificationService>()),
    );

    registerFactory<AppNotificationCubit>(
      () => AppNotificationCubit(sharedPreferences: get<SharedPreferences>()),
    );
    registerFactory<AppLayoutCubit>(() => AppLayoutCubit());
    registerLazySingleton<UrlService>(() => UrlServiceImpl());

    registerLazySingleton<UrlRepository>(
      () => UrlRepositoryImpl(networkInfo: get<INetworkInfo>(), urlService: get<UrlService>()),
    );
    registerLazySingleton<UserService>(() => UserServiceImpl(supabase: get<SupabaseClient>()));
    registerLazySingleton<UserRepository>(
      () => UserRepositoryImpl(networkInfo: get<INetworkInfo>(), userService: get<UserService>()),
    );

    // Auth Dependencies
    registerLazySingleton<AuthService>(
      () => AuthServiceImpl(googleSignIn: get<GoogleSignIn>(), supabase: get<SupabaseClient>()),
    );
    registerLazySingleton<AuthRepository>(
      () => AuthRepositoryImpl(service: get<AuthService>(), networkInfo: get<INetworkInfo>()),
    );
    registerFactory<AuthCubit>(() => AuthCubit(authRepository: get<AuthRepository>()));
  }
}
