import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:legacy_sync/core/utils/shared_preferences.dart';
import 'package:legacy_sync/core/utils/utils.dart';
import 'package:legacy_sync/features/list_of_module/data/model/list_of_module_model.dart';
import 'package:legacy_sync/features/list_of_module/domain/usecases/get_list_of_module_usecase.dart';
import 'package:legacy_sync/features/list_of_module/presentation/bloc/list_of_module_state/list_of_module_state.dart';

import '../../../data/model/module_answer_model.dart';

class ListOfModuleCubit extends Cubit<ListOfModuleState> {
  ListOfModuleCubit() : super(ListOfModuleState.initial());
  final FlutterTts flutterTts = FlutterTts();
  final usecase = GetListOfModuleUsecase();

  @override
  Future<void> close() async {
    await flutterTts.stop();
    return super.close();
  }

  Future<void> loadQuestion({required int moduleId, required int friendId, required bool fromFriends}) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));
    final userID = await AppPreference().getInt(key: AppPreference.KEY_USER_ID);

    try {
      final moduleData = await usecase.getListOfModules(moduleID: moduleId, userID:fromFriends?friendId: userID);
      moduleData.fold((failure) {
        emit(state.copyWith(isLoading: false, errorMessage: failure.message.toString()));
      }, (data)  {
        var total = 0;
        if(data.data != null){
          if(data.data!.questions != null && data.data!.questions!.isNotEmpty){
            QuestionItems currentQuestionItems = QuestionItems();
            for(int i =0;i<data.data!.questions!.length;i++){
              if(data.data!.questions![i].islocked==false){

                  currentQuestionItems = data.data!.questions![i];


                total++;
              }
            }
            emit(state.copyWith(isLoading: false, data: data.data, errorMessage: null,totalAnswered: total,currentQuestionItems: currentQuestionItems));
          }
        }

      });
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }

  void toggleGoalSelection(int goalId) {
    // stopSpeaking();
    // Utils.vibrateDevice(duration: 50);
    // final updatedGoals =
    //     state.data.map((goal) {
    //       if (goal.goalIdPk == goalId) {
    //         return goal.copyWith(isSelected: !goal.isSelected);
    //       }
    //       return goal;
    //     }).toList();

    // emit(state.copyWith(goals: updatedGoals));
  }

  void selectAllGoals() {
    // final updatedGoals =
    //     state.goals.map((goal) {
    //       return goal.copyWith(isSelected: true);
    //     }).toList();

    // emit(state.copyWith(goals: updatedGoals));
  }

  void deselectAllGoals() {
    // final updatedGoals =
    //     state.goals.map((goal) {
    //       return goal.copyWith(isSelected: false);
    //     }).toList();

    // emit(state.copyWith(goals: updatedGoals));
  }

  Future<void> startSpeaking(String text) async {
    try {
      await flutterTts.stop();
      await flutterTts.setLanguage("en-US");
      await flutterTts.setSpeechRate(0.5);
      await flutterTts.setVolume(1.0);
      await flutterTts.setPitch(1.0);

      // Set up completion listener
      flutterTts.setCompletionHandler(() {
        emit(state.copyWith(isSpeaking: false));
      });

      // Set up error listener
      flutterTts.setErrorHandler((msg) {
        emit(state.copyWith(isSpeaking: false));
      });

      // Set up cancel listener
      flutterTts.setCancelHandler(() {
        emit(state.copyWith(isSpeaking: false));
      });

      await flutterTts.speak(text);
      emit(state.copyWith(isSpeaking: true));
    } catch (e) {
      print("TTS Error: $e");
    }
  }

  Future<void> stopSpeaking() async {
    try {
      await flutterTts.stop();
      emit(state.copyWith(isSpeaking: false));
    } catch (e) {
      print("TTS Stop Error: $e");
    }
  }

  void expandCard({required int index}) {
    final questions = List<QuestionItems>.from(state.data.questions!);
    questions[index] = questions[index].copyWith(isExpanded: !questions[index].isExpanded);
    emit(state.copyWith(data: state.data.copyWith(questions: questions)));
  }

  void getExpandedCardData({required int questionId, required int index}) async {
    final userId = await AppPreference().getInt(key: AppPreference.KEY_USER_ID);
    try {
      final body = {"question_id": questionId, "user_id": userId};
      final moduleData = await usecase.getAnswerOfModule(body: body);
      moduleData.fold(
        (failure) {
          print("Error1 ${failure.message}");
        },
        (data) {
          int totalAnswered = state.totalAnswered;
          if (data.data != null && data.data!.isNotEmpty) {
            QuestionData currentData = state.data;
            if(currentData.questions!.length-1 != index){
              if(currentData.questions![index+1].islocked ==true){
                QuestionItems currentQuestionItems = QuestionItems();
                currentData.questions![index+1] = currentData.questions![index+1].copyWith(islocked: false);
                totalAnswered++;
                currentQuestionItems = currentData.questions![index+1];
                emit(state.copyWith(currentQuestionItems: currentQuestionItems));
              }
            }else{
              print("MULTI_GENDER:: $index");
            }
            currentData.questions![index] = currentData.questions![index].copyWith(answers: data.data);
            emit(state.copyWith(data: currentData,totalAnswered: totalAnswered));
          }
        },
      );
    } catch (e) {
      print("Error2 ${e.toString()}");
    }
  }

  void deleteAnswerOfModule({required answerId, required int parentIndex, required int index}) async {
    try {
      Utils.showLoader(message: "Deleting answer...");
      final moduleData = await usecase.deleteAnswerOfModule(answerId: answerId);
      Utils.closeLoader();
      moduleData.fold((failure) {}, (data) {
        if (data.status == "success") {
          QuestionData currentData = state.data;
          List<ModuleAnswerData> currentAnswers = List<ModuleAnswerData>.from(currentData.questions![parentIndex].answers!);
          currentAnswers.removeAt(index);
          currentData.questions![parentIndex] = currentData.questions![parentIndex].copyWith(answers: currentAnswers);
          emit(state.copyWith(data: currentData));
          print("Delete Answer Data: ${state.data.questions![parentIndex].answers?.length}");
        }
      });
    } catch (e) {
      Utils.closeLoader();
    }
  }
}
