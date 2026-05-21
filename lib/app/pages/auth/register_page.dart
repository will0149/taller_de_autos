import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../../core/constants/app_colors.dart';
import '../../../domain/states/auth/auth_state.dart';
import '../../../domain/usecases/auth/rest_auth_uc.dart';

class RegisterPage extends ConsumerStatefulWidget {
  const RegisterPage({super.key});

  static const String routeName = 'register';
  static const String routeLocation = '/register';

  @override
  ConsumerState<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends ConsumerState<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _firstNameController = TextEditingController();
  final _aliasController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _firstNameController.dispose();
    _aliasController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    await ref.read(restAuthUCProvider.notifier).register(
          email: _emailController.text.trim(),
          password: _passwordController.text,
          firstName: _firstNameController.text.trim(),
          alias: _aliasController.text.trim(),
        );
  }

  @override
  Widget build(BuildContext context) {
    final authAsync = ref.watch(restAuthUCProvider);
    final auth = authAsync.value;

    ref.listen<AsyncValue<AuthState>>(restAuthUCProvider, (_, next) {
      if (next.value?.status == AuthStatus.registered) {
        // TODO: navigate to login with GoRouter once routing is set up
      }
    });

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Wrap(
              runSpacing: 32,
              alignment: WrapAlignment.center,
              children: [
                Text(
                  'Crea tu cuenta',
                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                        fontFamily: GoogleFonts.frijole().fontFamily,
                        color: AppColors.black,
                        fontWeight: FontWeight.bold,
                      ),
                  textAlign: TextAlign.center,
                ),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Form(
                      key: _formKey,
                      child: Wrap(
                        runSpacing: 16,
                        children: [
                          SizedBox(
                            width: double.infinity,
                            child: Text(
                              'Registro',
                              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    color: AppColors.charcoal,
                                    fontWeight: FontWeight.w600,
                                  ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                          TextFormField(
                            controller: _emailController,
                            keyboardType: TextInputType.emailAddress,
                            decoration: const InputDecoration(labelText: 'Correo electrónico'),
                            validator: (v) =>
                                v == null || !v.contains('@') ? 'Ingresa un correo válido' : null,
                          ),
                          TextFormField(
                            controller: _firstNameController,
                            keyboardType: TextInputType.name,
                            textCapitalization: TextCapitalization.words,
                            decoration: const InputDecoration(labelText: 'Primer nombre'),
                            validator: (v) =>
                                v == null || v.trim().isEmpty ? 'Ingresa tu nombre' : null,
                          ),
                          TextFormField(
                            controller: _aliasController,
                            decoration: const InputDecoration(labelText: 'Alias'),
                            validator: (v) {
                              if (v == null || v.trim().isEmpty) return 'Ingresa un alias';
                              if (v.trim().length < 3) return 'Mínimo 3 caracteres';
                              return null;
                            },
                          ),
                          TextFormField(
                            controller: _passwordController,
                            obscureText: _obscurePassword,
                            decoration: InputDecoration(
                              labelText: 'Contraseña',
                              suffixIcon: IconButton(
                                icon: Icon(
                                  _obscurePassword ? Icons.visibility_off : Icons.visibility,
                                ),
                                onPressed: () =>
                                    setState(() => _obscurePassword = !_obscurePassword),
                              ),
                            ),
                            validator: (v) =>
                                v == null || v.length < 6 ? 'Mínimo 6 caracteres' : null,
                          ),
                          TextFormField(
                            controller: _confirmPasswordController,
                            obscureText: _obscureConfirmPassword,
                            decoration: InputDecoration(
                              labelText: 'Confirmar contraseña',
                              suffixIcon: IconButton(
                                icon: Icon(
                                  _obscureConfirmPassword
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                ),
                                onPressed: () => setState(
                                  () => _obscureConfirmPassword = !_obscureConfirmPassword,
                                ),
                              ),
                            ),
                            validator: (v) => v != _passwordController.text
                                ? 'Las contraseñas no coinciden'
                                : null,
                          ),
                          if (auth?.errorMessage != null)
                            SizedBox(
                              width: double.infinity,
                              child: Text(
                                auth!.errorMessage!,
                                style: TextStyle(color: Theme.of(context).colorScheme.error),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          SizedBox(
                            width: double.infinity,
                            child: FilledButton(
                              onPressed: (auth?.isLoading ?? false) ? null : _submit,
                              child: (auth?.isLoading ?? false)
                                  ? const SizedBox.square(
                                      dimension: 20,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        color: AppColors.white,
                                      ),
                                    )
                                  : const Text(
                                      'Registrarse',
                                      style: TextStyle(fontWeight: FontWeight.w600),
                                    ),
                            ),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                '¿Ya tienes cuenta? ',
                                style: TextStyle(
                                  color: AppColors.charcoal.withValues(alpha: 0.7),
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  // TODO: navigate to login with GoRouter
                                },
                                child: const Text(
                                  'Inicia sesión',
                                  style: TextStyle(
                                    color: AppColors.charcoal,
                                    fontWeight: FontWeight.bold,
                                    decoration: TextDecoration.underline,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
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
