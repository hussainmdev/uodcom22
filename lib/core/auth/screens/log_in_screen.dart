import 'package:flutter/material.dart';
import 'package:students_grades_platform/core/config/widgets/base_screen.dart';
import 'package:students_grades_platform/core/auth/data/validator.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:students_grades_platform/core/auth/providers/auth_controller.dart';
import 'package:students_grades_platform/core/extensions/context_l10n.dart';
import 'package:students_grades_platform/core/theme/app_spacing.dart';

class LogInScreen extends ConsumerStatefulWidget {
  const LogInScreen({super.key});

  @override
  ConsumerState<LogInScreen> createState() => _LogInScreenState();
}

class _LogInScreenState extends ConsumerState<LogInScreen> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _emailController;
  late TextEditingController _passwordController;
  bool _isPasswordVisible = false;

  @override
  void initState() {
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<AsyncValue>(authControllerProvider, (previous, next) {
      if (next.hasError && !next.isLoading) {
        final errorMessage = next.error.toString();

        ScaffoldMessenger.of(context).clearSnackBars();
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(errorMessage)));
      }
    });

    final authState = ref.watch(authControllerProvider);
    final isLoggingIn = authState.isLoading;
    void onLoginPressed() {
      if (!_formKey.currentState!.validate()) {
        return;
      }
      final email = _emailController.text.trim();
      final password = _passwordController.text;
      ref.read(authControllerProvider.notifier).login(email, password);
    }

    return BaseScreen(
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: .stretch,
          children: [
            Text(
              context.l10n.appTitle,
              textAlign: .center,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: AppSpacing.xxxlarge),
            Column(
              children: [
                TextFormField(
                  controller: _emailController,
                  textDirection: .ltr,
                  autovalidateMode: .onUserInteractionIfError,
                  validator: Validator(l10n: context.l10n).validateEmail,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    prefixIcon: Icon(Icons.email),
                    labelText: context.l10n.emailLabel,
                    hintText: context.l10n.emailHint,
                  ),
                ),
                const SizedBox(height: AppSpacing.xxxlarge),
                TextFormField(
                  controller: _passwordController,
                  textDirection: .ltr,
                  autovalidateMode: .onUserInteractionIfError,
                  validator: Validator(l10n: context.l10n).validatePassword,
                  obscureText: !_isPasswordVisible,
                  decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                    prefixIcon: Icon(Icons.lock),
                    suffixIcon: IconButton(
                      onPressed: () {
                        setState(() {
                          _isPasswordVisible = !_isPasswordVisible;
                        });
                      },
                      icon: _isPasswordVisible
                          ? Icon(Icons.visibility_off)
                          : Icon(Icons.visibility),
                    ),
                    labelText: context.l10n.passwordLabel,
                    hintText: context.l10n.passwordHint,
                  ),
                ),
              ],
            ),

            const SizedBox(height: AppSpacing.xxxlarge),
            ElevatedButton(
              onPressed: isLoggingIn ? null : onLoginPressed,
              style: ElevatedButton.styleFrom(maximumSize: Size(200, 50)),
              child: isLoggingIn
                  ? SizedBox(
                      width: 20,
                      height: 20,
                      child: Center(child: CircularProgressIndicator()),
                    )
                  : Text(context.l10n.loginButton),
            ),
          ],
        ),
      ),
    );
  }
}
