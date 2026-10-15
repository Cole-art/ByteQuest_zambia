import 'package:flutter/material.dart';

import '../../../theme/verse_palette.dart';

/// An answer button that shows animated correctness feedback after selection.
class QuizAnswerOption extends StatelessWidget {
  const QuizAnswerOption({
    super.key,
    required this.label,
    required this.questionKey,
    required this.index,
    required this.selected,
    required this.correct,
    required this.enabled,
    required this.onPressed,
  });

  final String label;
  final int questionKey;
  final int index;
  final bool selected;
  final bool correct;
  final bool enabled;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final hasAnswer = !enabled;
    final background = !hasAnswer
        ? VersePalette.panel
        : correct
        ? VersePalette.success
        : selected
        ? VersePalette.error
        : VersePalette.panel;

    return AnimatedScale(
      scale: selected ? (correct ? 1.015 : 0.985) : 1,
      duration: const Duration(milliseconds: 180),
      curve: Curves.easeOutBack,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: background,
            foregroundColor: VersePalette.ink,
            disabledBackgroundColor: background,
            disabledForegroundColor: VersePalette.ink,
            padding: const EdgeInsets.all(16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
              side: BorderSide(
                color: VersePalette.violet.withValues(alpha: 0.45),
              ),
            ),
          ),
          onPressed: enabled ? onPressed : null,
          child: Row(
            children: [
              Expanded(child: Text(label)),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 180),
                child: !hasAnswer
                    ? const SizedBox.shrink()
                    : Icon(
                        correct
                            ? Icons.check_circle
                            : (selected ? Icons.cancel : Icons.circle_outlined),
                        key: ValueKey('$questionKey-$index-$correct-$selected'),
                        color: correct || selected
                            ? VersePalette.ink
                            : VersePalette.mutedInk,
                        size: 20,
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
