import 'package:flutter/material.dart';
import '../../theme/verse_palette.dart';

/// System Usability Scale (SUS) questionnaire tool for research evaluation.
class UsabilitySurveyPage extends StatefulWidget {
  const UsabilitySurveyPage({super.key});

  @override
  State<UsabilitySurveyPage> createState() => _UsabilitySurveyPageState();
}

class _UsabilitySurveyPageState extends State<UsabilitySurveyPage> {
  static const _questions = [
    '1. I think that I would like to use ByteQuest Zambia frequently.',
    '2. I found the app unnecessarily complex.',
    '3. I thought the app was easy to use.',
    '4. I think that I would need technical support to use this app.',
    '5. I found the various functions in this app were well integrated.',
    '6. I thought there was too much inconsistency in this app.',
    '7. I would imagine that most learners would learn to use this app very quickly.',
    '8. I found the app very cumbersome or awkward to use.',
    '9. I felt very confident using the ByteQuest app.',
    '10. I needed to learn a lot of things before I could get going with this app.',
  ];

  // 1 to 5 scale for each question (default 3 = neutral)
  final List<int> _responses = List.filled(10, 3);
  double? _calculatedSusScore;

  void _calculateScore() {
    double sum = 0;
    for (int i = 0; i < 10; i++) {
      final value = _responses[i];
      if (i % 2 == 0) {
        // Odd numbered questions (1, 3, 5, 7, 9) -> response - 1
        sum += (value - 1);
      } else {
        // Even numbered questions (2, 4, 6, 8, 10) -> 5 - response
        sum += (5 - value);
      }
    }
    setState(() {
      _calculatedSusScore = sum * 2.5;
    });
  }

  String _susGrade(double score) {
    if (score >= 80.3) return 'Grade A (Excellent Usability)';
    if (score >= 68.0) return 'Grade B (Good / Above Average Usability)';
    if (score >= 51.0) return 'Grade C (Ok / Average Usability)';
    return 'Grade D/F (Needs Usability Improvements)';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: VersePalette.midnight,
      appBar: AppBar(
        title: const Text('Usability Evaluation (SUS)'),
        backgroundColor: VersePalette.midnight,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: VersePalette.panel,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: VersePalette.cyan.withValues(alpha: 0.5)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'System Usability Scale (SUS) Evaluation',
                    style: TextStyle(
                      color: VersePalette.ink,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Rate each statement on a scale of 1 (Strongly Disagree) to 5 (Strongly Agree). This tool generates empirical SUS usability metrics for your Final Year Project dissertation report.',
                    style: TextStyle(
                      color: VersePalette.mutedInk,
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            for (int index = 0; index < _questions.length; index++) ...[
              Container(
                padding: const EdgeInsets.all(12),
                margin: const EdgeInsets.only(bottom: 12),
                decoration: BoxDecoration(
                  color: VersePalette.panel,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: VersePalette.violet.withValues(alpha: 0.3),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _questions[index],
                      style: const TextStyle(
                        color: VersePalette.ink,
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Strongly\nDisagree (1)',
                            style: TextStyle(color: VersePalette.mutedInk, fontSize: 10)),
                        Row(
                          children: List.generate(5, (sIndex) {
                            final val = sIndex + 1;
                            final isSelected = _responses[index] == val;
                            return ChoiceChip(
                              label: Text('$val'),
                              selected: isSelected,
                              selectedColor: VersePalette.cyan,
                              backgroundColor: VersePalette.navy,
                              labelStyle: TextStyle(
                                color: isSelected
                                    ? VersePalette.midnight
                                    : VersePalette.ink,
                                fontWeight: FontWeight.bold,
                              ),
                              onSelected: (selected) {
                                if (selected) {
                                  setState(() => _responses[index] = val);
                                }
                              },
                            );
                          }),
                        ),
                        const Text('Strongly\nAgree (5)',
                            textAlign: TextAlign.right,
                            style: TextStyle(color: VersePalette.mutedInk, fontSize: 10)),
                      ],
                    ),
                  ],
                ),
              ),
            ],

            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton.icon(
                onPressed: _calculateScore,
                icon: const Icon(Icons.analytics_outlined),
                label: const Text('Calculate Usability Score (SUS)'),
              ),
            ),

            if (_calculatedSusScore != null) ...[
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: VersePalette.panelHighlight,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: VersePalette.gold),
                ),
                child: Column(
                  children: [
                    const Text(
                      'SUS Score Result',
                      style: TextStyle(
                        color: VersePalette.ink,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${_calculatedSusScore!.toStringAsFixed(1)} / 100',
                      style: const TextStyle(
                        color: VersePalette.gold,
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _susGrade(_calculatedSusScore!),
                      style: const TextStyle(
                        color: VersePalette.success,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
