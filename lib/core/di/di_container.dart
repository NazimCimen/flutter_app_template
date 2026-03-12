import 'package:get_it/get_it.dart';

// DI Modules
import 'package:flutter_template/core/di/modules/core_module.dart';

final getIt = GetIt.instance;

/// Sets up dependency injection for the entire application

Future<void> setupDI() async {
  await getIt.registerCoreServices(); // Firebase, Network, Auth, Shared services (async for SharedPreferences)
}
