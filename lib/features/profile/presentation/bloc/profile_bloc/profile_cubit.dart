import 'dart:io';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:legacy_sync/core/utils/shared_preferences.dart';
import 'package:legacy_sync/core/utils/utils.dart';
import '../../../domain/usecases/profile_usecase.dart';
import '../profile_state/profile_state.dart';

class ProfileCubit extends Cubit<ProfileState> {
  final ProfileUseCase _profileUseCase = ProfileUseCase();

  ProfileCubit() : super(const ProfileState());

  Future<void> loadProfile(BuildContext context, {String from = ""}) async {
   final isSocial = await AppPreference().getInt(key: AppPreference.KEY_LOGIN_TYPE_IS_SOCIAL);
   final socialLoginProvider = await AppPreference().getInt(key: AppPreference.KEY_SOCIAL_LOGIN_PROVIDER);

   if(isSocial==0 && socialLoginProvider==2){
     emit(state.copyWith(isLoginByApple: true));
   }

    if (from == "profile") {
      final pages = _profileUseCase.getLegacySteps();
      emit(state.copyWith(steps: pages));
    } else {
      try {
        Utils.showLoader();
        emit(state.copyWith(isLoading: true));

        final userId = await AppPreference().getInt(key: AppPreference.KEY_USER_ID);
        final mResult = await _profileUseCase.getProfile(userId);

        mResult.fold(
          (error) {
            print("APP EXCEPTION:: ${error.message}");
            Utils.closeLoader();
            emit(state.copyWith(isLoading: false, error: error.message));
          },
          (result) {
            Utils.closeLoader();
            if (result.data != null) {
              print("DATA ON SUCCESS:: ${result.data}");
              emit(state.copyWith(profileData: result.data!, isLoading: false, error: null));
            } else {
              emit(state.copyWith(isLoading: false, error: "No profile data found"));
            }
          },
        );
      } catch (e) {
        Utils.closeLoader();
        emit(state.copyWith(isLoading: false, error: e.toString()));
        Utils.showInfoDialog(context: context, title: e.toString());
      }
    }
  }

  void updateProfileImage({required String imagePath}) async{
    emit(state.copyWith(imageFilePath: imagePath));
    try {
      final userId = await AppPreference().getInt(key: AppPreference.KEY_USER_ID);
      Map<String,String> body = {"user_id":"$userId"};
      final mResult = await _profileUseCase.uploadProfileImage(body: body,imageFile:File(imagePath));

      mResult.fold(
            (error) {
        },
            (result) {
          Utils.closeLoader();
          if (result.data != null) {
          emit(state.copyWith(profileData: state.profileData?.copyWith(profileImage:result.data?.profileImage??"")));
          }
        },
      );
    } catch (e) {
    }
  }
}
