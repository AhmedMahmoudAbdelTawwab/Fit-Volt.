// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes

import 'package:fit_volt/feature/auth/log_in/data/firebase/firebase_log_in_with_facebook.dart'
    as _i573;
import 'package:fit_volt/feature/auth/log_in/data/firebase/firebase_log_in_with_google.dart'
    as _i48;
import 'package:fit_volt/feature/auth/log_in/data/repo/data_source/log_in_with_facebook_data_source_imp.dart'
    as _i748;
import 'package:fit_volt/feature/auth/log_in/data/repo/data_source/log_in_with_google_data_source_imp.dart'
    as _i910;
import 'package:fit_volt/feature/auth/log_in/data/repo/repo/log_in_with_facebook_repo_imp.dart'
    as _i473;
import 'package:fit_volt/feature/auth/log_in/data/repo/repo/log_in_with_google_repo_imp.dart'
    as _i827;
import 'package:fit_volt/feature/auth/log_in/domain/repo/data_source/log_in_with_facebook_data_source.dart'
    as _i598;
import 'package:fit_volt/feature/auth/log_in/domain/repo/data_source/log_in_with_google_data_source.dart'
    as _i816;
import 'package:fit_volt/feature/auth/log_in/domain/repo/repo/log_in_with_facebook_repo.dart'
    as _i577;
import 'package:fit_volt/feature/auth/log_in/domain/repo/repo/log_in_with_google_repo.dart'
    as _i98;
import 'package:fit_volt/feature/auth/log_in/domain/use_case/log_in_with_facebook_use_case.dart'
    as _i872;
import 'package:fit_volt/feature/auth/log_in/domain/use_case/log_in_with_google_use_case.dart'
    as _i33;
import 'package:fit_volt/feature/auth/log_in/presentation/view_model/log_in_cubit/cubit/log_in_cubit.dart'
    as _i523;
import 'package:fit_volt/feature/auth/sign_up/data/firebase/fire_base_sign_up.dart'
    as _i1003;
import 'package:fit_volt/feature/auth/sign_up/data/firebase/firebase_sign_up_with_facevook.dart'
    as _i292;
import 'package:fit_volt/feature/auth/sign_up/data/firebase/firebase_sign_up_with_google.dart'
    as _i539;
import 'package:fit_volt/feature/auth/sign_up/data/repo/data_source_imp/sign_up_data_source_imp.dart'
    as _i640;
import 'package:fit_volt/feature/auth/sign_up/data/repo/data_source_imp/sign_up_with_facebook_data_source_imp.dart'
    as _i685;
import 'package:fit_volt/feature/auth/sign_up/data/repo/data_source_imp/sign_up_with_google_data_source_imp.dart'
    as _i481;
import 'package:fit_volt/feature/auth/sign_up/data/repo/repo_imp/sign_up_repo_imp.dart'
    as _i913;
import 'package:fit_volt/feature/auth/sign_up/data/repo/repo_imp/sign_up_with_facebook_repo_imp.dart'
    as _i264;
import 'package:fit_volt/feature/auth/sign_up/data/repo/repo_imp/sign_up_with_google_repo_imp.dart'
    as _i825;
import 'package:fit_volt/feature/auth/sign_up/domain/repo/data_source/sign_up_data_source.dart'
    as _i683;
import 'package:fit_volt/feature/auth/sign_up/domain/repo/data_source/sign_up_with_facebook_data_source.dart'
    as _i378;
import 'package:fit_volt/feature/auth/sign_up/domain/repo/data_source/sign_up_with_google_data_source.dart'
    as _i581;
import 'package:fit_volt/feature/auth/sign_up/domain/repo/repo/sign_up_repo.dart'
    as _i426;
import 'package:fit_volt/feature/auth/sign_up/domain/repo/repo/sign_up_with_facebook_repo.dart'
    as _i535;
import 'package:fit_volt/feature/auth/sign_up/domain/repo/repo/sign_up_with_google_repo.dart'
    as _i529;
import 'package:fit_volt/feature/auth/sign_up/domain/use_case/sign_up_use_case.dart'
    as _i824;
import 'package:fit_volt/feature/auth/sign_up/domain/use_case/sign_up_with_facebook_use_case.dart'
    as _i858;
import 'package:fit_volt/feature/auth/sign_up/domain/use_case/sign_up_with_google_use_case.dart'
    as _i182;
import 'package:fit_volt/feature/auth/sign_up/presentation/view_model/cubit_create_account/cubit/sign_up_cubit.dart'
    as _i389;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    gh.lazySingleton<_i573.FirebaseLogInWithFacebook>(
      () => _i573.FirebaseLogInWithFacebook(),
    );
    gh.lazySingleton<_i48.FirebaseLogInWithGoogle>(
      () => _i48.FirebaseLogInWithGoogle(),
    );
    gh.lazySingleton<_i1003.FireBaseSignUp>(() => _i1003.FireBaseSignUp());
    gh.lazySingleton<_i292.FirebaseSignUpWithFacevook>(
      () => _i292.FirebaseSignUpWithFacevook(),
    );
    gh.lazySingleton<_i539.FirebaseSignUpWithGoogle>(
      () => _i539.FirebaseSignUpWithGoogle(),
    );
    gh.factory<_i581.SignUpWithGoogleDataSource>(
      () => _i481.SignUpWithGoogleDataSourceImp(
        firebaseSignUpWithGoogle: gh<_i539.FirebaseSignUpWithGoogle>(),
      ),
    );
    gh.factory<_i529.SignUpWithGoogleRepo>(
      () => _i825.SignUpWithGoogleRepoImp(
        signUpWithGoogleDataSource: gh<_i581.SignUpWithGoogleDataSource>(),
      ),
    );
    gh.factory<_i683.SignUpDataSource>(
      () => _i640.SignUpDataSourceImp(gh<_i1003.FireBaseSignUp>()),
    );
    gh.factory<_i816.LogInWithGoogleDataSource>(
      () => _i910.LogInWithGoogleDataSourceImp(
        firebaseLogInWithGoogle: gh<_i48.FirebaseLogInWithGoogle>(),
      ),
    );
    gh.factory<_i426.SignUpRepo>(
      () => _i913.SignUpRepoImp(gh<_i683.SignUpDataSource>()),
    );
    gh.factory<_i378.SignUpWithFacebookDataSource>(
      () => _i685.SignUpWithFacebookDataSourceImp(
        gh<_i292.FirebaseSignUpWithFacevook>(),
      ),
    );
    gh.factory<_i598.LogInWithFacebookDataSource>(
      () => _i748.LogInWithFacebookDataSourceImp(
        gh<_i573.FirebaseLogInWithFacebook>(),
      ),
    );
    gh.factory<_i577.LogInWithFacebookRepo>(
      () => _i473.LogInWithFacebookRepoImp(
        gh<_i598.LogInWithFacebookDataSource>(),
      ),
    );
    gh.factory<_i182.SignUpWithGoogleUseCase>(
      () => _i182.SignUpWithGoogleUseCase(
        googleRepo: gh<_i529.SignUpWithGoogleRepo>(),
      ),
    );
    gh.factory<_i824.SignUpUseCase>(
      () => _i824.SignUpUseCase(gh<_i426.SignUpRepo>()),
    );
    gh.factory<_i98.LogInWithGoogleRepo>(
      () => _i827.LogInWithGoogleRepoImp(
        logInWithGoogleDataSource: gh<_i816.LogInWithGoogleDataSource>(),
      ),
    );
    gh.factory<_i872.LogInWithFacebookUseCase>(
      () => _i872.LogInWithFacebookUseCase(gh<_i577.LogInWithFacebookRepo>()),
    );
    gh.factory<_i33.LogInWithGoogleUseCase>(
      () => _i33.LogInWithGoogleUseCase(gh<_i98.LogInWithGoogleRepo>()),
    );
    gh.factory<_i535.SignUpWithFacebookRepo>(
      () => _i264.SignUpWithFacebookRepoImp(
        gh<_i378.SignUpWithFacebookDataSource>(),
      ),
    );
    gh.factory<_i858.SignUpWithFacebookUseCase>(
      () => _i858.SignUpWithFacebookUseCase(gh<_i535.SignUpWithFacebookRepo>()),
    );
    gh.factory<_i389.SignUpCubit>(
      () => _i389.SignUpCubit(
        gh<_i824.SignUpUseCase>(),
        gh<_i182.SignUpWithGoogleUseCase>(),
        gh<_i858.SignUpWithFacebookUseCase>(),
      ),
    );
    gh.factory<_i523.LogInCubit>(
      () => _i523.LogInCubit(
        gh<_i33.LogInWithGoogleUseCase>(),
        gh<_i872.LogInWithFacebookUseCase>(),
      ),
    );
    return this;
  }
}
