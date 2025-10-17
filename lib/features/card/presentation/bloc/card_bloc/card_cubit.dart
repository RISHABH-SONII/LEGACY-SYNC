import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:legacy_sync/config/network/network_api_service.dart';
import 'package:legacy_sync/features/card/data/repositories/card_repository_impl.dart';
import 'package:legacy_sync/features/card/domain/usecases/get_card_usecase.dart';
import 'package:legacy_sync/features/card/domain/usecases/get_gradient_options_usecase.dart';
import 'package:legacy_sync/features/card/domain/usecases/update_card_gradient_usecase.dart';
import 'package:legacy_sync/features/card/presentation/bloc/card_state/card_state.dart';
import 'package:legacy_sync/services/app_service/app_service.dart';

class CardCubit extends Cubit<CardLoaded> {
  CardCubit() : super(CardLoaded.initial());

  void loadTextList() {
    List<String> texts = [
      "Hi ${AppService.userFirstName},\nWelcome to Legacy Sync",
      "Based on your choices, we've crafted your unique Legacy Path.",
      "This guide is tailored to help you capture what matters most",
      " Making sure your irreplaceable wisdom lives on.",
      "Now its time to invest in your self, and your future generations",
    ];
    emit(
      state.copyWith(texts: texts, curentIndex: 0, lastIndex: texts.length - 1),
    );
  }

  Future<void> loadCard() async {
    try {
      final getCardUseCase = GetCardUseCase(
        CardRepositoryImpl(NetworkApiService()),
      );
      final getGradientOptionsUseCase = GetGradientOptionsUseCase(
        CardRepositoryImpl(NetworkApiService()),
      );

      final cardResult = await getCardUseCase();
      final gradientOptionsResult = await getGradientOptionsUseCase();

      cardResult.fold((failure) {}, (card) {
        gradientOptionsResult.fold((failure) {}, (gradientOptions) {
          emit(
            state.copyWith(
              card: card,
              gradientOptions: gradientOptions,
              showCard: true,
            ),
          );
        });
      });
    } catch (e) {
      print("Error ${e}");
    }
  }

  void showInitialCard() {
    emit(state.copyWith(showCard: true));
  }

  void showCustomization() {
    emit(state.copyWith(showCustomization: true));
  }

  void hideCustomization() {
    emit(state.copyWith(showCustomization: false));
  }

  Future<void> updateGradient(int gradientIndex) async {
    // Validate gradient index
    if (gradientIndex < 0 || gradientIndex >= state.gradientOptions.length) {
      return;
    }

    // Update immediately for smooth UI transition
    final updatedCard = state.card.copyWith(
      selectedGradientIndex: gradientIndex,
    );
    emit(state.copyWith(card: updatedCard));

    // Update in background without affecting UI
    try {
      final updateCardGradientUseCase = UpdateCardGradientUseCase(
        CardRepositoryImpl(NetworkApiService()),
      );
      final result = await updateCardGradientUseCase(gradientIndex);
      result.fold(
        (failure) => null, // Silently handle failure
        (updatedCard) {
          // Update with server response if needed
          emit(state.copyWith(card: updatedCard));
        },
      );
    } catch (e) {
      // Handle error silently
      print("Error updating gradient: $e");
    }
  }

  void changeText(int curentIndex) {
    emit(state.copyWith(curentIndex: curentIndex + 1));
  }
}
