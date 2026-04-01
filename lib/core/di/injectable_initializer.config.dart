// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:pretty_dio_logger/pretty_dio_logger.dart' as _i528;

import '../../features/auth/data/data_source/auth_response_remote_data_source.dart'
    as _i340;
import '../../features/auth/data/repository/auth_repo.dart' as _i355;
import '../../features/auth/presentation/manager/login_cubit/login_view_model.dart'
    as _i306;
import '../../features/auth/presentation/manager/register_cubit/register_view_model.dart'
    as _i112;
import '../../features/auth/presentation/manager/reset_password_cubit/reset_password_view_model.dart'
    as _i927;
import '../../features/auth/presentation/manager/send_code_cubit/send_code_view_model.dart'
    as _i281;
import '../../features/auth/presentation/manager/verify_code_cubit/verify_code_view_model.dart'
    as _i491;
import '../network/api_client.dart' as _i557;
import '../network/network_factory.dart' as _i785;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final dioProvider = _$DioProvider();
    gh.lazySingleton<_i361.Dio>(() => dioProvider.dioProvider());
    gh.lazySingleton<_i528.PrettyDioLogger>(() => dioProvider.providePretty());
    gh.lazySingleton<_i785.AuthInterceptor>(() => _i785.AuthInterceptor());
    gh.singleton<_i557.ApiClient>(() => _i557.ApiClient(gh<_i361.Dio>()));
    gh.factory<_i340.AuthResponseRemoteDataSource>(
      () => _i340.AuthResponseRemoteDataSourceImpl(gh<_i557.ApiClient>()),
    );
    gh.factory<_i355.AuthRepository>(
      () => _i355.AuthRepositoryImpl(gh<_i340.AuthResponseRemoteDataSource>()),
    );
    gh.factory<_i281.SendCodeViewModel>(
      () => _i281.SendCodeViewModel(gh<_i355.AuthRepository>()),
    );
    gh.factory<_i112.RegisterViewModel>(
      () => _i112.RegisterViewModel(gh<_i355.AuthRepository>()),
    );
    gh.factory<_i927.ResetPasswordViewModel>(
      () => _i927.ResetPasswordViewModel(gh<_i355.AuthRepository>()),
    );
    gh.factory<_i491.VerifyCodeViewModel>(
      () => _i491.VerifyCodeViewModel(gh<_i355.AuthRepository>()),
    );
    gh.factory<_i306.LoginViewModel>(
      () => _i306.LoginViewModel(gh<_i355.AuthRepository>()),
    );
    return this;
  }
}

class _$DioProvider extends _i785.DioProvider {}
