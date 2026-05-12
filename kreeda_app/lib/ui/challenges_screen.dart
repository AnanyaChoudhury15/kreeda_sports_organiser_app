import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../core/theme.dart';
import '../state/challenge_state.dart';
import '../state/auth_state.dart';

class ChallengesScreen extends StatelessWidget {
  const ChallengesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final challengeState = context.watch<ChallengeState>();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.background,
        elevation: 0,
        title: Row(
          children: [
            Icon(Icons.sports_kabaddi, color: theme.colorScheme.primary),
            const SizedBox(width: 8),
            Text(
              'KREEDA-ANKANA',
              style: theme.textTheme.displaySmall?.copyWith(
                color: theme.colorScheme.primary,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.person, color: theme.colorScheme.primary),
            onPressed: () {
              context.push('/profile');
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20.0),
        children: [
          Container(
            padding: const EdgeInsets.only(left: 16),
            decoration: const BoxDecoration(
              border: Border(left: BorderSide(color: AppTheme.primary, width: 4)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('MATCH CHALLENGES', style: theme.textTheme.displayMedium),
                const SizedBox(height: 4),
                Text(
                  'Respond to local rivalries or post your own.',
                  style: theme.textTheme.bodyMedium?.copyWith(color: AppTheme.onSurfaceVariant),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),
          ...challengeState.challenges.map((challenge) => _buildChallengeCard(context, theme, challenge)).toList(),
          const SizedBox(height: 80),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          _showAddChallengeDialog(context);
        },
        backgroundColor: theme.colorScheme.primary,
        shape: const RoundedRectangleBorder(
          side: BorderSide(color: AppTheme.onBackground, width: 4),
          borderRadius: BorderRadius.zero,
        ),
        elevation: 0,
        child: Icon(Icons.add, color: theme.colorScheme.onPrimary, size: 32),
      ),
      bottomNavigationBar: _buildBottomNav(context, theme, 1),
    );
  }

  Widget _buildChallengeCard(BuildContext context, ThemeData theme, Challenge challenge) {
    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        border: Border.all(color: AppTheme.onBackground, width: 2),
      ),
      child: Stack(
        children: [
          Positioned(
            top: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              color: AppTheme.primary,
              child: Text(
                challenge.sport.toUpperCase(),
                style: theme.textTheme.labelSmall?.copyWith(color: AppTheme.onPrimary),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 64,
                      height: 64,
                      decoration: BoxDecoration(
                        border: Border.all(color: AppTheme.onBackground, width: 2),
                        color: AppTheme.surfaceContainer,
                      ),
                      child: challenge.profileImageUrl != null && challenge.profileImageUrl!.startsWith('http')
                          ? Image.network(challenge.profileImageUrl!, fit: BoxFit.cover)
                          : challenge.profileImageUrl != null && challenge.profileImageUrl!.startsWith('assets')
                              ? Image.asset(challenge.profileImageUrl!, fit: BoxFit.cover)
                              : const Icon(Icons.group, size: 32, color: AppTheme.onSurfaceVariant),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(challenge.teamName, style: theme.textTheme.displaySmall),
                          const SizedBox(height: 4),
                          Row(
                            children: [
                              Icon(Icons.calendar_month, size: 16, color: AppTheme.onSurfaceVariant),
                              const SizedBox(width: 4),
                              Expanded(
                                child: Text(
                                  '${challenge.date} • ${challenge.time}',
                                  style: theme.textTheme.labelSmall?.copyWith(color: AppTheme.onSurfaceVariant),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Container(
                  padding: const EdgeInsets.only(left: 16),
                  decoration: const BoxDecoration(
                    border: Border(left: BorderSide(color: Color(0xFF22c55e), width: 2)), // primary-container
                  ),
                  child: Text(
                    '"${challenge.title} - ${challenge.stakes}"',
                    style: theme.textTheme.bodyLarge?.copyWith(fontStyle: FontStyle.italic),
                  ),
                ),
                const SizedBox(height: 24),
                Container(
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(color: theme.colorScheme.primary, offset: const Offset(4, 4))
                    ],
                  ),
                  child: ElevatedButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Challenge Accepted!')),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 24),
                    ),
                    child: const Center(child: Text('REPLY TO CHALLENGE')),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showAddChallengeDialog(BuildContext context) {
    final titleController = TextEditingController();
    final stakesController = TextEditingController();
    final authState = context.read<AuthState>();
    String selectedSport = 'CRICKET';
    DateTime selectedDate = DateTime.now().add(const Duration(days: 1));
    TimeOfDay selectedTime = const TimeOfDay(hour: 16, minute: 0);

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            String dayOfWeek = DateFormat('EEEE').format(selectedDate).toUpperCase();
            String formattedDate = DateFormat('MMM dd, yyyy').format(selectedDate).toUpperCase();
            String formattedTime = selectedTime.format(context);

            return AlertDialog(
              backgroundColor: AppTheme.surface,
              shape: const RoundedRectangleBorder(
                side: BorderSide(color: AppTheme.onBackground, width: 2),
                borderRadius: BorderRadius.zero,
              ),
              title: Text('POST NEW CHALLENGE', style: Theme.of(context).textTheme.displaySmall),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      controller: titleController,
                      decoration: const InputDecoration(labelText: 'CHALLENGE TITLE'),
                    ),
                    const SizedBox(height: 16),
                    DropdownButtonFormField<String>(
                      value: selectedSport,
                      decoration: const InputDecoration(labelText: 'SPORT'),
                      items: ['CRICKET', 'KABADDI', 'KHO-KHO', 'FOOTBALL', 'VOLLEYBALL']
                          .map((sport) => DropdownMenuItem(value: sport, child: Text(sport)))
                          .toList(),
                      onChanged: (val) {
                        if (val != null) setState(() => selectedSport = val);
                      },
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            icon: const Icon(Icons.calendar_today, size: 16),
                            label: Text('$formattedDate ($dayOfWeek)', style: const TextStyle(fontSize: 12)),
                            onPressed: () async {
                              final date = await showDatePicker(
                                context: context,
                                initialDate: selectedDate,
                                firstDate: DateTime.now(),
                                lastDate: DateTime.now().add(const Duration(days: 365)),
                              );
                              if (date != null) setState(() => selectedDate = date);
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            icon: const Icon(Icons.access_time, size: 16),
                            label: Text(formattedTime),
                            onPressed: () async {
                              final time = await showTimePicker(
                                context: context,
                                initialTime: selectedTime,
                              );
                              if (time != null) setState(() => selectedTime = time);
                            },
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: stakesController,
                      decoration: const InputDecoration(labelText: 'STAKES/MESSAGE'),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('CANCEL'),
                ),
                ElevatedButton(
                  onPressed: () {
                    if (titleController.text.isNotEmpty) {
                      context.read<ChallengeState>().addChallenge(
                        Challenge(
                          title: titleController.text,
                          teamName: authState.teamName ?? 'GUEST TEAM',
                          date: '$formattedDate ($dayOfWeek)',
                          time: formattedTime,
                          sport: selectedSport,
                          stakes: stakesController.text,
                          profileImageUrl: authState.profileImageUrl,
                        )
                      );
                      Navigator.pop(context);
                    }
                  },
                  child: const Text('POST'),
                ),
              ],
            );
          }
        );
      },
    );
  }

  Widget _buildBottomNav(BuildContext context, ThemeData theme, int currentIndex) {
    return Container(
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: AppTheme.onBackground, width: 2)),
        color: AppTheme.background,
      ),
      child: SafeArea(
        child: Row(
          children: [
            _buildNavItem(context, theme, Icons.calendar_month, 'BOOKING', 0, currentIndex, '/booking'),
            _buildNavItem(context, theme, Icons.sports_handball, 'CHALLENGES', 1, currentIndex, '/challenges'),
            _buildNavItem(context, theme, Icons.leaderboard, 'SCORES', 2, currentIndex, '/scores'),
          ],
        ),
      ),
    );
  }

  Widget _buildNavItem(BuildContext context, ThemeData theme, IconData icon, String label, int index, int currentIndex, String route) {
    final isSelected = index == currentIndex;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          if (!isSelected) {
            context.go(route);
          }
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? theme.colorScheme.primary : Colors.transparent,
            border: isSelected ? Border.all(color: AppTheme.onBackground, width: 2) : null,
            boxShadow: isSelected ? [BoxShadow(color: theme.colorScheme.primary, offset: const Offset(4, 4))] : [],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, color: isSelected ? AppTheme.onPrimary : AppTheme.onSurfaceVariant),
              const SizedBox(height: 4),
              Text(
                label,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: isSelected ? AppTheme.onPrimary : AppTheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
