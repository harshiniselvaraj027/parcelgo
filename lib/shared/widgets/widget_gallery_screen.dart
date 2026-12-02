import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import 'app_button.dart';
import 'app_text_field.dart';
import 'loading_overlay.dart';
import 'progress_stepper.dart';
import 'search_bar_field.dart';
import 'status_badge.dart';

class WidgetGalleryScreen extends StatefulWidget {
  const WidgetGalleryScreen({super.key});

  @override
  State<WidgetGalleryScreen> createState() => _WidgetGalleryScreenState();
}

class _WidgetGalleryScreenState extends State<WidgetGalleryScreen> {
  Future<void> _demoLoader() async {
    LoadingOverlay.show(context, message: 'Signing you in...');
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    LoadingOverlay.hide(context);
  }

  Widget _section(String title) => Padding(
        padding: const EdgeInsets.only(top: 28, bottom: 12),
        child: Text(
          title,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w800,
            color: AppColors.textSecondary,
          ),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Widget gallery')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 40),
        children: [
          _section('BUTTONS'),
          AppButton(label: 'Log In', onPressed: () {}),
          const SizedBox(height: 12),
          AppButton(
            label: 'Done',
            style: AppButtonStyle.dark,
            onPressed: () {},
          ),
          const SizedBox(height: 12),
          AppButton(
            label: 'Google',
            style: AppButtonStyle.outlined,
            leading: const Icon(Icons.g_mobiledata, size: 28),
            onPressed: () {},
          ),
          const SizedBox(height: 12),
          AppButton(
            label: 'Continue',
            trailing: const Icon(Icons.arrow_forward,
                size: 18, color: Colors.white),
            onPressed: () {},
          ),
          const SizedBox(height: 12),
          const AppButton(label: 'Disabled', onPressed: null),
          const SizedBox(height: 12),
          AppButton(label: 'Loading', isLoading: true, onPressed: () {}),
          const SizedBox(height: 12),
          AppButton(label: 'Show full-screen loader', onPressed: _demoLoader),

          _section('TEXT FIELDS'),
          const AppTextField(
            hint: 'Email or Phone',
            prefixIcon: Icons.mail_outline,
          ),
          const SizedBox(height: 12),
          const AppTextField(
            hint: 'Password',
            prefixIcon: Icons.lock_outline,
            isPassword: true,
          ),

          _section('SEARCH BAR'),
          const SearchBarField(),

          _section('STATUS BADGES'),
          const Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              StatusBadge(label: 'In Transit', type: BadgeType.transit),
              StatusBadge(label: 'On Process', type: BadgeType.process),
              StatusBadge(label: 'Delivered', type: BadgeType.delivered),
              StatusBadge(label: 'Live', type: BadgeType.live),
            ],
          ),

          _section('PROGRESS STEPPER'),
          const ProgressStepper(current: 0),
          const SizedBox(height: 16),
          const ProgressStepper(current: 1),
          const SizedBox(height: 16),
          const ProgressStepper(current: 2),
          const SizedBox(height: 16),
          const ProgressStepper(current: 4), // all delivered
        ],
      ),
    );
  }
}