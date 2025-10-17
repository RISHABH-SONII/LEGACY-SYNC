import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:legacy_sync/config/network/api_host.dart' show ApiURL;
import 'package:legacy_sync/core/extension/extension.dart';
import 'package:legacy_sync/core/strings/strings_error.dart';
import 'package:legacy_sync/features/auth/domain/usecases/auth_usecase.dart';
import 'package:legacy_sync/features/auth/presentation/bloc/auth_state/signup_state.dart';
import 'package:legacy_sync/services/app_service/app_service.dart';
import '../../../../../core/utils/shared_preferences.dart';

class SignUpCubit extends Cubit<SignUpState> {
  // ignore: unused_field
  bool _isFormValid = false;
  AuthUseCase authUseCase = AuthUseCase();

  SignUpCubit() : super(const SignUpState());

  void resetState() {
    emit(const SignUpState());
  }

  Future<void> checkFormValidation({required String firstName, required String lastName, required String email, required String dob, required String password, required String confirmPassword}) async {
    if (firstName.isEmpty) {
      _isFormValid = false;
    } else if (lastName.isEmpty) {
      _isFormValid = false;
    } else if (email.isEmpty || !email.isEmail) {
      _isFormValid = false;
    } else if (dob.isEmpty) {
      _isFormValid = false;
    } else if (password.isEmpty) {
      _isFormValid = false;
    } else if (password.length < 6) {
      _isFormValid = false;
    } else if (confirmPassword.isEmpty) {
      _isFormValid = false;
    } else if (password != confirmPassword) {
      _isFormValid = false;
    } else {
      _isFormValid = true;
    }

    emit(const SignUpState(isFormValid: true));
  }

  void signup({required String firstName, required String lastName, required String email, required String dob, required String password, required String confirmPassword}) async {
    Map<String, dynamic> body = {"first_name": firstName, "last_name": lastName, "email": email, "date_of_birth": dob, "password": password};
    emit(state.copyWith(isLoading: true, error: null, signUpSuccess: null));
    var signUp = await authUseCase.signUp(body: body);
    emit(state.copyWith(isLoading: false));
    signUp.fold(
      (failure) {
        emit(state.copyWith(error: failure.message ?? "Something went wrong please try again later in some time", signUpSuccess: false));
      },
      (data) {
        // Add null safety checks to prevent null check operator errors
        if (data.data != null) {
          final userData = data.data!;

          // Store user data with null safety
          AppPreference().setInt(key: AppPreference.KEY_USER_ID, value: userData.user_id ?? 0);
          AppPreference().set(key: AppPreference.KEY_USER_Email, value: userData.email ?? '');
          AppPreference().set(key: AppPreference.KEY_USER_FIRST_NAME, value: userData.firstName ?? '');
          AppPreference().set(key: AppPreference.KEY_USER_LAST_NAME, value: userData.lastName ?? '');
          AppPreference().set(key: AppPreference.KEY_USER_TOKEN, value: userData.token ?? '');
          AppPreference().set(key: AppPreference.KEY_USER_DOB, value: userData.dateOfBirth ?? '');
          AppPreference().setInt(key: AppPreference.KEY_LOGIN_TYPE_IS_SOCIAL, value: userData.is_social ?? 0);
          AppPreference().set(key: AppPreference.KEY_REFERRAL_CODE, value: userData.referralCode ?? "");
          AppPreference().setInt(key: AppPreference.KEY_SOCIAL_LOGIN_PROVIDER, value: userData.social_login_provider ?? 0);
          ApiURL.authToken = userData.token ?? '';
          AppService.initializeUserData();
          emit(state.copyWith(signUpSuccess: true));
          emit(SignUpSuccessState());
        } else {
          emit(state.copyWith(error: "Invalid response data", signUpSuccess: false));
        }
      },
    );
  }
}
