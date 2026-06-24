// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:flutter_secure_storage/flutter_secure_storage.dart' as _i558;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../unified_api/dio/api_client.dart' as _i357;
import '../unified_api/dio/logger_interceptor.dart' as _i614;
import '../unified_api/dio/register_module.dart' as _i305;
import 'dependencies.dart' as _i372;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt initGetIt({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final storageModule = _$StorageModule();
    final registerModule = _$RegisterModule();
    gh.factory<_i558.FlutterSecureStorage>(() => storageModule.secureStorage);
    gh.lazySingleton<_i614.LoggerInterceptor>(() => _i614.LoggerInterceptor());
    gh.lazySingleton<_i361.Dio>(() => registerModule.dio);
    gh.factory<_i357.ApiClient>(
      () => _i357.ApiClient(
        gh<_i361.Dio>(),
        loggingInterceptor: gh<_i614.LoggerInterceptor>(),
        storage: gh<_i558.FlutterSecureStorage>(),
      ),
    );
    return this;
  }
}

class _$StorageModule extends _i372.StorageModule {}

class _$RegisterModule extends _i305.RegisterModule {}
