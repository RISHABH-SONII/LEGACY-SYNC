import 'dart:io';

import 'package:legacy_sync/config/network/network_api_service.dart';
import 'package:legacy_sync/features/answer/answer.dart';
import 'package:legacy_sync/features/answer/data/model/submit_answer_response.dart' show SubmitAnswerResponse;


class AnswerUseCase {
  final AnswerRepository repository = AnswerRepositoryImpl();


  ResultFuture<SubmitAnswerResponse> submitAnswer({required int qId,required int userId,required int answerType,required String answerText,required File file}) async {
    return await repository.submitAnswer(answerText:answerText ,answerType: answerType,file:file ,qId: qId,userId: userId);
  }
}