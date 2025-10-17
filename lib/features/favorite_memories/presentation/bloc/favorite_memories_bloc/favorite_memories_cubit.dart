import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:legacy_sync/core/utils/shared_preferences.dart';
import 'package:legacy_sync/core/utils/utils.dart';
import 'package:legacy_sync/features/favorite_memories/domain/usecases/get_favorite_memories_usecase.dart';
import 'package:legacy_sync/features/favorite_memories/presentation/bloc/favorite_memories_state/favorite_memories_state.dart';

class FavoriteMemoriesCubit extends Cubit<FavoriteMemoriesState> {
  FavoriteMemoriesCubit() : super(FavoriteMemoriesState.initial());

  final favMemoriesUseCases = GetFavoriteMemoriesUsecase();

  @override
  Future<void> close() async {
    return super.close();
  }
  
  Future<void> loadQuestion({required int userID}) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));

    try{
      final result = await favMemoriesUseCases.getListOfFavQuestion(userID: userID);
      result.fold((failure) {
        emit(state.copyWith(isLoading: false, errorMessage: failure.message.toString()));
      } , (data) {
        emit(state.copyWith(isLoading: false, favoriteQuestions: data.data ?? []));
      },);
    }catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }

  void addFavQuestion({required questionId}) async {
    try{
      Utils.showLoader(message: "Adding as a favorite question...");
      final userID = await AppPreference().getInt(key: AppPreference.KEY_USER_ID);

      print("UserId ::: ${userID}");
      print("questionId ::: ${questionId}");

      final body = {
        "user_id":userID,
        "question_id":questionId
      };
      final memoriesData = await favMemoriesUseCases.addFavQuestion(body: body);
      Utils.closeLoader();
      memoriesData.fold((failure){
        emit(state.copyWith(errorMessage: failure.message.toString()));
      }, (data) {
        if(data.status == "success") {
          loadQuestion(userID: userID);
        }
      });
    } catch (e){
      Utils.closeLoader();
      emit(state.copyWith(errorMessage: e.toString()));
    }
  }
}