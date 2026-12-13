import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/widgets/wonder_image.dart';
import 'challenge_model.dart';

class ChallengeScreen extends StatelessWidget {
  const ChallengeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => ChallengeModel(),
      child: const _ChallengeView(),
    );
  }
}

class _ChallengeView extends StatelessWidget {
  const _ChallengeView();

  @override
  Widget build(BuildContext context) {
    final model = context.watch<ChallengeModel>();

    return Scaffold(
      appBar: AppBar(title: const Text('World Challenge')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 700),
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: model.finished
                  ? [_result(context, model)]
                  : [
                      _progress(context, model),
                      const SizedBox(height: 24),
                      _photo(model),
                      const SizedBox(height: 24),
                      Text(
                        'Where in the world?',
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Look closely. Trust your curiosity. Choose a country.',
                      ),
                      const SizedBox(height: 20),
                      ...model.current.options.map(
                        (option) => _option(context, model, option),
                      ),
                      if (model.selectedAnswer != null)
                        _feedback(context, model),
                    ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _progress(BuildContext context, ChallengeModel model) {
    return Column(
      children: [
        Row(
          children: [
            Text(
              'QUESTION ${model.questionNumber} OF ${model.total}',
              style: Theme.of(context).textTheme.labelMedium,
            ),
            const Spacer(),
            const Icon(Icons.star_outline),
            const SizedBox(width: 5),
            Text('Score: ${model.score}'),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: List.generate(model.total, (index) {
            return Expanded(
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                height: 9,
                margin: const EdgeInsets.symmetric(horizontal: 3),
                decoration: BoxDecoration(
                  color: index < model.questionNumber
                      ? const Color(0xFFC69B49)
                      : Theme.of(context).colorScheme.primaryContainer,
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            );
          }),
        ),
      ],
    );
  }

  Widget _photo(ChallengeModel model) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(26),
      child: SizedBox(
        height: 230,
        width: double.infinity,
        child: ExcludeSemantics(
          child: WonderImage(title: model.current.place.title, url: null),
        ),
      ),
    );
  }

  Widget _option(BuildContext context, ChallengeModel model, String option) {
    final answered = model.selectedAnswer != null;
    final correct = option == model.current.correctAnswer;
    final selected = option == model.selectedAnswer;
    final scheme = Theme.of(context).colorScheme;

    final Color background;

    if (answered && correct) {
      background = scheme.primaryContainer;
    } else if (answered && selected) {
      background = scheme.errorContainer;
    } else {
      background = scheme.surface;
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Card(
        color: background,
        margin: EdgeInsets.zero,
        child: ListTile(
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 18,
            vertical: 8,
          ),
          onTap: answered ? null : () => model.answer(option),
          leading: CircleAvatar(
            backgroundColor: scheme.primaryContainer,
            child: Text(
              String.fromCharCode(65 + model.current.options.indexOf(option)),
              style: TextStyle(
                color: scheme.onPrimaryContainer,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          title: Text(
            option,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          trailing: Icon(
            answered && correct
                ? Icons.check_circle_outline
                : answered && selected
                ? Icons.cancel_outlined
                : Icons.radio_button_unchecked,
          ),
        ),
      ),
    );
  }

  Widget _feedback(BuildContext context, ChallengeModel model) {
    final correct = model.selectedAnswer == model.current.correctAnswer;

    return Padding(
      padding: const EdgeInsets.only(top: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            correct ? 'Wonderful! You got it.' : 'A new discovery!',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          Text(
            '${model.current.place.title}, '
            '${model.current.correctAnswer}',
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Text(
              model.current.place.description,
              style: const TextStyle(height: 1.6),
            ),
          ),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: model.next,
            child: Text(
              model.questionNumber == model.total
                  ? 'See my result'
                  : 'Next question',
            ),
          ),
        ],
      ),
    );
  }

  Widget _result(BuildContext context, ChallengeModel model) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: const Color(0xFF294B38),
            borderRadius: BorderRadius.circular(28),
          ),
          child: Column(
            children: [
              const Icon(
                Icons.workspace_premium,
                size: 90,
                color: Color(0xFFE5B76B),
              ),
              const SizedBox(height: 20),
              Wrap(
                alignment: WrapAlignment.center,
                children: List.generate(model.total, (index) {
                  return Icon(
                    index < model.score
                        ? Icons.star_rounded
                        : Icons.star_border_rounded,
                    color: const Color(0xFFE5B76B),
                    size: 36,
                  );
                }),
              ),
              const SizedBox(height: 24),
              Text(
                model.resultTitle,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineMedium
                    ?.copyWith(color: Colors.white),
              ),
              const SizedBox(height: 20),
              Text(
                '${model.score} / ${model.total}',
                style: const TextStyle(
                  color: Color(0xFFE5B76B),
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Every discovery makes your world a little bigger.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        FilledButton.icon(
          onPressed: model.start,
          icon: const Icon(Icons.refresh),
          label: const Text('Play again'),
        ),
        const SizedBox(height: 10),
        OutlinedButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('Back to exploring'),
        ),
      ],
    );
  }
}
