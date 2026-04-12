import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_template/core/cache/cache_enum.dart';
import 'package:flutter_template/core/cache/cache_manager/standart_cache_manager.dart';
import 'package:flutter_template/feature/onboard/view_model/onboard_state.dart';

class OnboardCubit extends Cubit<OnboardState> {
  OnboardCubit() : super(const OnboardState());

  void changePage(int index) {
    emit(state.copyWith(currentPage: index));
  }

  Future<void> markOnboardAsShown() async {
    final cacheService = StandartCacheManager<bool>(boxName: CacheHiveBoxEnum.appSettings.name);
    await cacheService.saveData(data: true, keyName: CacheKeyEnum.onboardVisibility.name);
  }
}
