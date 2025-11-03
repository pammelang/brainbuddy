import 'package:flutter/material.dart';
import '../models/lesson.dart';
import '../models/user_progress.dart';

class LessonCard extends StatelessWidget {
  final Lesson lesson;
  final UserProgress? progress;
  final bool isLocked;
  final VoidCallback onTap;

  const LessonCard({
    super.key,
    required this.lesson,
    this.progress,
    this.isLocked = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Card(
      elevation: isLocked ? 2 : 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        onTap: isLocked ? null : onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: isLocked
                ? null
                : LinearGradient(
                    colors: lesson.subject == SubjectType.english
                        ? [Colors.blue.shade300, Colors.blue.shade500]
                        : [Colors.green.shade300, Colors.green.shade500],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
            color: isLocked ? Colors.grey.shade300 : null,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      lesson.title,
                      style: theme.textTheme.titleLarge?.copyWith(
                        color: isLocked ? Colors.grey.shade600 : Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  if (isLocked)
                    const Icon(Icons.lock, color: Colors.grey, size: 32)
                  else if (progress?.completed == true)
                    const Icon(Icons.check_circle, color: Colors.white, size: 32),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                lesson.description,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: isLocked ? Colors.grey.shade600 : Colors.white,
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Icon(
                    Icons.star,
                    color: isLocked ? Colors.grey : Colors.amber,
                    size: 20,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    progress != null
                        ? '${progress!.starsEarned}/${lesson.starReward}'
                        : '0/${lesson.starReward}',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: isLocked ? Colors.grey.shade600 : Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Icon(
                    Icons.quiz,
                    color: isLocked ? Colors.grey : Colors.white,
                    size: 20,
                  ),
                  const SizedBox(width: 4),
                  Text(
                    '${lesson.questions.length} questions',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: isLocked ? Colors.grey.shade600 : Colors.white,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

