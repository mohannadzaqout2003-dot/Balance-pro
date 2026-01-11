import 'dart:math' as math;

import 'package:balance_pro/features/auth/state/auth_provider.dart';
import 'package:balance_pro/core/theme/theme_x.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import 'login_screen.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen>
    with TickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();

  String _name = '';
  String _email = '';
  String _password = '';

  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  final _nameNode = FocusNode();
  final _emailNode = FocusNode();
  final _passNode = FocusNode();
  final _confirmNode = FocusNode();

  late final AnimationController _bgController;
  late final Animation<double> _bgAnim;

  late final AnimationController _inController;
  late final Animation<double> _fade1;
  late final Animation<Offset> _slide1;
  late final Animation<double> _fade2;
  late final Animation<Offset> _slide2;
  late final Animation<double> _fade3;
  late final Animation<Offset> _slide3;

  late final AnimationController _cardController;
  late final Animation<double> _cardScale;

  late final AnimationController _pulseController;
  late final Animation<double> _pulse;

  bool _focused = false;
  bool _btnDown = false;
  late final AnimationController _titleController;
  late final Animation<double> _titleFloat;
  late final Animation<double> _titleScale;

  @override
  void initState() {
    super.initState();
    _titleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1600),
    )..repeat(reverse: true);

    _titleFloat = Tween<double>(begin: -3.0, end: 6.0).animate(
      CurvedAnimation(parent: _titleController, curve: Curves.easeInOut),
    );

    _titleScale = Tween<double>(begin: 0.985, end: 1.015).animate(
      CurvedAnimation(parent: _titleController, curve: Curves.easeInOut),
    );

    _bgController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat(reverse: true);
    _bgAnim = CurvedAnimation(parent: _bgController, curve: Curves.easeInOut);

    _inController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _fade1 = CurvedAnimation(
      parent: _inController,
      curve: const Interval(0.00, 0.45, curve: Curves.easeOut),
    );
    _slide1 = Tween(begin: const Offset(0, 0.25), end: Offset.zero).animate(
      CurvedAnimation(
        parent: _inController,
        curve: const Interval(0.00, 0.45, curve: Curves.easeOutCubic),
      ),
    );

    _fade2 = CurvedAnimation(
      parent: _inController,
      curve: const Interval(0.15, 0.70, curve: Curves.easeOut),
    );
    _slide2 = Tween(begin: const Offset(0, 0.25), end: Offset.zero).animate(
      CurvedAnimation(
        parent: _inController,
        curve: const Interval(0.15, 0.70, curve: Curves.easeOutCubic),
      ),
    );

    _fade3 = CurvedAnimation(
      parent: _inController,
      curve: const Interval(0.35, 1.00, curve: Curves.easeOut),
    );
    _slide3 = Tween(begin: const Offset(0, 0.25), end: Offset.zero).animate(
      CurvedAnimation(
        parent: _inController,
        curve: const Interval(0.35, 1.00, curve: Curves.easeOutCubic),
      ),
    );

    _cardController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _cardScale = Tween<double>(begin: 0.965, end: 1.0).animate(
      CurvedAnimation(parent: _cardController, curve: Curves.easeOutBack),
    );

    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    );
    _pulse = CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut);

    void focusListener() {
      final nowFocused =
          _nameNode.hasFocus ||
          _emailNode.hasFocus ||
          _passNode.hasFocus ||
          _confirmNode.hasFocus;

      if (nowFocused != _focused) {
        setState(() => _focused = nowFocused);
        if (nowFocused) {
          _pulseController.repeat(reverse: true);
          _cardController.forward();
        } else {
          _pulseController.stop();
          _pulseController.reset();
          _cardController.reverse();
        }
      }
    }

    _nameNode.addListener(focusListener);
    _emailNode.addListener(focusListener);
    _passNode.addListener(focusListener);
    _confirmNode.addListener(focusListener);

    _inController.forward();
  }

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _titleController.dispose();

    _nameNode.dispose();
    _emailNode.dispose();
    _passNode.dispose();
    _confirmNode.dispose();

    _bgController.dispose();
    _inController.dispose();
    _cardController.dispose();
    _pulseController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final authProvider = Provider.of<AuthProvider>(context, listen: false);

    final form = _formKey.currentState;
    if (form == null) return;

    if (form.validate()) {
      form.save();

      await authProvider.signUp(_name, _email, _password);

      if (!mounted) return;

      if (authProvider.errorMessage == null) {
        Navigator.of(context).pushReplacementNamed('/home');
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(authProvider.errorMessage!),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = context.c;
    final authProvider = Provider.of<AuthProvider>(context);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: c.background,
      body: Stack(
        children: [
          Positioned.fill(
            child: SoftShimmer(
              t: _bgAnim,
              enabled: !_focused,
              child: AnimatedBuilder(
                animation: _bgAnim,
                builder: (_, _) {
                  final t = _bgAnim.value;
                  return Container(
                    decoration: BoxDecoration(
                      gradient: RadialGradient(
                        center: Alignment(
                          -0.7 + (t * 1.3),
                          -0.45 + (math.cos(t * math.pi) * 0.6),
                        ),
                        radius: 1.2,
                        colors: [
                          c.secondary.withValues(alpha: isDark ? 0.22 : 0.18),
                          c.background,
                          c.background,
                        ],
                        stops: const [0.0, 0.55, 1.0],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 24,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    FadeTransition(
                      opacity: _fade1,
                      child: SlideTransition(
                        position: _slide1,
                        child: Column(
                          children: [
                            AnimatedBuilder(
                              animation: _titleController,
                              builder: (_, _) {
                                return Transform.translate(
                                  offset: Offset(0, _titleFloat.value),
                                  child: Transform.scale(
                                    scale: _titleScale.value,
                                    child: Text(
                                      'Create account',
                                      style: TextStyle(
                                        fontSize: 28,
                                        fontWeight: FontWeight.bold,
                                        color: c.textPrimary,
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),

                            const SizedBox(height: 6),
                            Text(
                              'Sign up to start managing your balance',
                              style: TextStyle(
                                color: c.textSecondary,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),

                    FadeTransition(
                      opacity: _fade2,
                      child: SlideTransition(
                        position: _slide2,
                        child: AnimatedBuilder(
                          animation: Listenable.merge([_cardScale, _pulse]),
                          builder: (_, _) {
                            final scale = _focused
                                ? (1.0 + 0.012 * _pulse.value)
                                : _cardScale.value;

                            return Transform.scale(
                              scale: scale,
                              child: SoftShimmer(
                                t: _bgAnim,
                                enabled: !_focused,
                                child: Container(
                                  padding: const EdgeInsets.all(20),
                                  decoration: BoxDecoration(
                                    color: c.surface,
                                    borderRadius: BorderRadius.circular(24),
                                    border: Border.all(
                                      color: _focused
                                          ? c.primary.withValues(
                                              alpha: 0.55 + 0.25 * _pulse.value,
                                            )
                                          : c.border,
                                      width: _focused ? 1.2 : 1.0,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: c.primary.withValues(
                                          alpha: _focused
                                              ? (0.35 + 0.25 * _pulse.value)
                                              : 0.12,
                                        ),
                                        blurRadius: 28,
                                        offset: const Offset(0, 18),
                                        spreadRadius: -10,
                                      ),
                                      BoxShadow(
                                        color: Colors.black.withValues(
                                          alpha: isDark ? 0.45 : 0.10,
                                        ),
                                        blurRadius: 30,
                                        offset: const Offset(0, 18),
                                        spreadRadius: -12,
                                      ),
                                    ],
                                  ),
                                  child: Form(
                                    key: _formKey,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.stretch,
                                      children: [
                                        TextFormField(
                                          focusNode: _nameNode,
                                          style: TextStyle(
                                            color: c.textPrimary,
                                          ),
                                          decoration: InputDecoration(
                                            labelText: 'Full name',
                                            labelStyle: TextStyle(
                                              color: c.textSecondary,
                                            ),
                                            prefixIcon: Icon(
                                              Icons.person_outline,
                                              color: c.icon,
                                            ),
                                            filled: true,
                                            fillColor: c.surface,
                                            enabledBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(16),
                                              borderSide: BorderSide(
                                                color: c.border,
                                              ),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(16),
                                              borderSide: BorderSide(
                                                color: c.primary,
                                              ),
                                            ),
                                            errorBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(16),
                                              borderSide: BorderSide(
                                                color: c.error,
                                              ),
                                            ),
                                            focusedErrorBorder:
                                                OutlineInputBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(16),
                                                  borderSide: BorderSide(
                                                    color: c.error,
                                                  ),
                                                ),
                                          ),
                                          onSaved: (val) =>
                                              _name = (val ?? '').trim(),
                                          validator: (val) =>
                                              val == null || val.isEmpty
                                              ? 'Please enter your name'
                                              : null,
                                        ),
                                        const SizedBox(height: 14),
                                        TextFormField(
                                          focusNode: _emailNode,
                                          style: TextStyle(
                                            color: c.textPrimary,
                                          ),
                                          decoration: InputDecoration(
                                            labelText: 'Email',
                                            labelStyle: TextStyle(
                                              color: c.textSecondary,
                                            ),
                                            prefixIcon: Icon(
                                              Icons.mail_outline,
                                              color: c.icon,
                                            ),
                                            filled: true,
                                            fillColor: c.surface,
                                            enabledBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(16),
                                              borderSide: BorderSide(
                                                color: c.border,
                                              ),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(16),
                                              borderSide: BorderSide(
                                                color: c.primary,
                                              ),
                                            ),
                                            errorBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(16),
                                              borderSide: BorderSide(
                                                color: c.error,
                                              ),
                                            ),
                                            focusedErrorBorder:
                                                OutlineInputBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(16),
                                                  borderSide: BorderSide(
                                                    color: c.error,
                                                  ),
                                                ),
                                          ),
                                          keyboardType:
                                              TextInputType.emailAddress,
                                          onSaved: (val) =>
                                              _email = (val ?? '').trim(),
                                          validator: (val) =>
                                              val == null || val.isEmpty
                                              ? 'Please enter your email'
                                              : null,
                                        ),
                                        const SizedBox(height: 14),
                                        TextFormField(
                                          focusNode: _passNode,
                                          controller: _passwordController,
                                          style: TextStyle(
                                            color: c.textPrimary,
                                          ),
                                          decoration: InputDecoration(
                                            labelText: 'Password',
                                            labelStyle: TextStyle(
                                              color: c.textSecondary,
                                            ),
                                            prefixIcon: Icon(
                                              Icons.lock_outline_rounded,
                                              color: c.icon,
                                            ),
                                            filled: true,
                                            fillColor: c.surface,
                                            enabledBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(16),
                                              borderSide: BorderSide(
                                                color: c.border,
                                              ),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(16),
                                              borderSide: BorderSide(
                                                color: c.primary,
                                              ),
                                            ),
                                            errorBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(16),
                                              borderSide: BorderSide(
                                                color: c.error,
                                              ),
                                            ),
                                            focusedErrorBorder:
                                                OutlineInputBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(16),
                                                  borderSide: BorderSide(
                                                    color: c.error,
                                                  ),
                                                ),
                                          ),
                                          obscureText: true,
                                          onSaved: (val) =>
                                              _password = (val ?? '').trim(),
                                          validator: (val) =>
                                              val == null || val.length < 6
                                              ? 'Password must be at least 6 characters'
                                              : null,
                                        ),
                                        const SizedBox(height: 14),
                                        TextFormField(
                                          focusNode: _confirmNode,
                                          controller:
                                              _confirmPasswordController,
                                          style: TextStyle(
                                            color: c.textPrimary,
                                          ),
                                          decoration: InputDecoration(
                                            labelText: 'Confirm password',
                                            labelStyle: TextStyle(
                                              color: c.textSecondary,
                                            ),
                                            prefixIcon: Icon(
                                              Icons.lock_person_outlined,
                                              color: c.icon,
                                            ),
                                            filled: true,
                                            fillColor: c.surface,
                                            enabledBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(16),
                                              borderSide: BorderSide(
                                                color: c.border,
                                              ),
                                            ),
                                            focusedBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(16),
                                              borderSide: BorderSide(
                                                color: c.primary,
                                              ),
                                            ),
                                            errorBorder: OutlineInputBorder(
                                              borderRadius:
                                                  BorderRadius.circular(16),
                                              borderSide: BorderSide(
                                                color: c.error,
                                              ),
                                            ),
                                            focusedErrorBorder:
                                                OutlineInputBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(16),
                                                  borderSide: BorderSide(
                                                    color: c.error,
                                                  ),
                                                ),
                                          ),
                                          obscureText: true,
                                          validator: (val) {
                                            if (val == null || val.isEmpty) {
                                              return 'Please confirm your password';
                                            }
                                            if (val.trim() !=
                                                _passwordController.text
                                                    .trim()) {
                                              return 'Passwords do not match';
                                            }
                                            return null;
                                          },
                                        ),
                                        const SizedBox(height: 16),

                                        if (authProvider.errorMessage != null)
                                          Padding(
                                            padding: const EdgeInsets.only(
                                              bottom: 8,
                                              top: 4,
                                            ),
                                            child: Text(
                                              authProvider.errorMessage!,
                                              style: TextStyle(
                                                color: c.error,
                                                fontSize: 12,
                                              ),
                                            ),
                                          ),

                                        SizedBox(
                                          height: 48,
                                          child: GestureDetector(
                                            onTapDown: (_) {
                                              if (authProvider.isLoading) {
                                                return;
                                              }
                                              setState(() => _btnDown = true);
                                              HapticFeedback.lightImpact();
                                            },
                                            onTapUp: (_) => setState(
                                              () => _btnDown = false,
                                            ),
                                            onTapCancel: () => setState(
                                              () => _btnDown = false,
                                            ),
                                            onTap: authProvider.isLoading
                                                ? null
                                                : _submit,
                                            child: AnimatedScale(
                                              duration: const Duration(
                                                milliseconds: 120,
                                              ),
                                              scale: _btnDown ? 0.97 : 1.0,
                                              curve: Curves.easeOut,
                                              child: AnimatedContainer(
                                                duration: const Duration(
                                                  milliseconds: 160,
                                                ),
                                                curve: Curves.easeOutCubic,
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(18),
                                                  boxShadow: [
                                                    BoxShadow(
                                                      color: c.primary
                                                          .withValues(
                                                            alpha: _btnDown
                                                                ? 0.25
                                                                : 0.45,
                                                          ),
                                                      blurRadius: _btnDown
                                                          ? 18
                                                          : 26,
                                                      offset: const Offset(
                                                        0,
                                                        14,
                                                      ),
                                                      spreadRadius: -12,
                                                    ),
                                                  ],
                                                ),
                                                child: ElevatedButton(
                                                  onPressed: null,
                                                  style: ElevatedButton.styleFrom(
                                                    backgroundColor: c.primary,
                                                    foregroundColor:
                                                        Colors.white,
                                                    shape: RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            18,
                                                          ),
                                                    ),
                                                  ),
                                                  child: AnimatedSwitcher(
                                                    duration: const Duration(
                                                      milliseconds: 200,
                                                    ),
                                                    child:
                                                        authProvider.isLoading
                                                        ? const SizedBox(
                                                            key: ValueKey(
                                                              'loading',
                                                            ),
                                                            height: 20,
                                                            width: 20,
                                                            child:
                                                                CircularProgressIndicator(
                                                                  strokeWidth:
                                                                      2,
                                                                  color: Colors
                                                                      .white,
                                                                ),
                                                          )
                                                        : Row(
                                                            key: const ValueKey(
                                                              'label',
                                                            ),
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .center,
                                                            children: const [
                                                              Icon(
                                                                Icons
                                                                    .person_add_alt_1_rounded,
                                                                size: 18,
                                                              ),
                                                              SizedBox(
                                                                width: 8,
                                                              ),
                                                              Text(
                                                                'Sign Up',
                                                                style: TextStyle(
                                                                  fontSize: 15,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w700,
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                  ),
                                                ),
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
                          },
                        ),
                      ),
                    ),

                    const SizedBox(height: 16),

                    FadeTransition(
                      opacity: _fade3,
                      child: SlideTransition(
                        position: _slide3,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Already have an account?',
                              style: TextStyle(
                                color: c.textSecondary,
                                fontSize: 13,
                              ),
                            ),
                            TextButton(
                              onPressed: () {
                                Navigator.of(context).pushReplacement(
                                  MaterialPageRoute(
                                    builder: (_) => const LoginScreen(),
                                  ),
                                );
                              },
                              child: Text(
                                'Sign In',
                                style: TextStyle(
                                  color: c.primary,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class SoftShimmer extends StatelessWidget {
  final Animation<double> t;
  final Widget child;
  final bool enabled;

  const SoftShimmer({
    super.key,
    required this.t,
    required this.child,
    this.enabled = true,
  });

  @override
  Widget build(BuildContext context) {
    if (!enabled) return child;

    final c = context.c;

    return ShaderMask(
      shaderCallback: (rect) {
        final dx = (t.value * 2 - 1) * rect.width;
        return LinearGradient(
          begin: Alignment.centerLeft,
          end: Alignment.centerRight,
          colors: [
            Colors.transparent,
            c.primary.withValues(alpha: 0.10),
            Colors.transparent,
          ],
          stops: const [0.35, 0.5, 0.65],
          transform: _SlideGradientTransform(dx),
        ).createShader(rect);
      },
      blendMode: BlendMode.srcATop,
      child: child,
    );
  }
}

class _SlideGradientTransform extends GradientTransform {
  final double dx;
  const _SlideGradientTransform(this.dx);

  @override
  Matrix4 transform(Rect bounds, {TextDirection? textDirection}) {
    return Matrix4.translationValues(dx, 0.0, 0.0);
  }
}
