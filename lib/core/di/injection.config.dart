// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

import '../../features/attendance/services/attendance_verification_service.dart'
    as _i380;
import '../api/api_client.dart' as _i277;
import '../api/api_interceptors.dart' as _i404;
import '../navigation/auth_guard.dart' as _i511;
import '../security/secure_storage_service.dart' as _i812;
import '../services/camera_service.dart' as _i860;
import '../services/location_service.dart' as _i669;
import '../services/permission_service.dart' as _i165;
import '../version/app_version_checker.dart' as _i135;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i404.LoggingInterceptor>(
      () => _i404.LoggingInterceptor(),
    );
    gh.lazySingleton<_i404.RetryInterceptor>(() => _i404.RetryInterceptor());
    gh.lazySingleton<_i812.SecureStorageService>(
      () => _i812.SecureStorageService(),
    );
    gh.lazySingleton<_i860.CameraService>(() => _i860.CameraService());
    gh.lazySingleton<_i669.LocationService>(() => _i669.LocationService());
    gh.lazySingleton<_i165.PermissionService>(() => _i165.PermissionService());
    gh.lazySingleton<_i135.AppVersionChecker>(() => _i135.AppVersionChecker());
    gh.lazySingleton<_i380.AttendanceVerificationService>(
      () => _i380.AttendanceVerificationService(
        gh<_i669.LocationService>(),
        gh<_i860.CameraService>(),
        gh<_i165.PermissionService>(),
      ),
    );
    gh.lazySingleton<_i404.AuthInterceptor>(
      () => _i404.AuthInterceptor(gh<_i812.SecureStorageService>()),
    );
    gh.lazySingleton<_i511.AuthGuard>(
      () => _i511.AuthGuard(gh<_i812.SecureStorageService>()),
    );
    gh.lazySingleton<_i277.ApiClient>(
      () => _i277.ApiClient(
        gh<_i404.AuthInterceptor>(),
        gh<_i404.LoggingInterceptor>(),
      ),
    );
    return this;
  }
}
