import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:legacy_sync/config/network/api_host.dart';
import 'package:legacy_sync/config/network/app_exceptions.dart';
import 'package:legacy_sync/config/network/base_api_service.dart';
import 'package:legacy_sync/config/network/network_api_service.dart';
import 'package:legacy_sync/features/answer/data/model/answer.dart';
import 'package:legacy_sync/features/answer/domain/repositories/answer_repository.dart';
import 'dart:typed_data';
import '../model/submit_answer_response.dart';

class AnswerRepositoryImpl implements AnswerRepository {
  static final BaseApiServices _apiServices = NetworkApiService();

  @override
  ResultFuture<AnswerModel> getAnswers() async {
    try {
      // Using a mock endpoint for now - replace with actual API endpoint
      final res = await _apiServices.getGetApiResponse(
        '${ApiURL.baseURL}/answers',
      );
      return res.fold(
        (error) => Left(error),
        (data) => Right(AnswerModel.fromJson(data)),
      );
    } on AppException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(AppException(e.toString()));
    }
  }

  @override
  ResultFuture<AnswerModel> getAnswersByQuestion(int questionId) async {
    try {
      final res = await _apiServices.getGetApiResponse(
        '${ApiURL.baseURL}/answers/question/$questionId',
      );
      return res.fold(
        (error) => Left(error),
        (data) => Right(AnswerModel.fromJson(data)),
      );
    } on AppException catch (e) {
      return Left(e);
    } catch (e) {
      return Left(AppException(e.toString()));
    }
  }

  // @override
  // Future<void> submitAnswer(int answerId, bool isSelected) async {
  //   try {
  //     final data = {'answer_id': answerId, 'is_selected': isSelected};
  //     await _apiServices.getPostApiResponse(
  //       '${ApiURL.baseURL}/answers/submit',
  //       data,
  //     );
  //   } catch (e) {
  //     throw AppException(e.toString());
  //   }
  // }

  @override
  Future<void> updateAnswerSelection(int answerId, bool isSelected) async {
    try {
      final data = {'answer_id': answerId, 'is_selected': isSelected};
      await _apiServices.getPutApiResponse(
        '${ApiURL.baseURL}/answers/$answerId',
        data,
      );
    } catch (e) {
      throw AppException(e.toString());
    }
  }

  @override
  ResultFuture<SubmitAnswerResponse> submitAnswer({
    required int qId,
    required int userId,
    required int answerType,
    required String answerText,
    required File file,
  }) async {
    try {
      final fileName = "${DateTime.now().millisecondsSinceEpoch}${file.path.split('/').last}";
      Map<String, String> data = {
        'question_id': '$qId',
        'user_id': '$userId',
        'answer_type': '$answerType',
        'answer': answerText,
      };
      Uint8List fileBytes = await file.readAsBytes();
      final result = await _apiServices.getPostUploadMultiPartApiResponse(
        ApiURL.submitAnswers,
        data,
        fileBytes,
        fileName,
        "file",
        "POST",
      );
      return result.fold(
        (error) => Left(AppException(error.message)),
        (data) => Right(SubmitAnswerResponse.fromJson(data)),
      );
    } on AppException catch (e) {
      return Left(AppException(e.toString()));
    } catch (e) {
      return Left(AppException(e.toString()));
    }
  }
}
