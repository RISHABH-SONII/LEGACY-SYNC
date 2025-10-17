// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:legacy_sync/features/home/data/model/journey_card_model.dart';
// import 'package:legacy_sync/features/home/data/model/navigation_tab_model.dart';
// import 'package:legacy_sync/features/home/data/model/pipe_animation_model.dart';
// import 'package:legacy_sync/features/home/presentation/bloc/home_state/home_state.dart';
//
// class HomeCubit extends Cubit<HomeState> {
//   HomeCubit() : super(HomeState.initial());
//
//   void initializeHome() {
//     List<JourneyCardModel> journeyCards = List<JourneyCardModel>.from(
//       state.journeyCards,
//     );
//     List<PipeAnimationModel> pipeAnimations = List<PipeAnimationModel>.from(
//       state.pipeAnimations,
//     );
//
//     // Enable pipes between consecutive enabled cards
//     for (int i = 0; i < journeyCards.length - 1; i++) {
//       if (journeyCards[i].isEnabled && journeyCards[i + 1].isEnabled) {
//         // Enable the pipe between these two cards
//         pipeAnimations[i] = pipeAnimations[i].copyWith(
//           animationProgress: 1.0,
//           isEnabled: true,
//           isAnimating: true,
//         );
//       }
//     }
//
//     emit(
//       state.copyWith(
//         isLoading: false,
//         pipeAnimations: pipeAnimations,
//         journeyCards: journeyCards,
//       ),
//     );
//   }
//
//   void onJourneyCardTapped(int cardIndex) {
//     final currentCards = List<JourneyCardModel>.from(state.journeyCards);
//     final currentPipes = List<PipeAnimationModel>.from(state.pipeAnimations);
//
//     // Check if card is enabled and not animating
//     if (state.isJourneyAnimating || !currentCards[cardIndex].isEnabled) {
//       return;
//     }
//
//     // Check if all cards are enabled (except first) OR if last card is tapped
//     bool allEnabled = currentCards.every((card) => card.isEnabled);
//
//     if (allEnabled || cardIndex == 7) {
//       // Reset all cards except first and disable all pipes
//       final resetCards =
//           currentCards.asMap().entries.map((entry) {
//             final index = entry.key;
//             final card = entry.value;
//             return card.copyWith(isEnabled: index == 0, isAnimating: false);
//           }).toList();
//
//       final resetPipes =
//           currentPipes
//               .map(
//                 (pipe) => pipe.copyWith(
//                   isEnabled: false,
//                   animationProgress: 0.0,
//                   isAnimating: false,
//                 ),
//               )
//               .toList();
//
//       emit(
//         state.copyWith(
//           journeyCards: resetCards,
//           pipeAnimations: resetPipes,
//           isJourneyAnimating: false,
//         ),
//       );
//       return;
//     }
//
//     // Start animation for the tapped card
//     emit(state.copyWith(isJourneyAnimating: true));
//     startJourneyAnimation(cardIndex);
//   }
//
//   void onNavigationTabChanged(int tabIndex) {
//     final selectedTab = NavigationTab.fromIndex(tabIndex);
//     emit(state.copyWith(selectedTab: selectedTab));
//   }
//
//   void startJourneyAnimation(int cardIndex) {
//     print("Cubit: JourneyAnimationStarted for card $cardIndex");
//     final currentCards = List<JourneyCardModel>.from(state.journeyCards);
//     final currentPipes = List<PipeAnimationModel>.from(state.pipeAnimations);
//
//     // Update the tapped card to be animating
//     currentCards[cardIndex] = currentCards[cardIndex].copyWith(
//       isAnimating: true,
//     );
//
//     // Start pipe animation if not the last card
//     if (cardIndex < 7) {
//       currentPipes[cardIndex] = currentPipes[cardIndex].copyWith(
//         isAnimating: true,
//         animationProgress: 0.0,
//       );
//       print("Cubit: Starting pipe animation for index $cardIndex");
//     }
//
//     emit(
//       state.copyWith(journeyCards: currentCards, pipeAnimations: currentPipes),
//     );
//
//     // Auto-complete animation after delay (simulating the pipe filling time)
//     if (cardIndex < 7) {
//       Future.delayed(const Duration(milliseconds: 1500), () {
//         print("Cubit: Auto-completing animation for card $cardIndex");
//         completeJourneyAnimation(cardIndex);
//       });
//     } else {
//       completeJourneyAnimation(cardIndex);
//     }
//   }
//
//   void completeJourneyAnimation(int cardIndex) {
//     final currentCards = List<JourneyCardModel>.from(state.journeyCards);
//     final currentPipes = List<PipeAnimationModel>.from(state.pipeAnimations);
//
//     // Complete the animation for the tapped card
//     currentCards[cardIndex] = currentCards[cardIndex].copyWith(
//       isAnimating: false,
//     );
//
//     // Enable the pipe and next card if not the last card
//     if (cardIndex < 7) {
//       currentPipes[cardIndex] = currentPipes[cardIndex].copyWith(
//         isEnabled: true,
//         isAnimating: false,
//         animationProgress: 1.0,
//       );
//
//       // Enable the next card
//       if (cardIndex + 1 < currentCards.length) {
//         currentCards[cardIndex + 1] = currentCards[cardIndex + 1].copyWith(
//           isEnabled: true,
//         );
//       }
//     }
//
//     emit(
//       state.copyWith(
//         journeyCards: currentCards,
//         pipeAnimations: currentPipes,
//         isJourneyAnimating: false,
//       ),
//     );
//   }
//
//   void resetJourney() {
//     final resetCards =
//         state.journeyCards.asMap().entries.map((entry) {
//           final index = entry.key;
//           final card = entry.value;
//           return card.copyWith(isEnabled: index == 0, isAnimating: false);
//         }).toList();
//
//     // Reset all pipes to disabled state
//     final resetPipes =
//         state.pipeAnimations
//             .map(
//               (pipe) => pipe.copyWith(
//                 isEnabled: false,
//                 animationProgress: 0.0,
//                 isAnimating: false,
//               ),
//             )
//             .toList();
//
//     emit(
//       state.copyWith(
//         journeyCards: resetCards,
//         pipeAnimations: resetPipes,
//         isJourneyAnimating: false,
//       ),
//     );
//   }
//
//   void onContinueLegacyPressed() {
//     // Handle continue legacy action
//     // This can be extended to navigate to a specific screen or perform other actions
//   }
// }
