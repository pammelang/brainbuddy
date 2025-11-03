import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/lesson.dart';
import '../services/lesson_service.dart';
import '../providers/app_state_provider.dart';
import '../widgets/lesson_card.dart';
import '../l10n/app_localizations.dart';
import 'lesson_player_screen.dart';

class SubjectScreen extends StatefulWidget {
  final SubjectType subject;

  const SubjectScreen({super.key, required this.subject});

  @override
  State<SubjectScreen> createState() => _SubjectScreenState();
}

class _SubjectScreenState extends State<SubjectScreen> {
  final LessonService _lessonService = LessonService.instance;
  List<Lesson> _lessons = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadLessons();
  }

  Future<void> _loadLessons() async {
    final lessons = await _lessonService.getLessonsBySubject(widget.subject);
    lessons.sort((a, b) => a.level.compareTo(b.level));
    
    setState(() {
      _lessons = lessons;
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final appState = Provider.of<AppStateProvider>(context);
    final theme = Theme.of(context);

    final subjectName = widget.subject == SubjectType.english 
        ? l10n.english 
        : l10n.math;

    return Scaffold(
      appBar: AppBar(
        title: Text(subjectName),
        centerTitle: true,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : SafeArea(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: _lessons.length,
                itemBuilder: (context, index) {
                  final lesson = _lessons[index];
                  final progress = appState.getLessonProgress(lesson.id);
                  final isLocked = lesson.level > 1 && 
                      !appState.isLessonUnlocked(lesson.level);

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (index == 0 || _lessons[index - 1].level != lesson.level)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: Text(
                              '${l10n.level} ${lesson.level}',
                              style: theme.textTheme.titleLarge?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        LessonCard(
                          lesson: lesson,
                          progress: progress,
                          isLocked: isLocked,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => LessonPlayerScreen(
                                  lesson: lesson,
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
    );
  }
}

