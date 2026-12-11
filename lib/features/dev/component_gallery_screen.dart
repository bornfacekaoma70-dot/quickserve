import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_dimensions.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/utils/validators.dart';
import '../../shared/widgets/app_button.dart';
import '../../shared/widgets/app_text_field.dart';

class ComponentGalleryScreen extends StatefulWidget {
  const ComponentGalleryScreen({super.key});

  @override
  State<ComponentGalleryScreen> createState() => _ComponentGalleryScreenState();
}

class _ComponentGalleryScreenState extends State<ComponentGalleryScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _simulateLoading() async {
    setState(() => _isLoading = true);
    await Future<void>.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    setState(() => _isLoading = false);
  }

  void _validateForm() {
    final isValid = _formKey.currentState!.validate();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(isValid ? 'Form is valid' : 'Please fix the errors above'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Component gallery')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppSpacing.lg),
          children: [
            _Section(
              title: 'Colours',
              child: const Wrap(
                spacing: AppSpacing.md,
                runSpacing: AppSpacing.md,
                children: [
                  _Swatch(name: 'Primary', color: AppColors.primary),
                  _Swatch(name: 'Secondary', color: AppColors.secondary),
                  _Swatch(name: 'Background', color: AppColors.background),
                  _Swatch(name: 'Surface', color: AppColors.surface),
                  _Swatch(name: 'Text', color: AppColors.textPrimary),
                  _Swatch(name: 'Muted', color: AppColors.textMuted),
                  _Swatch(name: 'Success', color: AppColors.success),
                  _Swatch(name: 'Warning', color: AppColors.warning),
                  _Swatch(name: 'Error', color: AppColors.error),
                  _Swatch(name: 'Tint', color: AppColors.primaryTint),
                  _Swatch(name: 'Border', color: AppColors.border),
                ],
              ),
            ),
            _Section(
              title: 'Typography',
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Screen title', style: AppTextStyles.screenTitle),
                  SizedBox(height: AppSpacing.sm),
                  Text('Section title', style: AppTextStyles.sectionTitle),
                  SizedBox(height: AppSpacing.sm),
                  Text('Card title', style: AppTextStyles.cardTitle),
                  SizedBox(height: AppSpacing.sm),
                  Text('Body text for descriptions and paragraphs.',
                      style: AppTextStyles.body),
                  SizedBox(height: AppSpacing.sm),
                  Text('Supporting text in a muted tone.',
                      style: AppTextStyles.supporting),
                  SizedBox(height: AppSpacing.sm),
                  Text('Field label', style: AppTextStyles.label),
                  SizedBox(height: AppSpacing.sm),
                  Text('Metadata: Kabulonga, Lusaka · 2 days ago',
                      style: AppTextStyles.metadata),
                ],
              ),
            ),
            _Section(
              title: 'Buttons',
              child: Column(
                children: [
                  AppButton(label: 'Request service', onPressed: () {}),
                  const SizedBox(height: AppSpacing.sm),
                  AppButton(
                    label: 'Call provider',
                    icon: Icons.call_outlined,
                    variant: AppButtonVariant.outlined,
                    onPressed: () {},
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  AppButton(
                    label: 'Skip',
                    variant: AppButtonVariant.text,
                    onPressed: () {},
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  const AppButton(label: 'Disabled', onPressed: null),
                  const SizedBox(height: AppSpacing.sm),
                  AppButton(
                    label: 'Submit request',
                    isLoading: _isLoading,
                    onPressed: _simulateLoading,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  Row(
                    children: [
                      Expanded(
                        child: AppButton(
                          label: 'Save',
                          variant: AppButtonVariant.outlined,
                          onPressed: () {},
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: AppButton(label: 'Request', onPressed: () {}),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            _Section(
              title: 'Form fields',
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    AppTextField(
                      label: 'Email',
                      hint: 'you@example.com',
                      controller: _emailController,
                      validator: Validators.email,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      prefixIcon: Icons.mail_outline,
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    AppTextField(
                      label: 'Password',
                      hint: 'At least 8 characters',
                      controller: _passwordController,
                      validator: Validators.password,
                      isPassword: true,
                      prefixIcon: Icons.lock_outline,
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    const AppTextField(
                      label: 'Problem description',
                      hint: 'Describe what you need done',
                      maxLines: 4,
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    AppButton(label: 'Validate form', onPressed: _validateForm),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppTextStyles.sectionTitle),
          const SizedBox(height: AppSpacing.md),
          child,
        ],
      ),
    );
  }
}

class _Swatch extends StatelessWidget {
  const _Swatch({required this.name, required this.color});

  final String name;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 96,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 40,
            decoration: BoxDecoration(
              color: color,
              borderRadius: AppRadius.field,
              border: Border.all(color: AppColors.border),
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(name, style: AppTextStyles.metadata),
        ],
      ),
    );
  }
}