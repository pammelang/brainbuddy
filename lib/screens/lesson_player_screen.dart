import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:confetti/confetti.dart';
import '../models/lesson.dart';
import '../models/user_progress.dart';
import '../providers/app_state_provider.dart';
import '../l10n/app_localizations.dart';

class LessonPlayerScreen extends StatefulWidget {
  final Lesson lesson;

  const LessonPlayerScreen({super.key, required this.lesson});

  @override
  State<LessonPlayerScreen> createState() => _LessonPlayerScreenState();
}

class _LessonPlayerScreenState extends State<LessonPlayerScreen> {
  int _currentQuestionIndex = 0;
  int _score = 0;
  int _correctAnswers = 0;
  String? _selectedAnswer;
  bool _showFeedback = false;
  bool _isCorrect = false;
  late ConfettiController _confettiController;

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(duration: const Duration(seconds: 3));
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  void _checkAnswer(String answer) {
    final currentQuestion = widget.lesson.questions[_currentQuestionIndex];
    final isCorrect = answer == currentQuestion.correctAnswer;

    setState(() {
      _selectedAnswer = answer;
      _isCorrect = isCorrect;
      _showFeedback = true;

      if (isCorrect) {
        _score += currentQuestion.points;
        _correctAnswers++;
      }
    });
  }

  void _nextQuestion() {
    if (_currentQuestionIndex < widget.lesson.questions.length - 1) {
      setState(() {
        _currentQuestionIndex++;
        _selectedAnswer = null;
        _showFeedback = false;
      });
    } else {
      _finishLesson();
    }
  }

  void _finishLesson() {
    final totalPoints = widget.lesson.questions.fold<int>(
      0,
      (sum, q) => sum + q.points,
    );
    final percentage = (_score / totalPoints * 100).round();
    final passed = percentage >= widget.lesson.requiredScore;
    final starsEarned = passed
        ? (percentage >= 90 ? widget.lesson.starReward : 
           percentage >= 70 ? widget.lesson.starReward - 1 : 1)
        : 0;

    if (passed) {
      _confettiController.play();
    }

    // Save progress
    final appState = Provider.of<AppStateProvider>(context, listen: false);
    final progress = UserProgress(
      userId: appState.userProfile!.id,
      lessonId: widget.lesson.id,
      score: percentage,
      starsEarned: starsEarned,
      completed: passed,
      lastAttempt: DateTime.now(),
    );
    appState.saveProgress(progress);

    // Show results
    _showResultsDialog(percentage, starsEarned, passed);
  }

  void _showResultsDialog(int score, int stars, bool passed) {
    final l10n = AppLocalizations.of(context);
    
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: Text(
          passed ? l10n.lessonComplete : l10n.tryAgain,
          textAlign: TextAlign.center,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              passed 
                  ? '🎉' 
                  : '💪',
              style: const TextStyle(fontSize: 64),
            ),
            const SizedBox(height: 16),
            Text(
              'Score: $score%',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            if (passed) ...[
              const SizedBox(height: 8),
              Text(
                '${l10n.youEarned} $stars ${l10n.starsEarned}',
                style: const TextStyle(fontSize: 18),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  widget.lesson.starReward,
                  (index) => Icon(
                    Icons.star,
                    color: index < stars ? Colors.amber : Colors.grey,
                    size: 32,
                  ),
                ),
              ),
            ],
          ],
        ),
        actions: [
          if (!passed)
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                setState(() {
                  _currentQuestionIndex = 0;
                  _score = 0;
                  _correctAnswers = 0;
                  _selectedAnswer = null;
                  _showFeedback = false;
                });
              },
              child: Text(l10n.tryAgain),
            ),
          TextButton(
            onPressed: () {
              Navigator.pop(context); // Close dialog
              Navigator.pop(context); // Return to lesson list
            },
            child: Text(l10n.home),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final currentQuestion = widget.lesson.questions[_currentQuestionIndex];
    final progress = (_currentQuestionIndex + 1) / widget.lesson.questions.length;

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.lesson.title),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(4),
          child: LinearProgressIndicator(
            value: progress,
            backgroundColor: Colors.grey.shade300,
            valueColor: AlwaysStoppedAnimation<Color>(
              widget.lesson.subject == SubjectType.english
                  ? Colors.blue
                  : Colors.green,
            ),
          ),
        ),
      ),
      body: Stack(
        children: [
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Question counter and score
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Question ${_currentQuestionIndex + 1}/${widget.lesson.questions.length}',
                        style: theme.textTheme.titleMedium,
                      ),
                      Row(
                        children: [
                          const Icon(Icons.star, color: Colors.amber, size: 20),
                          const SizedBox(width: 4),
                          Text(
                            '$_score pts',
                            style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),

                  // Question
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Text(
                      currentQuestion.question,
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 32),

                  // Options
                  Expanded(
                    child: ListView.builder(
                      itemCount: currentQuestion.options.length,
                      itemBuilder: (context, index) {
                        final option = currentQuestion.options[index];
                        final isSelected = _selectedAnswer == option;
                        final isCorrectOption = option == currentQuestion.correctAnswer;
                        
                        Color? backgroundColor;
                        if (_showFeedback) {
                          if (isSelected && _isCorrect) {
                            backgroundColor = Colors.green.shade100;
                          } else if (isSelected && !_isCorrect) {
                            backgroundColor = Colors.red.shade100;
                          } else if (isCorrectOption && !_isCorrect) {
                            backgroundColor = Colors.green.shade100;
                          }
                        }

                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: ElevatedButton(
                            onPressed: _showFeedback ? null : () => _checkAnswer(option),
                            style: ElevatedButton.styleFrom(
                              padding: const EdgeInsets.all(20),
                              backgroundColor: backgroundColor,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: Text(
                              option,
                              style: const TextStyle(fontSize: 18),
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                  // Feedback and Next Button
                  if (_showFeedback) ...[
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: _isCorrect ? Colors.green.shade100 : Colors.orange.shade100,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            _isCorrect ? Icons.check_circle : Icons.info,
                            color: _isCorrect ? Colors.green : Colors.orange,
                            size: 32,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              _isCorrect ? l10n.correct : l10n.incorrect,
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: _nextQuestion,
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.all(16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: Text(
                        _currentQuestionIndex < widget.lesson.questions.length - 1
                            ? l10n.next
                            : l10n.submit,
                        style: const TextStyle(fontSize: 18),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: _confettiController,
              blastDirectionality: BlastDirectionality.explosive,
              shouldLoop: false,
              colors: const [
                Colors.green,
                Colors.blue,
                Colors.pink,
                Colors.orange,
                Colors.purple,
              ],
            ),
          ),
        ],
      ),
    );
  }
}

