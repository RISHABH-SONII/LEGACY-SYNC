import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:legacy_sync/config/network/api_host.dart' show ApiURL;
import 'package:legacy_sync/core/extension/extension.dart';
import 'package:legacy_sync/core/strings/strings_error.dart';
import 'package:legacy_sync/features/auth/presentation/bloc/auth_state/login_state.dart';
import 'package:legacy_sync/services/app_service/app_service.dart';

import '../../../../../core/utils/shared_preferences.dart';
import '../../../domain/usecases/auth_usecase.dart';

class LoginCubit extends Cubit<LoginState> {
  // ignore: unused_field
  bool _isFormValid = false;
  AuthUseCase authUseCase = AuthUseCase();

  LoginCubit() : super(const LoginState());

  void resetState() {
    emit(const LoginState());
  }

  Future<void> checkFormValidation({
    required String email,
    required String password,
  }) async {
    if (email.isEmpty || !email.isEmail) {
      _isFormValid = false;
      emit(const LoginState(isFormValid: false));
      return;
    } else if (password.isEmpty) {
      _isFormValid = false;
      emit(const LoginState(isFormValid: false));
      return;
    } else if (password.length < 6) {
      _isFormValid = false;
      emit(const LoginState(isFormValid: false));
      return;
    }
    _isFormValid = true;
    emit(const LoginState(isFormValid: true));
  }

  void login({required String email, required String password}) async {
    Map<String, dynamic> body = {"email": email, "password": password};
    emit(state.copyWith(isLoading: true, error: null, loginSuccess: null));
    var login = await authUseCase.login(body: body);
    emit(state.copyWith(isLoading: false));
    login.fold(
      (failure) {
        emit(
          state.copyWith(
            error:
                (failure.errorCode ?? 0) == 404
                    ? "User dose not exist on legacy. You can registered your self"
                    : failure.message ??
                        "Something went wrong please try again later in some time",
            loginSuccess: false,
          ),
        );
      },
      (data) {
        // Add null safety checks to prevent null check operator errors
        if (data.data != null) {
          final userData = data.data!;

          // Store user data with null safety
          AppPreference().setInt(
            key: AppPreference.KEY_USER_ID,
            value: userData.user_id ?? 0,
          );
          AppPreference().set(
            key: AppPreference.KEY_USER_FIRST_NAME,
            value: userData.firstName ?? '',
          );
          AppPreference().set(
            key: AppPreference.KEY_USER_LAST_NAME,
            value: userData.lastName ?? '',
          );
          AppPreference().set(
            key: AppPreference.KEY_USER_Email,
            value: userData.email ?? '',
          );
          AppPreference().set(
            key: AppPreference.KEY_USER_DOB,
            value: userData.dateOfBirth ?? '',
          );
          AppPreference().set(
            key: AppPreference.KEY_REFERRAL_CODE,
            value: userData.referralCode ?? "",
          );
          AppPreference().setInt(
            key: AppPreference.KEY_LOGIN_TYPE_IS_SOCIAL,
            value: userData.is_social ?? 0,
          );
          AppPreference().setInt(
            key: AppPreference.KEY_SOCIAL_LOGIN_PROVIDER,
            value: userData.social_login_provider ?? 0,
          );
          AppPreference().setBool(
            key: AppPreference.KEY_SURVEY_SUBMITTED,
            value: userData.survey_question_completed ?? false,
          );
          AppPreference().set(
            key: AppPreference.KEY_USER_TOKEN,
            value: userData.token ?? '',
          );
          AppService.initializeUserData();
          ApiURL.authToken = userData.token ?? '';
          emit(state.copyWith(loginSuccess: true));
          emit(LoginSuccessState());
        } else {
          emit(
            state.copyWith(error: "Invalid response data", loginSuccess: false),
          );
        }
      },
    );
  }
}
