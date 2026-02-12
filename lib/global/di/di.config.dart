// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:pn_fl_foody_delivery/features/app_manager/cubit/app_manager_cubit.dart'
    as _i1050;
import 'package:pn_fl_foody_delivery/features/auth/cubit/auth_cubit.dart'
    as _i773;
import 'package:pn_fl_foody_delivery/features/auth/service/auth_service.dart'
    as _i742;
import 'package:pn_fl_foody_delivery/features/chat/cubit/chat_cubit.dart'
    as _i393;
import 'package:pn_fl_foody_delivery/features/chat/service/chat_service.dart'
    as _i525;
import 'package:pn_fl_foody_delivery/features/history/cubit/history_cubit.dart'
    as _i221;
import 'package:pn_fl_foody_delivery/features/history/service/history_service.dart'
    as _i569;
import 'package:pn_fl_foody_delivery/features/home/cubit/home_cubit.dart'
    as _i715;
import 'package:pn_fl_foody_delivery/features/home/service/home_service.dart'
    as _i641;
import 'package:pn_fl_foody_delivery/features/orderDetail/cubit/order_details_cubit.dart'
    as _i355;
import 'package:pn_fl_foody_delivery/features/orderDetail/service/order_details_service.dart'
    as _i1035;
import 'package:pn_fl_foody_delivery/features/profile/cubit/profile_cubit.dart'
    as _i574;
import 'package:pn_fl_foody_delivery/features/profile/service/profile_service.dart'
    as _i348;
import 'package:pn_fl_foody_delivery/features/trackOrder/cubit/track_order_cubit.dart'
    as _i823;
import 'package:pn_fl_foody_delivery/features/trackOrder/service/track_order_service.dart'
    as _i156;
import 'package:pn_fl_foody_delivery/features/wallet/cubit/wallet_cubit.dart'
    as _i913;
import 'package:pn_fl_foody_delivery/features/wallet/service/wallet_service.dart'
    as _i623;
import 'package:pn_fl_foody_delivery/global/app_repo/app_repo.dart' as _i181;
import 'package:pn_fl_foody_delivery/global/di/app_module.dart' as _i667;
import 'package:pn_fl_foody_delivery/global/dio/dio_client.dart' as _i83;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

extension GetItInjectableX on _i174.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    final appModule = _$AppModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => appModule.prefs,
      preResolve: true,
    );
    gh.singleton<_i1050.AppManagerCubit>(() => _i1050.AppManagerCubit());
    gh.singleton<_i181.AppRepo>(() => _i181.AppRepo());
    gh.singleton<_i83.DioClient>(() => _i83.DioClient());
    gh.factory<_i525.ChatService>(() => _i525.ChatServiceImp());
    gh.factory<_i156.TrackOrderService>(() => _i156.TrackOrderServiceImp());
    gh.factory<_i623.WalletService>(() => _i623.WalletServiceImp());
    gh.factory<_i823.TrackOrderCubit>(
        () => _i823.TrackOrderCubit(gh<_i156.TrackOrderService>()));
    gh.factory<_i569.HistoryService>(() => _i569.HistoryServiceImp());
    gh.factory<_i1035.OrderDetailsService>(
        () => _i1035.OrderDetailsServiceImp());
    gh.factory<_i348.ProfileService>(() => _i348.ProfileServiceImp());
    gh.factory<_i355.OrderDetailsCubit>(
        () => _i355.OrderDetailsCubit(gh<_i1035.OrderDetailsService>()));
    gh.factory<_i393.ChatCubit>(() => _i393.ChatCubit(gh<_i525.ChatService>()));
    gh.factory<_i742.AuthService>(() => _i742.AuthServiceImp());
    gh.factory<_i773.AuthCubit>(() => _i773.AuthCubit(gh<_i742.AuthService>()));
    gh.factory<_i641.HomeService>(
        () => _i641.HomeServiceImp(gh<_i83.DioClient>()));
    gh.factory<_i574.ProfileCubit>(
        () => _i574.ProfileCubit(gh<_i348.ProfileService>()));
    gh.factory<_i221.HistoryCubit>(
        () => _i221.HistoryCubit(gh<_i569.HistoryService>()));
    gh.factory<_i913.WalletCubit>(
        () => _i913.WalletCubit(gh<_i623.WalletService>()));
    gh.factory<_i715.HomeCubit>(() => _i715.HomeCubit(gh<_i641.HomeService>()));
    return this;
  }
}

class _$AppModule extends _i667.AppModule {}
