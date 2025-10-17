import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:legacy_sync/config/routes/routes_name.dart';
import 'package:legacy_sync/core/colors/colors.dart';
import 'package:legacy_sync/core/components/comman_components/bg_image_stack.dart';
import 'package:legacy_sync/core/components/comman_components/typing_text.dart';
import 'package:legacy_sync/core/extension/extension.dart';
import 'package:legacy_sync/core/images/images.dart';
import 'package:legacy_sync/core/strings/strings.dart';
import 'package:legacy_sync/features/card/presentation/bloc/card_bloc/card_cubit.dart';
import 'package:legacy_sync/features/card/presentation/bloc/card_state/card_state.dart';
import 'package:legacy_sync/services/app_service/app_service.dart' show AppService;

// ignore: use_build_context_synchronously
// ignore: unused_field
class WelcomeCardScreen extends StatefulWidget {
  const WelcomeCardScreen({super.key});

  @override
  State<WelcomeCardScreen> createState() => _WelcomeCardScreenState();
}

class _WelcomeCardScreenState extends State<WelcomeCardScreen> with TickerProviderStateMixin {
  late AnimationController _slideController;
  late AnimationController _scaleController;

  late Animation<double> _slideAnimation;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    context.read<CardCubit>().loadTextList();
    context.read<CardCubit>().loadCard();
    _initializeAnimations();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _showInitialCard();
    });
  }

  void _initializeAnimations() {
    _slideController = AnimationController(duration: const Duration(milliseconds: 1500), vsync: this);
    _slideAnimation = Tween<double>(begin: 1.0, end: 0.0).animate(CurvedAnimation(parent: _slideController, curve: Curves.bounceOut));
    _scaleController = AnimationController(duration: const Duration(milliseconds: 1500), vsync: this);
    _scaleAnimation = Tween<double>(begin: 0.3, end: 1.0).animate(CurvedAnimation(parent: _scaleController, curve: Curves.elasticOut));
  }

  @override
  void dispose() {
    _slideController.dispose();
    _scaleController.dispose();
    super.dispose();
  }

  void _showInitialCard() {
    _slideController.forward();
    _scaleController.forward();
  }

  @override
  Widget build(BuildContext context) {
    return BgImageStack(
      imagePath: Images.splash_bg_image,
      child: SafeArea(
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: BlocBuilder<CardCubit, CardLoaded>(
            builder: (context, state) {
              if (state.showCard) {
                return _buildWelcomeContent(state);
              }
              return const Center(child: CircularProgressIndicator());
            },
          ),
          // bottomNavigationBar: _buildBottomNavigationBar(),
        ),
      ),
    );
  }

  Widget _buildWelcomeContent(CardLoaded state) {
    return SingleChildScrollView(physics: const BouncingScrollPhysics(), child: Column(children: [SizedBox(height: 10.height), _buildWelcomeTitle(state)]));
  }

  Widget _buildWelcomeTitle(CardLoaded state) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        BlocBuilder<CardCubit, CardLoaded>(
          builder: (context, state) {
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: TypingText(
                key: ValueKey(state.curentIndex),
                fullText: state.textsList.isNotEmpty ? state.textsList[state.curentIndex] : "",
                textStyle: Theme.of(context).textTheme.bodyLarge,
                durationPerChar: const Duration(milliseconds: 80),
                onFinished: () async {
                  await Future.delayed(const Duration(milliseconds: 500));
                  if (state.curentIndex < state.lastIndex) {
                    context.read<CardCubit>().changeText(state.curentIndex);
                  } else {
                    Navigator.pushNamed(context, RoutesName.PAYWALL_SCREEN);
                  }
                },
              ),
            );
          },
        ),
        const SizedBox(height: 12),
        _buildAnimatedCard(state),
      ],
    );
  }

  Widget _buildAnimatedCard(CardLoaded state) {
    return AnimatedBuilder(
      animation: Listenable.merge([_slideController, _scaleController]),
      builder: (context, child) {
        return Transform.scale(scale: _scaleAnimation.value, child: _buildLegacyCard(state));
      },
    );
  }

  Widget _buildLegacyCard(CardLoaded state) {
    final gradient =
        state.card.selectedGradientIndex != null && state.card.selectedGradientIndex! < state.gradientOptions.length
            ? state.gradientOptions[state.card.selectedGradientIndex!]
            : state.gradientOptions.first;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: double.infinity,
          margin: EdgeInsets.only(right: 12.width, left: 12.width, top: 6.height),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 20),
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.only(topLeft: Radius.circular(20), topRight: Radius.circular(20)),
            gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [gradient.colors[0], gradient.colors.last]),
            boxShadow: [BoxShadow(color: gradient.colors[0].withAlpha(77), blurRadius: 20, offset: const Offset(0, 10))],
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [_buildCardHeader(state), 22.kh, _buildCardContent(state)]),
        ),
        _buildCardFooter(state),
      ],
    );
  }

  Widget _buildCardHeader(CardLoaded state) {
    return Text(AppStrings.userArchive.replaceAll("user_name", AppService.userFirstName), style: Theme.of(context).textTheme.bodyMedium!.copyWith(fontSize: 14, fontWeight: FontWeight.bold));
  }

  Widget _buildCardContent(CardLoaded state) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(state.card.subtitle ?? "", style: Theme.of(context).textTheme.bodyMedium!.copyWith(fontSize: 12, fontWeight: FontWeight.normal)),
        const SizedBox(height: 4),
        Text("${state.card.wisdomStreak} Days", style: Theme.of(context).textTheme.bodyMedium!.copyWith(fontSize: 20, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildCardFooter(CardLoaded state) {
    return Container(
      margin: EdgeInsets.only(right: 12.width, left: 12.width, bottom: state.showCustomization ? 4.height : 6.height),
      padding: const EdgeInsets.all(14),
      decoration: const BoxDecoration(color: AppColors.brownColor, borderRadius: BorderRadius.only(bottomLeft: Radius.circular(20), bottomRight: Radius.circular(20))),
      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [_buildCardFooterLeft(state), _buildCardFooterRight(state)]),
    );
  }

  Widget _buildCardFooterLeft(CardLoaded state) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text("Memories captured", style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 10)),
        Text("${state.card.memoriesCaptured}", style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 14, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildCardFooterRight(CardLoaded state) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text("Legacy started", style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 10)),
        Text(state.card.legacyStartDate ?? "", style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 14, fontWeight: FontWeight.bold)),
      ],
    );
  }
}
