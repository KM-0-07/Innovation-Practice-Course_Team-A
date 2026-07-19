import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets/error_snackbar.dart';
import '../../../core/widgets/responsive_scaffold.dart';
import 'recipe_image_view_model.dart';

class RecipeImageScreen extends ConsumerStatefulWidget {
  const RecipeImageScreen({super.key});

  @override
  ConsumerState<RecipeImageScreen> createState() => _RecipeImageScreenState();
}

class _RecipeImageScreenState extends ConsumerState<RecipeImageScreen> {
  final _recipeController = TextEditingController();

  @override
  void dispose() {
    _recipeController.dispose();
    super.dispose();
  }

  void _generate() {
    final recipeText = _recipeController.text.trim();
    if (recipeText.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('レシピ本文を入力してください')),
      );
      return;
    }
    ref.read(recipeImageViewModelProvider.notifier).generate(recipeText);
  }

  @override
  Widget build(BuildContext context) {
    final imageState = ref.watch(recipeImageViewModelProvider);
    ref.listenAsyncErrors(context, recipeImageViewModelProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('レシピ画像生成')),
      body: ContentConstraint(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text('レシピ文章から完成イメージを生成します',
                style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 16),
            TextField(
              controller: _recipeController,
              decoration: const InputDecoration(
                labelText: 'レシピ本文',
                hintText: '献立プランナーで作成したレシピを貼り付けてください',
                alignLabelWithHint: true,
              ),
              maxLines: 8,
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: imageState.isLoading ? null : _generate,
              icon: const Icon(Icons.image),
              label: Text(imageState.isLoading ? '生成中…' : '完成画像を生成'),
            ),
            const SizedBox(height: 24),
            _ImageResult(imageState: imageState),
          ],
        ),
      ),
    );
  }
}

class _ImageResult extends StatelessWidget {
  const _ImageResult({required this.imageState});

  final AsyncValue<Uint8List?> imageState;

  @override
  Widget build(BuildContext context) {
    return switch (imageState) {
      AsyncValue(isLoading: true) => const Center(
          child: Padding(
            padding: EdgeInsets.all(32),
            child: Column(
              children: [
                CircularProgressIndicator(),
                SizedBox(height: 12),
                Text('画像を生成しています(1分ほどかかることがあります)'),
              ],
            ),
          ),
        ),
      AsyncValue(value: final Uint8List bytes) => Card(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.memory(bytes, fit: BoxFit.contain),
          ),
        ),
      // Initial state or error (error details are shown via SnackBar).
      _ => Center(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Text(
              'まだ画像がありません',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ),
    };
  }
}
