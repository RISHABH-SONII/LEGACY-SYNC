import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:legacy_sync/core/components/comman_components/app_button.dart';
import 'package:legacy_sync/core/components/comman_components/bg_image_stack.dart';
import 'package:legacy_sync/core/components/comman_components/gradient_divider_text.dart';
import 'package:legacy_sync/core/extension/extension.dart';
import 'package:legacy_sync/core/images/images.dart';
import 'package:legacy_sync/core/utils/shared_preferences.dart';
import 'package:legacy_sync/features/favorite_memories/presentation/bloc/favorite_memories_bloc/favorite_memories_cubit.dart';
import 'package:legacy_sync/features/favorite_memories/presentation/bloc/favorite_memories_state/favorite_memories_state.dart';

class FavoriteMemories extends StatefulWidget {
  const FavoriteMemories({super.key});

  @override
  State<FavoriteMemories> createState() => _FavoriteMemoriesState();
}

class _FavoriteMemoriesState extends State<FavoriteMemories> {
  @override
  void initState() {
    super.initState();
    _initializeData();
  }

  void _initializeData() async {
    final userID = await AppPreference().getInt(key: AppPreference.KEY_USER_ID);
    context.read<FavoriteMemoriesCubit>().loadQuestion(userID: userID);
  }

  @override
  Widget build(BuildContext context) {
    return BgImageStack(
      imagePath: Images.splash_bg_image,
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: BlocBuilder<FavoriteMemoriesCubit, FavoriteMemoriesState>(
          builder: (context, state) {
            if (state.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }

            if (state.errorMessage != null) {
              return Center(
                child: Text(
                  state.errorMessage!,
                  style: const TextStyle(color: Colors.red),
                ),
              );
            }

            if (state.favoriteQuestions.isEmpty) {
              return const Center(child: Text("No favorite questions found."));
            }

            return SingleChildScrollView(
              physics: const ClampingScrollPhysics(),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _buildBgStackImageAndOptions(),
                  Padding(
                    padding: EdgeInsets.all(16),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        GradientDividerText(
                          text: "Childhood & Early Foundations",
                        ),
                        SizedBox(height: 20),
                        ListView.builder(
                          itemCount: state.favoriteQuestions.length,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemBuilder: (context, index) {
                            final question = state.favoriteQuestions[index];
                            return Card(
                              elevation: 2,
                              margin: const EdgeInsets.symmetric(vertical: 8),
                              child: ListTile(
                                title: Text(
                                  question.questionTitle ?? "Untitled Question",
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                subtitle: Text(
                                  question.moduleTitle ?? "No Module",
                                  style: const TextStyle(color: Colors.grey),
                                ),
                                trailing: IconButton(
                                  icon: const Icon(
                                    Icons.favorite,
                                    color: Colors.red,
                                  ),
                                  onPressed: () {
                                    // You can add a "remove favorite" action here later
                                  },
                                ),
                              ),
                            );
                          },
                        ),
                        GradientDividerText(
                          text: "Young Adulthood & New Beginnings",
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildBgStackImageAndOptions() {
    return Container(
      color: Colors.transparent,
      height: 26.8.height,
      width: double.infinity,
      child: Stack(
        children: [
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SizedBox(
                height: 25.height,
                child: Image.asset(
                  Images.bg_favorite_memories,
                  height: 25.height, // match parent height
                  width: double.infinity,
                  fit: BoxFit.fill,
                ),
              ),
            ],
          ),
          Positioned(
            top: 60,
            left: 16,
            child: Row(
              children: [
                AppButton(
                  child: const Icon(
                    Icons.arrow_back_ios_rounded,
                    color: Colors.black,
                  ),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                ),
                const SizedBox(width: 10),
                Text(
                  "Favorite Memories",
                  style: Theme.of(
                    context,
                  ).textTheme.bodyLarge!.copyWith(color: Colors.black),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
