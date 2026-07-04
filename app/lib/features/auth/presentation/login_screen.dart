import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:ui_kit/ui_kit.dart';

import '../application/auth_controller.dart';

/// First screen of the Auth flow (docs/02-user-flows.md §2). Only Google
/// sign-in is wired in this Phase-0 slice; phone OTP + username selection
/// follow in MVP 1.
class LoginScreen extends HookConsumerWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tokens = Theme.of(context).extension<OSTheme>() ?? OSTheme.dark;
    final isSigningIn = useState(false);
    final errorMessage = useState<String?>(null);

    Future<void> handleGoogleSignIn() async {
      isSigningIn.value = true;
      errorMessage.value = null;
      final result = await ref.read(authControllerProvider.notifier).signInWithGoogle();
      isSigningIn.value = false;
      result.fold(
        onOk: (_) {},
        onErr: (failure) => errorMessage.value = failure.message,
      );
    }

    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(OSSpacing.xl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('ONESPORTS', style: OSTypography.display(tokens.textPrimary)),
              const SizedBox(height: OSSpacing.sm),
              Text(
                'Create, discover, and score any event.',
                style: OSTypography.body(tokens.textSecondary),
              ),
              const SizedBox(height: OSSpacing.xxxl),
              GlassCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text('Welcome back', style: OSTypography.h2(tokens.textPrimary)),
                    const SizedBox(height: OSSpacing.sm),
                    Text(
                      'Sign in to continue.',
                      style: OSTypography.body(tokens.textSecondary),
                    ),
                    const SizedBox(height: OSSpacing.lg),
                    GradientButton(
                      label: 'Continue with Google',
                      isLoading: isSigningIn.value,
                      onPressed: isSigningIn.value ? null : handleGoogleSignIn,
                    ),
                    if (errorMessage.value != null) ...[
                      const SizedBox(height: OSSpacing.sm),
                      Text(
                        errorMessage.value!,
                        style: OSTypography.caption(OSColors.error),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
