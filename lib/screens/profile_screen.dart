import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_state_provider.dart';
import '../l10n/app_localizations.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final appState = Provider.of<AppStateProvider>(context);
    final theme = Theme.of(context);
    final userProfile = appState.userProfile;
    final achievements = appState.achievements;

    if (userProfile == null) {
      return const Center(child: CircularProgressIndicator());
    }

    final completedCount = appState.progressList.where((p) => p.completed).length;
    final unlockedAchievements = achievements.where((a) => a.unlocked).length;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.profile),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              _showLanguageDialog(context, appState);
            },
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Profile Card
              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 50,
                        backgroundColor: Colors.blue.shade200,
                        child: Text(
                          userProfile.name[0].toUpperCase(),
                          style: const TextStyle(
                            fontSize: 48,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        userProfile.name,
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        '${l10n.currentLevel} ${userProfile.currentLevel}',
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),

              // Stats
              Text(
                l10n.progress,
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _StatCard(
                      icon: Icons.star,
                      value: '${userProfile.totalStars}',
                      label: l10n.totalStars,
                      color: Colors.amber,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _StatCard(
                      icon: Icons.check_circle,
                      value: '$completedCount',
                      label: l10n.lessonsCompleted,
                      color: Colors.green,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Achievements
              Text(
                l10n.achievements,
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '$unlockedAchievements/${achievements.length} ${l10n.unlocked}',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: Colors.grey.shade600,
                ),
              ),
              const SizedBox(height: 16),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: achievements.length,
                itemBuilder: (context, index) {
                  final achievement = achievements[index];
                  return Card(
                    elevation: achievement.unlocked ? 2 : 1,
                    color: achievement.unlocked ? null : Colors.grey.shade100,
                    child: ListTile(
                      leading: Text(
                        achievement.iconAsset,
                        style: TextStyle(
                          fontSize: 32,
                          color: achievement.unlocked ? null : Colors.grey,
                        ),
                      ),
                      title: Text(
                        achievement.title,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: achievement.unlocked ? null : Colors.grey,
                        ),
                      ),
                      subtitle: Text(
                        achievement.description,
                        style: TextStyle(
                          color: achievement.unlocked 
                              ? Colors.grey.shade600 
                              : Colors.grey,
                        ),
                      ),
                      trailing: achievement.unlocked
                          ? const Icon(Icons.check_circle, color: Colors.green)
                          : const Icon(Icons.lock, color: Colors.grey),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showLanguageDialog(BuildContext context, AppStateProvider appState) {
    final l10n = AppLocalizations.of(context);
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.language),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _LanguageOption(
              language: 'English',
              code: 'en',
              currentCode: appState.userProfile!.preferredLanguage,
              onTap: () async {
                await appState.updateLanguage('en');
                if (context.mounted) Navigator.pop(context);
              },
            ),
            _LanguageOption(
              language: 'Bahasa Indonesia',
              code: 'id',
              currentCode: appState.userProfile!.preferredLanguage,
              onTap: () async {
                await appState.updateLanguage('id');
                if (context.mounted) Navigator.pop(context);
              },
            ),
            _LanguageOption(
              language: 'ภาษาไทย (Thai)',
              code: 'th',
              currentCode: appState.userProfile!.preferredLanguage,
              onTap: () async {
                await appState.updateLanguage('th');
                if (context.mounted) Navigator.pop(context);
              },
            ),
            _LanguageOption(
              language: 'Tagalog',
              code: 'tl',
              currentCode: appState.userProfile!.preferredLanguage,
              onTap: () async {
                await appState.updateLanguage('tl');
                if (context.mounted) Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  final Color color;

  const _StatCard({
    required this.icon,
    required this.value,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(icon, color: color, size: 32),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey.shade600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LanguageOption extends StatelessWidget {
  final String language;
  final String code;
  final String currentCode;
  final VoidCallback onTap;

  const _LanguageOption({
    required this.language,
    required this.code,
    required this.currentCode,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isSelected = code == currentCode;
    
    return ListTile(
      title: Text(language),
      trailing: isSelected ? const Icon(Icons.check, color: Colors.blue) : null,
      onTap: onTap,
    );
  }
}

