import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../core/theme.dart';
import '../state/auth_state.dart';
import '../state/booking_state.dart';

class BookingScreen extends StatelessWidget {
  const BookingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bookingState = context.watch<BookingState>();
    final authState = context.watch<AuthState>();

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
          // Hero Image
          Container(
            height: 240,
            decoration: BoxDecoration(
              border: Border.all(color: AppTheme.onBackground, width: 2),
              boxShadow: [
                BoxShadow(
                  color: theme.colorScheme.primary,
                  offset: const Offset(4, 4),
                )
              ],
            ),
            child: Stack(
              children: [
                Positioned.fill(
                  child: Image.asset(
                    'assets/images/local_ground.png',
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [
                          AppTheme.background.withOpacity(0.9),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 20,
                  left: 20,
                  right: 20,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        color: theme.colorScheme.primary,
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        child: Text(
                          'PREMIUM VENUE',
                          style: theme.textTheme.labelSmall?.copyWith(color: AppTheme.onPrimary),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'THE ARENA TURF',
                        style: theme.textTheme.displaySmall?.copyWith(color: AppTheme.onBackground),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'The pride of the village. Fully floodlit, regulation-sized stadium for night matches and regional tournaments.',
                        style: theme.textTheme.bodyMedium?.copyWith(color: AppTheme.onSurfaceVariant),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),
          
          Text('GROUND CALENDAR', style: theme.textTheme.displaySmall?.copyWith(color: AppTheme.primary)),
          Text('VILLAGE STADIUM • MAIN TURF', style: theme.textTheme.bodyMedium?.copyWith(color: AppTheme.onSurfaceVariant)),
          const SizedBox(height: 16),
          
          // Date Selector
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                ...List.generate(7, (index) {
                  DateTime date = DateTime.now().add(Duration(days: index));
                  return Padding(
                    padding: const EdgeInsets.only(right: 16),
                    child: _buildDateCard(context, theme, bookingState, date),
                  );
                }),
                // Select Date Picker Button
                GestureDetector(
                  onTap: () async {
                    DateTime? picked = await showDatePicker(
                      context: context,
                      initialDate: bookingState.selectedDate,
                      firstDate: DateTime.now(),
                      lastDate: DateTime.now().add(const Duration(days: 365)),
                      builder: (context, child) {
                        return Theme(
                          data: Theme.of(context).copyWith(
                            colorScheme: const ColorScheme.dark(
                              primary: AppTheme.primary,
                              onPrimary: AppTheme.onPrimary,
                              surface: AppTheme.surfaceContainer,
                              onSurface: AppTheme.onBackground,
                            ),
                          ),
                          child: child!,
                        );
                      },
                    );
                    if (picked != null) {
                      bookingState.selectDate(picked);
                    }
                  },
                  child: Container(
                    width: 80,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    decoration: BoxDecoration(
                      color: AppTheme.surfaceContainerHighest,
                      border: Border.all(color: AppTheme.onBackground, width: 2),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.calendar_today, color: AppTheme.onBackground),
                        const SizedBox(height: 8),
                        Text('SELECT', style: theme.textTheme.labelSmall?.copyWith(color: AppTheme.onBackground)),
                        Text('DATE', style: theme.textTheme.labelSmall?.copyWith(color: AppTheme.onBackground)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          
          // Slots List
          ...bookingState.slots.asMap().entries.map((entry) {
            int index = entry.key;
            TimeSlot slot = entry.value;
            return _buildSlotCard(context, theme, slot, index, authState.teamName ?? 'GUEST TEAM');
          }).toList(),
          
          const SizedBox(height: 80), // Padding for bottom nav
        ],
      ),
      bottomNavigationBar: _buildBottomNav(context, theme, 0),
    );
  }

  Widget _buildDateCard(BuildContext context, ThemeData theme, BookingState state, DateTime date) {
    bool isSelected = state.selectedDate.year == date.year &&
        state.selectedDate.month == date.month &&
        state.selectedDate.day == date.day;
    
    String month = DateFormat('MMM').format(date).toUpperCase();
    String dayNumber = DateFormat('dd').format(date);
    String dayName = DateFormat('EEE').format(date).toUpperCase();

    // Check if it's today
    DateTime now = DateTime.now();
    if (now.year == date.year && now.month == date.month && now.day == date.day) {
      dayName = 'TODAY';
    }

    return GestureDetector(
      onTap: () => state.selectDate(date),
      child: Container(
        width: 80,
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: isSelected ? theme.colorScheme.primary : AppTheme.surfaceContainer,
          border: Border.all(color: AppTheme.onBackground, width: 2),
          boxShadow: isSelected
              ? [BoxShadow(color: theme.colorScheme.primary, offset: const Offset(4, 4))]
              : [],
        ),
        child: Column(
          children: [
            Text(month, style: theme.textTheme.labelSmall?.copyWith(color: isSelected ? AppTheme.onPrimary : AppTheme.onBackground)),
            Text(dayNumber, style: theme.textTheme.displaySmall?.copyWith(color: isSelected ? AppTheme.onPrimary : AppTheme.onBackground)),
            Text(dayName, style: theme.textTheme.labelSmall?.copyWith(color: isSelected ? AppTheme.onPrimary : AppTheme.onBackground)),
          ],
        ),
      ),
    );
  }

  Widget _buildSlotCard(BuildContext context, ThemeData theme, TimeSlot slot, int index, String currentTeamName) {
    final bool isBooked = slot.isBooked;
    final Color headerColor = isBooked ? const Color(0xFFa40217) : theme.colorScheme.primary;
    final Color headerTextColor = isBooked ? AppTheme.onBackground : AppTheme.onPrimary;
    
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: AppTheme.surfaceContainer,
        border: Border.all(color: AppTheme.onBackground, width: 2),
      ),
      child: Column(
        children: [
          // Header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: headerColor,
              border: const Border(bottom: BorderSide(color: AppTheme.onBackground, width: 2)),
            ),
            child: Text(
              slot.timeRange,
              style: theme.textTheme.labelSmall?.copyWith(color: headerTextColor),
            ),
          ),
          // Body
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isBooked ? slot.bookedBy!.toUpperCase() : 'AVAILABLE',
                      style: theme.textTheme.displaySmall?.copyWith(
                        color: isBooked ? theme.colorScheme.secondary : theme.colorScheme.primary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      isBooked ? slot.description! : 'OPEN FOR BOOKING',
                      style: theme.textTheme.labelSmall?.copyWith(color: AppTheme.onSurfaceVariant),
                    ),
                  ],
                ),
                if (isBooked)
                  GestureDetector(
                    onTap: () {
                      _showReleaseDialog(context, index);
                    },
                    child: Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: theme.colorScheme.secondary,
                        border: Border.all(color: AppTheme.onBackground, width: 2),
                        boxShadow: [
                          BoxShadow(color: theme.colorScheme.secondary, offset: const Offset(4, 4))
                        ],
                      ),
                      child: Icon(Icons.lock, color: theme.colorScheme.onSecondary),
                    ),
                  )
                else
                  GestureDetector(
                    onTap: () {
                      _showBookingDialog(context, index, currentTeamName);
                    },
                    child: Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primary,
                        border: Border.all(color: AppTheme.onBackground, width: 2),
                        boxShadow: [
                          BoxShadow(color: theme.colorScheme.primary, offset: const Offset(4, 4))
                        ],
                      ),
                      child: Icon(Icons.add, color: theme.colorScheme.onPrimary),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showBookingDialog(BuildContext context, int slotIndex, String initialTeamName) {
    final TextEditingController teamController = TextEditingController(text: initialTeamName);
    final TextEditingController descController = TextEditingController(text: "PRACTICE SESSION");
    
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: AppTheme.surface,
          shape: const RoundedRectangleBorder(
            side: BorderSide(color: AppTheme.onBackground, width: 2),
            borderRadius: BorderRadius.zero,
          ),
          title: Text('BOOK SLOT', style: Theme.of(context).textTheme.displaySmall),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: teamController,
                decoration: const InputDecoration(labelText: 'TEAM NAME'),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: descController,
                decoration: const InputDecoration(labelText: 'DESCRIPTION / ACTIVITY'),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('CANCEL'),
            ),
            ElevatedButton(
              onPressed: () {
                if (teamController.text.isNotEmpty && descController.text.isNotEmpty) {
                  context.read<BookingState>().bookSlot(slotIndex, teamController.text, descController.text.toUpperCase());
                  Navigator.pop(context);
                }
              },
              child: const Text('CONFIRM'),
            ),
          ],
        );
      },
    );
  }

  void _showReleaseDialog(BuildContext context, int slotIndex) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: AppTheme.surface,
          shape: const RoundedRectangleBorder(
            side: BorderSide(color: AppTheme.onBackground, width: 2),
            borderRadius: BorderRadius.zero,
          ),
          title: Text('RELEASE SLOT?', style: Theme.of(context).textTheme.displaySmall?.copyWith(color: AppTheme.secondary)),
          content: const Text('Do you want to release this slot and make it available again?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('CANCEL'),
            ),
            ElevatedButton(
              onPressed: () {
                context.read<BookingState>().releaseSlot(slotIndex);
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(backgroundColor: AppTheme.secondary, foregroundColor: AppTheme.onSecondary),
              child: const Text('RELEASE'),
            ),
          ],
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
