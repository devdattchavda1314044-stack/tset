import 'package:flutter/material.dart';

import '../profile_theme.dart';

abstract class LoginMockCredentials {
  static const String defaultPassword = 'Password@123';
  static const Set<String> acceptedPasswords = <String>{
    'Password@123',
    'udur1234',
    'udur@2026',
    'admin123',
  };

  static bool validatePassword(String password) {
    return acceptedPasswords.contains(password);
  }
}

class LoginRegistrationModal extends StatefulWidget {
  const LoginRegistrationModal({super.key, required this.scale});

  final double scale;

  @override
  State<LoginRegistrationModal> createState() => _LoginRegistrationModalState();
}

class _LoginRegistrationModalState extends State<LoginRegistrationModal> {
  final TextEditingController _contactController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final FocusNode _contactFocusNode = FocusNode();
  final FocusNode _passwordFocusNode = FocusNode();
  final ValueNotifier<String?> _contactError = ValueNotifier<String?>(null);
  final ValueNotifier<String?> _passwordError = ValueNotifier<String?>(null);
  final ValueNotifier<bool> _obscurePassword = ValueNotifier<bool>(true);
  final ValueNotifier<bool> _isSubmitting = ValueNotifier<bool>(false);

  bool _isPasswordStep = false;

  double get _scale => widget.scale;

  @override
  void dispose() {
    _contactController.dispose();
    _passwordController.dispose();
    _contactFocusNode.dispose();
    _passwordFocusNode.dispose();
    _contactError.dispose();
    _passwordError.dispose();
    _obscurePassword.dispose();
    _isSubmitting.dispose();
    super.dispose();
  }

  bool _isEmail(String value) {
    return value.contains('@') || RegExp(r'[a-zA-Z]').hasMatch(value);
  }

  String _normalisePhone(String value) {
    String phone = value.replaceAll(RegExp(r'[\s\-()]'), '');
    if (phone.startsWith('+91')) phone = phone.substring(3);
    if (phone.startsWith('91') && phone.length == 12) phone = phone.substring(2);
    if (phone.startsWith('0') && phone.length == 11) phone = phone.substring(1);
    return phone;
  }

  bool _validateContact() {
    final String value = _contactController.text.trim();
    String? error;

    if (value.isEmpty) {
      error = 'Please enter your phone number or email address';
    } else if (_isEmail(value)) {
      final RegExp email = RegExp(
        r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
      );
      if (!email.hasMatch(value)) error = 'Please enter a valid email address';
    } else if (!RegExp(r'^[6-9]\d{9}$').hasMatch(_normalisePhone(value))) {
      error = 'Please enter a valid 10-digit Indian mobile number';
    }

    _contactError.value = error;
    return error == null;
  }

  bool _validatePassword() {
    final String value = _passwordController.text;
    String? error;
    if (value.isEmpty) {
      error = 'Please enter your password';
    } else if (value.length < 6) {
      error = 'Password must be at least 6 characters';
    }
    _passwordError.value = error;
    return error == null;
  }

  void _next() {
    if (_isSubmitting.value || !_validateContact()) {
      if (_contactError.value != null) _contactFocusNode.requestFocus();
      return;
    }
    FocusManager.instance.primaryFocus?.unfocus();
    _isPasswordStep = true;
    _passwordError.value = null;
    if (mounted) setState(() {});
  }

  void _login() {
    if (_isSubmitting.value || !_validatePassword()) {
      if (_passwordError.value != null) _passwordFocusNode.requestFocus();
      return;
    }

    final String enteredPassword = _passwordController.text;
    _isSubmitting.value = true;

    if (!LoginMockCredentials.validatePassword(enteredPassword)) {
      _isSubmitting.value = false;
      _passwordError.value =
          'Incorrect password. Test password: ${LoginMockCredentials.defaultPassword}';
      _passwordFocusNode.requestFocus();
      return;
    }

    FocusManager.instance.primaryFocus?.unfocus();
    final String raw = _contactController.text.trim();
    final String contact = _isEmail(raw) ? raw : _normalisePhone(raw);
    Navigator.of(context).pop(contact);
  }

  void _handleBack() {
    if (_isPasswordStep) {
      FocusManager.instance.primaryFocus?.unfocus();
      _isPasswordStep = false;
      _passwordError.value = null;
      if (mounted) setState(() {});
    } else {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final double keyboardInset = MediaQuery.viewInsetsOf(context).bottom;
    final double availableHeight = MediaQuery.sizeOf(context).height - keyboardInset;
    final double maxHeight = keyboardInset > 0
        ? availableHeight - MediaQuery.paddingOf(context).top
        : MediaQuery.sizeOf(context).height * 0.52;

    return Padding(
      padding: EdgeInsets.only(bottom: keyboardInset),
      child: ConstrainedBox(
        constraints: BoxConstraints(
          minHeight: keyboardInset > 0 ? 0 : MediaQuery.sizeOf(context).height * 0.52,
          maxHeight: maxHeight.clamp(280.0, MediaQuery.sizeOf(context).height).toDouble(),
        ),
        child: Material(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(24 * _scale)),
          clipBehavior: Clip.antiAlias,
          child: SafeArea(
            top: false,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                _buildHeader(),
                Flexible(
                  child: SingleChildScrollView(
                    physics: const ClampingScrollPhysics(),
                    padding: EdgeInsets.fromLTRB(
                      24 * _scale,
                      4 * _scale,
                      24 * _scale,
                      18 * _scale,
                    ),
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 220),
                      switchInCurve: Curves.easeOut,
                      switchOutCurve: Curves.easeIn,
                      layoutBuilder: (Widget? current, List<Widget> previous) {
                        return Stack(
                          alignment: Alignment.topCenter,
                          children: <Widget>[...previous, ?current],
                        );
                      },
                      transitionBuilder: (Widget child, Animation<double> animation) {
                        final Offset begin = child.key == const ValueKey<String>('password')
                            ? const Offset(0.18, 0)
                            : const Offset(-0.18, 0);
                        return SlideTransition(
                          position: Tween<Offset>(begin: begin, end: Offset.zero).animate(animation),
                          child: FadeTransition(opacity: animation, child: child),
                        );
                      },
                      child: _isPasswordStep
                          ? _buildPasswordPage()
                          : _buildContactPage(),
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

  Widget _buildHeader() {
    return Padding(
      padding: EdgeInsets.fromLTRB(20 * _scale, 14 * _scale, 14 * _scale, 0),
      child: Row(
        children: <Widget>[
          if (_isPasswordStep)
            IconButton(
              onPressed: _handleBack,
              padding: EdgeInsets.zero,
              constraints: BoxConstraints.tightFor(width: 38 * _scale, height: 38 * _scale),
              icon: Icon(Icons.arrow_back_rounded, size: 21 * _scale),
              color: ProfileTheme.textPrimary,
            )
          else
            SizedBox(width: 38 * _scale),
          const Spacer(),
          IconButton(
            onPressed: () => Navigator.of(context).pop(),
            padding: EdgeInsets.zero,
            constraints: BoxConstraints.tightFor(width: 38 * _scale, height: 38 * _scale),
            icon: Icon(Icons.close_rounded, size: 23 * _scale),
            color: ProfileTheme.textPrimary,
          ),
        ],
      ),
    );
  }

  Widget _buildContactPage() {
    return ValueListenableBuilder<String?>(
      valueListenable: _contactError,
      builder: (BuildContext context, String? error, Widget? child) {
        return Column(
          key: const ValueKey<String>('contact'),
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            _title('Welcome to UDUR'),
            SizedBox(height: 5 * _scale),
            _subtitle('Login or create an account to continue.'),
            SizedBox(height: 22 * _scale),
            _fieldLabel('Phone number or email address'),
            SizedBox(height: 7 * _scale),
            _contactField(),
            if (error != null) _errorText(error),
            SizedBox(height: 20 * _scale),
            _actionButton('Next', _next),
          ],
        );
      },
    );
  }

  Widget _buildPasswordPage() {
    return ValueListenableBuilder<String?>(
      valueListenable: _passwordError,
      builder: (BuildContext context, String? error, Widget? child) {
        return Column(
          key: const ValueKey<String>('password'),
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            _title('Enter your password'),
            SizedBox(height: 5 * _scale),
            _subtitle(_contactController.text.trim()),
            SizedBox(height: 22 * _scale),
            _fieldLabel('Password'),
            SizedBox(height: 7 * _scale),
            _passwordField(),
            if (error != null) _errorText(error),
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(
                  padding: EdgeInsets.symmetric(vertical: 4 * _scale),
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
                child: Text(
                  'Forgot Password?',
                  style: TextStyle(
                    fontFamily: ProfileTheme.fontFamily,
                    fontSize: 12 * _scale,
                    fontWeight: FontWeight.w700,
                    color: ProfileTheme.green,
                  ),
                ),
              ),
            ),
            SizedBox(height: 12 * _scale),
            _actionButton('Login', _login),
          ],
        );
      },
    );
  }

  Widget _title(String value) {
    return Text(
      value,
      style: TextStyle(
        fontFamily: ProfileTheme.fontFamily,
        fontSize: 22 * _scale,
        fontWeight: FontWeight.w900,
        color: ProfileTheme.textPrimary,
      ),
    );
  }

  Widget _subtitle(String value) {
    return Text(
      value,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        fontFamily: ProfileTheme.fontFamily,
        fontSize: 13 * _scale,
        fontWeight: FontWeight.w600,
        color: ProfileTheme.textSecondary,
      ),
    );
  }

  Widget _fieldLabel(String value) {
    return Text(
      value,
      style: TextStyle(
        fontFamily: ProfileTheme.fontFamily,
        fontSize: 12.5 * _scale,
        fontWeight: FontWeight.w800,
        color: ProfileTheme.textPrimary,
      ),
    );
  }

  Widget _contactField() {
    final bool email = _isEmail(_contactController.text);
    return _inputShell(
      error: _contactError.value != null,
      icon: email ? Icons.mail_outline_rounded : Icons.phone_iphone_rounded,
      child: TextField(
        controller: _contactController,
        focusNode: _contactFocusNode,
        keyboardType: TextInputType.emailAddress,
        textInputAction: TextInputAction.next,
        onChanged: (_) {
          if (_contactError.value != null) _contactError.value = null;
        },
        maxLines: 1,
        textAlignVertical: TextAlignVertical.center,
        onSubmitted: (_) => _next(),
        style: _inputStyle(),
        decoration: _decoration('Enter phone number or email address'),
      ),
    );
  }

  Widget _passwordField() {
    return ValueListenableBuilder<bool>(
      valueListenable: _obscurePassword,
      builder: (BuildContext context, bool obscure, Widget? child) {
        return _inputShell(
          error: _passwordError.value != null,
          icon: Icons.lock_outline_rounded,
          child: TextField(
            controller: _passwordController,
            focusNode: _passwordFocusNode,
            obscureText: obscure,
            maxLines: 1,
            textAlignVertical: TextAlignVertical.center,
            textInputAction: TextInputAction.done,
            onChanged: (_) {
              if (_passwordError.value != null) _passwordError.value = null;
            },
            onSubmitted: (_) => _login(),
            style: _inputStyle(),
            decoration: _decoration('Enter your password').copyWith(
              suffixIconConstraints: BoxConstraints.tightFor(width: 42 * _scale, height: 52 * _scale),
              suffixIcon: IconButton(
                padding: EdgeInsets.zero,
                onPressed: () => _obscurePassword.value = !obscure,
                icon: Icon(
                  obscure ? Icons.visibility_off_outlined : Icons.visibility_outlined,
                  size: 20 * _scale,
                  color: ProfileTheme.textSecondary,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _inputShell({required bool error, required IconData icon, required Widget child}) {
    return Container(
      height: 52 * _scale,
      padding: EdgeInsets.only(left: 13 * _scale),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12 * _scale),
        border: Border.all(
          color: error ? const Color(0xFFD32F2F) : const Color(0xFFD7DBE0),
          width: error ? 1.4 : 1.1,
        ),
      ),
      child: Row(
        children: <Widget>[
          Icon(icon, size: 20 * _scale, color: ProfileTheme.textSecondary),
          SizedBox(width: 8 * _scale),
          Expanded(child: child),
        ],
      ),
    );
  }

  TextStyle _inputStyle() {
    return TextStyle(
      fontFamily: ProfileTheme.fontFamily,
      fontSize: 13.5 * _scale,
      fontWeight: FontWeight.w600,
      height: 1.2,
      color: ProfileTheme.textPrimary,
    );
  }

  InputDecoration _decoration(String hint) {
    return InputDecoration(
      hintText: hint,
      hintStyle: TextStyle(
        fontFamily: ProfileTheme.fontFamily,
        fontSize: 13 * _scale,
        fontWeight: FontWeight.w500,
        color: ProfileTheme.textSecondary,
      ),
      border: InputBorder.none,
      isDense: true,
      contentPadding: EdgeInsets.symmetric(vertical: 15 * _scale),
      isCollapsed: false,
    );
  }

  Widget _errorText(String value) {
    return Padding(
      padding: EdgeInsets.only(left: 3 * _scale, top: 6 * _scale),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Icon(Icons.error_outline_rounded, size: 13 * _scale, color: const Color(0xFFD32F2F)),
          SizedBox(width: 4 * _scale),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontFamily: ProfileTheme.fontFamily,
                fontSize: 11 * _scale,
                fontWeight: FontWeight.w600,
                color: const Color(0xFFD32F2F),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _actionButton(String label, VoidCallback onTap) {
    return ValueListenableBuilder<bool>(
      valueListenable: _isSubmitting,
      builder: (BuildContext context, bool submitting, Widget? child) {
        return SizedBox(
          width: double.infinity,
          height: 50 * _scale,
          child: Material(
            color: ProfileTheme.textPrimary,
            borderRadius: BorderRadius.circular(12 * _scale),
            child: InkWell(
              onTap: submitting ? null : onTap,
              borderRadius: BorderRadius.circular(12 * _scale),
              child: Center(
                child: submitting && label == 'Login'
                    ? SizedBox(
                        width: 20 * _scale,
                        height: 20 * _scale,
                        child: const CircularProgressIndicator(
                          strokeWidth: 2,
                          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                        ),
                      )
                    : Text(
                        label,
                        style: TextStyle(
                          fontFamily: ProfileTheme.fontFamily,
                          fontSize: 14.5 * _scale,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
              ),
            ),
          ),
        );
      },
    );
  }
}
