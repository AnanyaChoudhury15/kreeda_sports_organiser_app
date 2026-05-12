import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../core/theme.dart';

class ScoreWallScreen extends StatelessWidget {
  const ScoreWallScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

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
          // Leaderboard Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                padding: const EdgeInsets.only(left: 12),
                decoration: const BoxDecoration(
                  border: Border(left: BorderSide(color: AppTheme.primary, width: 4)),
                ),
                child: Text('LEADERBOARD', style: theme.textTheme.displayMedium),
              ),
              Text('SEASON 04', style: theme.textTheme.labelSmall?.copyWith(color: AppTheme.primary)),
            ],
          ),
          const SizedBox(height: 16),
          
          // Leaderboard Cards
          Row(
            children: [
              Expanded(child: _buildLeaderboardCard(theme, 1, 'BENGALURU BULLS', '2,450 PTS', AppTheme.primary)),
              const SizedBox(width: 8),
              Expanded(child: _buildLeaderboardCard(theme, 2, 'MYSORE WARRIORS', '2,120 PTS', AppTheme.secondary)),
              const SizedBox(width: 8),
              Expanded(child: _buildLeaderboardCard(theme, 3, 'HUBLI TIGERS', '1,980 PTS', AppTheme.onBackground)),
            ],
          ),
          const SizedBox(height: 32),

          // Match Results Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.only(left: 12),
                decoration: const BoxDecoration(
                  border: Border(left: BorderSide(color: AppTheme.secondary, width: 4)),
                ),
                child: Text('MATCH RESULTS', style: theme.textTheme.displayMedium),
              ),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    color: AppTheme.primary,
                    child: Text('LATEST', style: theme.textTheme.labelSmall?.copyWith(color: AppTheme.onPrimary)),
                  ),
                  const SizedBox(width: 4),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    color: AppTheme.surfaceVariant,
                    child: Text('HISTORY', style: theme.textTheme.labelSmall?.copyWith(color: AppTheme.onSurface)),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          
          // Result Cards
          _buildResultCard(
            theme,
            'sports_cricket',
            'District Semi-Final',
            'TODAY, 14:30',
            'MANGALORE PIRATES',
            '156/3',
            'DHARWAD DRAGONS',
            '152/9',
            'PIRATES WIN BY 7 WICKETS',
            true, // win for team 1
          ),
          const SizedBox(height: 16),
          _buildResultCard(
            theme,
            'sports_kabaddi',
            'Local Scrimmage',
            'YESTERDAY',
            'KOLAR KINGS',
            '34',
            'UDUPI TITANS',
            '42',
            'TITANS DOMINATED',
            false, // win for team 2
          ),
          const SizedBox(height: 16),
          _buildResultCard(
            theme,
            'sports_soccer',
            'Community Cup',
            '2 DAYS AGO',
            'SHIMOGA STARS',
            '3',
            'BELAGAVI JETS',
            '1',
            'CLEAN VICTORY',
            true, // win for team 1
          ),
          const SizedBox(height: 32),
          
          // Stats Grid
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: const Color(0xFFa40217), // secondary-container
                    border: Border.all(color: AppTheme.onBackground, width: 2),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('TOTAL MATCHES', style: theme.textTheme.labelSmall?.copyWith(color: AppTheme.onSecondary)),
                      Text('128', style: theme.textTheme.displayLarge?.copyWith(color: AppTheme.onSecondary)),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: AppTheme.primary,
                    border: Border.all(color: AppTheme.onBackground, width: 2),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('ACTIVE PLAYERS', style: theme.textTheme.labelSmall?.copyWith(color: AppTheme.onPrimary)),
                      Text('852', style: theme.textTheme.displayLarge?.copyWith(color: AppTheme.onPrimary)),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 80),
        ],
      ),
      bottomNavigationBar: _buildBottomNav(context, theme, 2),
    );
  }

  Widget _buildLeaderboardCard(ThemeData theme, int rank, String name, String points, Color color) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainer,
        border: Border.all(color: AppTheme.onBackground, width: 2),
      ),
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          Positioned(
            top: 0,
            right: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
              color: color,
              child: Text('#$rank', style: theme.textTheme.displaySmall?.copyWith(color: color == AppTheme.onBackground ? AppTheme.surface : AppTheme.onPrimary, fontSize: 16)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 24, bottom: 16, left: 8, right: 8),
            child: Column(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: color, width: 2),
                    color: AppTheme.surfaceVariant,
                  ),
                  child: const Icon(Icons.group, size: 24),
                ),
                const SizedBox(height: 8),
                Text(
                  name,
                  style: theme.textTheme.labelSmall,
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  points,
                  style: theme.textTheme.displaySmall?.copyWith(color: color, fontSize: 16),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResultCard(ThemeData theme, String iconType, String matchType, String time, String team1, String score1, String team2, String score2, String message, bool team1Won) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainerLowest, // surface-container-low roughly
        border: Border.all(color: AppTheme.onBackground, width: 2),
      ),
      child: Column(
        children: [
          // Header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: const BoxDecoration(
              color: AppTheme.surfaceVariant,
              border: Border(bottom: BorderSide(color: AppTheme.onBackground, width: 2)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(_getIconData(iconType), color: AppTheme.primary, size: 20),
                    const SizedBox(width: 8),
                    Text(matchType.toUpperCase(), style: theme.textTheme.labelSmall),
                  ],
                ),
                Text(time, style: theme.textTheme.labelSmall?.copyWith(color: AppTheme.onSurfaceVariant)),
              ],
            ),
          ),
          // Body
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Text(
                        team1,
                        style: theme.textTheme.displaySmall?.copyWith(
                          fontSize: 18,
                          color: team1Won ? AppTheme.onBackground : AppTheme.onSurfaceVariant,
                        ),
                        textAlign: TextAlign.right,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Text(
                      score1,
                      style: TextStyle(
                        fontFamily: 'Lexend',
                        fontWeight: FontWeight.w800,
                        fontSize: 24,
                        color: team1Won ? AppTheme.primary : AppTheme.onSurfaceVariant,
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: Text('VS', style: theme.textTheme.displaySmall?.copyWith(fontSize: 16, color: AppTheme.surfaceVariant)),
                    ),
                    Text(
                      score2,
                      style: TextStyle(
                        fontFamily: 'Lexend',
                        fontWeight: FontWeight.w800,
                        fontSize: 24,
                        color: !team1Won ? AppTheme.primary : AppTheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Text(
                        team2,
                        style: theme.textTheme.displaySmall?.copyWith(
                          fontSize: 18,
                          color: !team1Won ? AppTheme.onBackground : AppTheme.onSurfaceVariant,
                        ),
                        textAlign: TextAlign.left,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Container(
                  color: AppTheme.primary,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                  child: Text(
                    message,
                    style: theme.textTheme.labelSmall?.copyWith(color: AppTheme.onPrimary),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  IconData _getIconData(String type) {
    switch (type) {
      case 'sports_cricket':
        return Icons.sports_cricket;
      case 'sports_kabaddi':
        return Icons.sports_kabaddi;
      case 'sports_soccer':
        return Icons.sports_soccer;
      default:
        return Icons.sports;
    }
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
