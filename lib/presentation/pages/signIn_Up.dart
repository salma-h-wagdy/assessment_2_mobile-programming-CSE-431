import 'package:flutter/material.dart';
import '../../core/utils/auth.dart';
import '../../presentation/theme/auth_text_styles.dart';
import '../../presentation/widgets/custom_menu_buttons.dart';
import '../../presentation/widgets/custom_signin.dart';
import '../../presentation/widgets/custom_signup.dart';
import '../../presentation/widgets/custom_error_message.dart';
import '../../presentation/state_mgmt/auth_provider.dart';
import 'package:provider/provider.dart';

class SigninUp extends StatefulWidget {
  const SigninUp({super.key});

  @override
  State<SigninUp> createState() => _SigninUpState();
}

class _SigninUpState extends State<SigninUp> {
  late TextEditingController _emailController;
  late TextEditingController _passwordController;
  late TextEditingController _confirmPasswordController;

  bool _isSignInActive = true;
  bool _isLoading = false;
  String? _errorMessage;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
    _confirmPasswordController = TextEditingController();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // resizeToAvoidBottomInset: true,
      // appBar: AppBar(
      //   // title: _isSignInActive ? const Text('Login', style: TextStyle(),) : const Text('Sign Up'),

      //   backgroundColor: Theme.of(context).colorScheme.primary,

      // ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Theme.of(context).primaryColor,
              Theme.of(context).primaryColorLight,

              Colors.white
            ],
          ),
        ),

        // body:
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildHeader(context),
              const SizedBox(height: 24),
              buildMenuButtons(
                context,
                _isSignInActive,
                onSignInPressed: () => setState(() {
                  _isSignInActive = true;
                  _errorMessage = null;
                }),
                onSignUpPressed: () => setState(() {
                  _isSignInActive = false;
                  _errorMessage = null;
                }),
              ),
              const SizedBox(height: 16),
              if (_errorMessage != null)
                buildErrorMessage(context, _errorMessage!, () {
                  setState(() {
                    _errorMessage = null;
                  });
                }),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: _isSignInActive
                    ? buildSignInForm(
                        context,
                        _emailController,
                        _passwordController,
                        _isLoading,
                        onSignIn: (email, password) async {
                          setState(() => _isLoading = true);
                          try {
                            await context.read<AuthProvider>().signIn(
                              email,
                              password,
                            );
                            if (mounted &&
                                context.read<AuthProvider>().currentUser !=
                                    null) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Signed in successfully'),
                                ),
                              );
                              Navigator.of(
                                context,
                              ).pushReplacementNamed('/home');
                            }
                          } catch (e) {
                            setState(() => _errorMessage = e.toString());
                          } finally {
                            setState(() => _isLoading = false);
                          }
                        },
                      )
                    : buildSignUpForm(
                        context,
                        _emailController,
                        _passwordController,
                        _confirmPasswordController,
                        _isLoading,
                        onSignUp: (email, password, confirmPassword) async {
                          if (password != confirmPassword) {
                            setState(
                              () => _errorMessage = 'Passwords do not match',
                            );
                            return;
                          }
                          if (password.length < 6) {
                            setState(
                              () => _errorMessage =
                                  'Password must be at least 6 characters',
                            );
                            return;
                          }

                          setState(() => _isLoading = true);
                          try {
                            await context.read<AuthProvider>().signUp(
                              email,
                              password,
                            );
                            if (mounted &&
                                context.read<AuthProvider>().currentUser !=
                                    null) {
                              _emailController.clear();
                              _passwordController.clear();
                              _confirmPasswordController.clear();
                              setState(() {
                                _isSignInActive = true;
                                _errorMessage = null;
                              });
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Account created! Please sign in',
                                  ),
                                ),
                              );
                            }
                          } catch (e) {
                            setState(() => _errorMessage = e.toString());
                          } finally {
                            setState(() => _isLoading = false);
                          }
                        },
                      ),
              ),
              const SizedBox(height: 300),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 200, bottom: 20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
           _isSignInActive? Icons.login : Icons.app_registration,
            size: 80,
            color: Theme.of(context).colorScheme.onPrimary,
          ),
          const SizedBox(height: 16),
          Text('App', style: AuthTextStyles.logoTitle(context)),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}
