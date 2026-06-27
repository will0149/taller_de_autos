import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_symbols_icons/symbols.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_typography.dart';
import '../../../domain/states/auth/auth_state.dart';
import '../../../domain/usecases/auth/rest_auth_uc.dart';
import '../../widgets/pitstop_input.dart';
import 'register_page.dart';

class LoginPage extends ConsumerStatefulWidget {
  static const String routeName = 'login';
  static const String routeLocation = '/login';

  const LoginPage({super.key});

  @override
  ConsumerState<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends ConsumerState<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  bool _obscure = true;
  UserRole _role = UserRole.customer;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    await ref.read(restAuthUCProvider.notifier).login(
          email: _emailCtrl.text.trim(),
          password: _passwordCtrl.text,
          role: _role,
        );
  }

  @override
  Widget build(BuildContext context) {
    final authAsync = ref.watch(restAuthUCProvider);
    final isLoading = authAsync.value?.isLoading ?? false;
    final errorMsg =
        authAsync.value?.hasError == true ? authAsync.value?.errorMessage : null;

    return Scaffold(
      backgroundColor: AppColors.navy,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Form(
            key: _formKey,
            child: Wrap(
              runSpacing: 20,
              children: [
                // Logo + title
                SizedBox(
                  width: double.infinity,
                  child: Column(
                    children: [
                      Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          color: AppColors.orange,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: const Icon(Symbols.garage, color: Colors.white, size: 30),
                      ),
                      const SizedBox(height: 12),
                      Text('PitStop',
                          style: AppTypography.heroTitle(color: AppColors.white)),
                      const SizedBox(height: 6),
                      Text('Bienvenido de nuevo',
                          style: AppTypography.body(color: AppColors.textMuted)),
                    ],
                  ),
                ),

                // Role selector
                SizedBox(
                  width: double.infinity,
                  child: _RoleSelector(
                    selected: _role,
                    onChanged: (r) => setState(() => _role = r),
                  ),
                ),

                // Email
                SizedBox(
                  width: double.infinity,
                  child: PitStopInput(
                    controller: _emailCtrl,
                    hint: 'Correo electrónico',
                    leadingIcon: Symbols.mail,
                    keyboardType: TextInputType.emailAddress,
                    dark: true,
                    validator: (v) {
                      if (v == null || v.isEmpty) return 'Ingresa tu correo';
                      if (!v.contains('@')) return 'Correo inválido';
                      return null;
                    },
                  ),
                ),

                // Password
                SizedBox(
                  width: double.infinity,
                  child: PitStopInput(
                    controller: _passwordCtrl,
                    hint: 'Contraseña',
                    leadingIcon: Symbols.lock,
                    obscureText: _obscure,
                    dark: true,
                    trailing: IconButton(
                      onPressed: () => setState(() => _obscure = !_obscure),
                      icon: Icon(
                        _obscure ? Symbols.visibility_off : Symbols.visibility,
                        size: 20,
                        color: AppColors.textMuted,
                      ),
                    ),
                    validator: (v) {
                      if (v == null || v.length < 6) return 'Mínimo 6 caracteres';
                      return null;
                    },
                  ),
                ),

                // Forgot password
                SizedBox(
                  width: double.infinity,
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      style: TextButton.styleFrom(padding: EdgeInsets.zero),
                      onPressed: () {},
                      child: Text(
                        '¿Olvidaste tu contraseña?',
                        style: AppTypography.inter(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: AppColors.teal,
                        ),
                      ),
                    ),
                  ),
                ),

                // Error
                if (errorMsg != null)
                  SizedBox(
                    width: double.infinity,
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.healthOverdueBg,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        errorMsg,
                        style: AppTypography.inter(
                            fontSize: 13, color: AppColors.healthOverdueRed),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),

                // Sign in
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: isLoading ? null : _submit,
                    child: isLoading
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                                strokeWidth: 2, color: Colors.white),
                          )
                        : const Text('Iniciar sesión'),
                  ),
                ),

                // Divider
                const SizedBox(width: double.infinity, child: _OrDivider()),

                // Social
                SizedBox(
                  width: double.infinity,
                  child: Wrap(
                    runSpacing: 12,
                    children: [
                      SizedBox(
                        width: double.infinity,
                        child: _SocialButton(
                          label: 'Continuar con Google',
                          icon: _googleIcon(),
                        ),
                      ),
                      SizedBox(
                        width: double.infinity,
                        child: _SocialButton(
                          label: 'Continuar con Apple',
                          icon: const Icon(Icons.apple,
                              color: Colors.white, size: 20),
                        ),
                      ),
                    ],
                  ),
                ),

                // Footer
                SizedBox(
                  width: double.infinity,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('¿Nuevo en PitStop? ',
                          style: AppTypography.body(color: AppColors.textMuted)),
                      TextButton(
                        style: TextButton.styleFrom(padding: EdgeInsets.zero),
                        onPressed: () => context.push(RegisterPage.routeLocation),
                        child: Text(
                          'Crear cuenta',
                          style: AppTypography.inter(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: AppColors.orange,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ── Role selector ──────────────────────────────────────────────────────────────

class _RoleSelector extends StatelessWidget {
  final UserRole selected;
  final ValueChanged<UserRole> onChanged;

  const _RoleSelector({required this.selected, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: _RoleCard(
            label: 'Cliente',
            icon: Symbols.directions_car,
            selected: selected == UserRole.customer,
            onTap: () => onChanged(UserRole.customer),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _RoleCard(
            label: 'Mecánico',
            icon: Symbols.engineering,
            selected: selected == UserRole.mechanic,
            onTap: () => onChanged(UserRole.mechanic),
          ),
        ),
      ],
    );
  }
}

class _RoleCard extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const _RoleCard({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: AppColors.navyRaised,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: selected ? AppColors.orange : AppColors.navyBorder,
            width: selected ? 2 : 1,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 26,
                color: selected ? AppColors.orange : AppColors.textMuted),
            const SizedBox(height: 6),
            Text(
              label,
              style: AppTypography.inter(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: selected ? AppColors.orange : AppColors.textMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OrDivider extends StatelessWidget {
  const _OrDivider();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(child: Divider(color: AppColors.navyBorder)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text('o continúa con',
              style: AppTypography.sublabel(color: AppColors.textFaint)),
        ),
        const Expanded(child: Divider(color: AppColors.navyBorder)),
      ],
    );
  }
}

class _SocialButton extends StatelessWidget {
  final String label;
  final Widget icon;

  const _SocialButton({required this.label, required this.icon});

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        backgroundColor: AppColors.navyRaised,
        foregroundColor: AppColors.white,
        side: const BorderSide(color: AppColors.navyBorder),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        padding: const EdgeInsets.symmetric(vertical: 14),
        minimumSize: const Size(double.infinity, 50),
      ),
      onPressed: () {},
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          icon,
          const SizedBox(width: 10),
          Text(
            label,
            style: AppTypography.inter(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: AppColors.white,
            ),
          ),
        ],
      ),
    );
  }
}

Widget _googleIcon() {
  return Container(
    width: 20,
    height: 20,
    decoration: BoxDecoration(
      color: AppColors.white,
      borderRadius: BorderRadius.circular(10),
    ),
    child: const Center(
      child: Text(
        'G',
        style: TextStyle(
          color: AppColors.googleBlue,
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
      ),
    ),
  );
}
