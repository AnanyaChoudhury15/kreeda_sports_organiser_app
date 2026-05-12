import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:image_picker/image_picker.dart';
import '../core/theme.dart';
import '../state/auth_state.dart';
import '../state/booking_state.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final authState = context.watch<AuthState>();
    final bookingState = context.watch<BookingState>();
    final teamName = authState.teamName ?? 'GUEST TEAM';
    final profileImageUrl = authState.profileImageUrl;
    final bookingHistory = bookingState.getBookingHistory(teamName);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppTheme.background,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: theme.colorScheme.primary),
          onPressed: () => context.pop(),
        ),
        title: Text(
          'TEAM PROFILE',
          style: theme.textTheme.displaySmall?.copyWith(
            color: theme.colorScheme.primary,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24.0),
        children: [
          Center(
            child: Stack(
              children: [
                Container(
                  width: 160,
                  height: 160,
                  decoration: BoxDecoration(
                    color: AppTheme.surfaceContainer,
                    border: Border.all(color: AppTheme.onBackground, width: 4),
                    boxShadow: [
                      BoxShadow(
                        color: theme.colorScheme.primary,
                        offset: const Offset(6, 6),
                      ),
                    ],
                  ),
                  child: profileImageUrl != null && profileImageUrl.startsWith('http')
                      ? Image.network(profileImageUrl, fit: BoxFit.cover)
                      : profileImageUrl != null && profileImageUrl.startsWith('assets')
                          ? Image.asset(profileImageUrl, fit: BoxFit.cover)
                          : const Icon(Icons.group, size: 80, color: AppTheme.onSurfaceVariant),
                ),
                Positioned(
                  bottom: -4,
                  right: -4,
                  child: GestureDetector(
                    onTap: () => _showImagePickerBottomSheet(context),
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.secondary,
                        border: Border.all(color: AppTheme.onBackground, width: 2),
                      ),
                      child: Icon(Icons.edit, color: theme.colorScheme.onSecondary, size: 24),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 48),
          
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppTheme.surfaceContainerLowest,
              border: Border.all(color: AppTheme.onBackground, width: 2),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('TEAM NAME', style: theme.textTheme.labelSmall?.copyWith(color: AppTheme.onSurfaceVariant)),
                    GestureDetector(
                      onTap: () => _showEditNameDialog(context, teamName),
                      child: Text('EDIT', style: theme.textTheme.labelSmall?.copyWith(color: AppTheme.primary)),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(teamName, style: theme.textTheme.displayMedium),
                
                const SizedBox(height: 24),
                const Divider(color: AppTheme.onBackground, thickness: 2),
                const SizedBox(height: 24),
                
                Text('ACCOUNT DETAILS', style: theme.textTheme.labelSmall?.copyWith(color: AppTheme.onSurfaceVariant)),
                const SizedBox(height: 8),
                Text(authState.currentUser?.email ?? 'Not Logged In', style: theme.textTheme.bodyLarge),
              ],
            ),
          ),
          const SizedBox(height: 48),

          Text('BOOKING HISTORY', style: theme.textTheme.labelSmall?.copyWith(color: AppTheme.onSurfaceVariant)),
          const SizedBox(height: 16),
          if (bookingHistory.isEmpty)
            Text('No past bookings found.', style: theme.textTheme.bodyMedium)
          else
            ...bookingHistory.map((booking) => Container(
                  margin: const EdgeInsets.only(bottom: 8),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppTheme.surfaceContainerLowest,
                    border: Border.all(color: AppTheme.onBackground, width: 2),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(booking['date'] as String, style: theme.textTheme.labelSmall),
                          Text(booking['timeRange'] as String, style: theme.textTheme.labelSmall?.copyWith(color: AppTheme.primary)),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(booking['description'] as String, style: theme.textTheme.bodyLarge),
                    ],
                  ),
                )).toList(),
          const SizedBox(height: 48),
          
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () async {
                await authState.logout();
                if (context.mounted) {
                  context.go('/login');
                }
              },
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 20),
                foregroundColor: const Color(0xFFa40217), // A red color for logout
                side: const BorderSide(color: Color(0xFFa40217), width: 2),
              ),
              child: const Text('SIGN OUT'),
            ),
          ),
        ],
      ),
    );
  }

  void _showEditNameDialog(BuildContext context, String currentName) {
    final controller = TextEditingController(text: currentName);
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: AppTheme.surface,
          shape: const RoundedRectangleBorder(
            side: BorderSide(color: AppTheme.onBackground, width: 2),
            borderRadius: BorderRadius.zero,
          ),
          title: Text('EDIT TEAM NAME', style: Theme.of(context).textTheme.displaySmall),
          content: TextField(
            controller: controller,
            decoration: const InputDecoration(labelText: 'NEW NAME'),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('CANCEL'),
            ),
            ElevatedButton(
              onPressed: () {
                if (controller.text.isNotEmpty) {
                  context.read<AuthState>().updateTeamName(controller.text);
                  Navigator.pop(context);
                }
              },
              child: const Text('SAVE'),
            ),
          ],
        );
      },
    );
  }

  void _showImagePickerBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.surface,
      shape: const RoundedRectangleBorder(
        side: BorderSide(color: AppTheme.onBackground, width: 2),
        borderRadius: BorderRadius.zero,
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('CHOOSE PROFILE PICTURE', style: Theme.of(context).textTheme.displaySmall),
              const SizedBox(height: 24),
              ListTile(
                leading: const Icon(Icons.photo_library, color: AppTheme.primary),
                title: const Text('CHOOSE FROM PREDEFINED AVATARS'),
                onTap: () {
                  Navigator.pop(context);
                  _showAvatarSelection(context);
                },
              ),
              const Divider(color: AppTheme.onBackground),
              ListTile(
                leading: const Icon(Icons.upload_file, color: AppTheme.secondary),
                title: const Text('UPLOAD OWN PICTURE'),
                onTap: () async {
                  Navigator.pop(context);
                  final picker = ImagePicker();
                  // We use image picker to get XFile, but since this is a mock up and saving images to firestore requires firebase storage, 
                  // we will just read it as bytes or if it's web, use the URL. 
                  // For a real app, you'd upload to Firebase Storage and get a download URL.
                  // Since we may not have Firebase Storage setup, we will just show a snackbar or use the object URL for web.
                  final XFile? image = await picker.pickImage(source: ImageSource.gallery);
                  if (image != null && context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Firebase Storage not configured. Image will be temporary.')),
                    );
                    context.read<AuthState>().updateProfileImage(image.path); 
                  }
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _showAvatarSelection(BuildContext context) {
    // Some predefined image URLs (unsplash random sports images)
    final avatars = [
      'https://images.unsplash.com/photo-1540747913346-19e32dc3e97e?w=200&fit=crop', // Stadium
      'https://images.unsplash.com/photo-1518605368461-1e12dbbfc075?w=200&fit=crop', // Runners/sports
      'https://images.unsplash.com/photo-1612872087720-bb876e2e67d1?w=200&fit=crop', // Volleyball
      'https://images.unsplash.com/photo-1579952363873-27f3bade9f55?w=200&fit=crop', // Football
    ];

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: AppTheme.surface,
          shape: const RoundedRectangleBorder(
            side: BorderSide(color: AppTheme.onBackground, width: 2),
            borderRadius: BorderRadius.zero,
          ),
          title: Text('SELECT AVATAR', style: Theme.of(context).textTheme.displaySmall),
          content: SizedBox(
            width: double.maxFinite,
            child: GridView.builder(
              shrinkWrap: true,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              itemCount: avatars.length,
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: () {
                    context.read<AuthState>().updateProfileImage(avatars[index]);
                    Navigator.pop(context);
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: AppTheme.onBackground, width: 2),
                      image: DecorationImage(
                        image: NetworkImage(avatars[index]),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('CANCEL'),
            ),
          ],
        );
      },
    );
  }
}
