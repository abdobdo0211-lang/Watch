import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:popp/IN/signup_view.dart';
import 'package:popp/IN/widgets/button.dart';
import 'package:popp/IN/widgets/field.dart';
import 'package:popp/Screens/root.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView>
    with SingleTickerProviderStateMixin {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  String? pageError;

  late AnimationController _controller;
  late Animation<double> _fade;
  late Animation<Offset> _slide;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _fade = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    _slide = Tween<Offset>(
      begin: const Offset(0, 0.15),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );

    _scale = Tween<double>(begin: 0.95, end: 1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: SingleChildScrollView(
          child: FadeTransition(
            opacity: _fade,
            child: SlideTransition(
              position: _slide,
              child: ScaleTransition(
                scale: _scale,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 22),
                  child: Column(
                    children: [
                      const SizedBox(height: 90),

                      /// Title
                      const Text(
                        "Welcome Back",
                        style: TextStyle(
                          fontSize: 34,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),

                      const SizedBox(height: 8),

                      const Text(
                        "Log in to your account",
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.white54,
                        ),
                      ),

                      const SizedBox(height: 40),

                      /// Glass Form
                      ClipRRect(
                        borderRadius: BorderRadius.circular(24),
                        child: BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                          child: Container(
                            padding: const EdgeInsets.all(22),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.06),
                              borderRadius: BorderRadius.circular(24),
                              border: Border.all(color: Colors.white12),
                            ),
                            child: Form(
                              key: _formKey,
                              child: Column(
                                children: [
                                  const Field(
                                    name: "Email",
                                    icon: Icons.email_outlined,
                                    textColor: Colors.white,
                                  ),
                                  const SizedBox(height: 18),
                                  const Field(
                                    name: "Password",
                                    icon: Icons.lock_outline,
                                    isPassword: true,
                                    textColor: Colors.white,
                                  ),
                                  const SizedBox(height: 18),

                                  if (pageError != null)
                                    AnimatedContainer(
                                      duration:
                                          const Duration(milliseconds: 300),
                                      width: double.infinity,
                                      padding: const EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        color: Colors.white.withOpacity(0.08),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Text(
                                        pageError!,
                                        style: const TextStyle(
                                          color: Colors.redAccent,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 35),

                      /// Login Button
                      Button(
                        name: "Log In",
                        color: Colors.white,
                        textColor: Colors.black,
                        onTap: () {
                          if (_formKey.currentState!.validate()) {
                            setState(() => pageError = null);

                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (_) => Root(),
                              ),
                            );
                          } else {
                            setState(() {
                              pageError = "من فضلك املا كل الحقول";
                            });
                          }
                        },
                      ),

                      const SizedBox(height: 14),

                      /// Sign Up Button
                      Button(
                        name: "Sign Up",
                        color: Colors.transparent,
                        borderColor: Colors.white24,
                        textColor: Colors.white,
                        onTap: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const SignupView(),
                            ),
                          );
                        },
                      ),

                      const SizedBox(height: 25),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
