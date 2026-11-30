import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:ronditrack_mobile/core/network/failure.dart';
import 'package:ronditrack_mobile/core/network/rondi_api.dart';

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({this.from, super.key});

  final String? from;

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _fullName = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirmPassword = TextEditingController();

  Map<String, List<String>> _serverErrors = const {};
  String? _error;
  bool _submitting = false;
  bool _showPassword = false;
  bool _showConfirmPassword = false;

  @override
  void dispose() {
    _fullName.dispose();
    _email.dispose();
    _password.dispose();
    _confirmPassword.dispose();
    super.dispose();
  }

  String? _serverFieldError(String field) {
    final wanted = _normalizeField(field);
    for (final entry in _serverErrors.entries) {
      if (_normalizeField(entry.key) == wanted && entry.value.isNotEmpty) {
        return entry.value.join('\n');
      }
    }
    return null;
  }

  String _normalizeField(String value) =>
      value.replaceAll(RegExp('[^a-zA-Z]'), '').toLowerCase();

  void _clearServerErrors() {
    if (_serverErrors.isEmpty && _error == null) return;
    setState(() {
      _serverErrors = const {};
      _error = null;
    });
  }

  String? _validateFullName(String? value) {
    final name = value?.trim() ?? '';
    if (name.isEmpty) return 'Enter your full name.';
    if (name.length > 100) return 'Full name must be 100 characters or fewer.';
    return _serverFieldError('fullName');
  }

  String? _validateEmail(String? value) {
    final email = value?.trim() ?? '';
    if (email.isEmpty) return 'Enter your email address.';
    if (email.length > 200) return 'Email must be 200 characters or fewer.';
    if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email)) {
      return 'Enter a valid email address.';
    }
    return _serverFieldError('email');
  }

  String? _validatePassword(String? value) {
    if (value == null || value.isEmpty) return 'Enter a password.';
    if (value.length < 12) return 'Password must be at least 12 characters.';
    return _serverFieldError('password');
  }

  String? _validateConfirmPassword(String? value) {
    if (value == null || value.isEmpty) return 'Confirm your password.';
    if (value != _password.text) return 'Passwords do not match.';
    return null;
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _submitting = true;
      _error = null;
      _serverErrors = const {};
    });

    try {
      final response = await ref
          .read(rondiApiProvider)
          .register(_fullName.text.trim(), _email.text.trim(), _password.text);
      final registeredEmail = response['email']?.toString().trim() ?? '';
      if (registeredEmail.isEmpty) {
        throw const FormatException(
          'The server did not return the created account email.',
        );
      }
      if (!mounted) return;
      setState(() => _submitting = false);
      // Registration returns 201 but does not issue tokens or sign the user in.
      // Pop to the existing sign-in page so its remembered invite is retained.
      context.pop<String>(registeredEmail);
    } on Object catch (error) {
      if (!mounted) return;
      final failure = mapFailure(error);
      if (failure is ValidationFailure) {
        setState(() {
          _submitting = false;
          _serverErrors = failure.fields;
          final unknown = failure.fields.entries
              .where(
                (entry) => !{
                  'fullname',
                  'email',
                  'password',
                }.contains(_normalizeField(entry.key)),
              )
              .expand((entry) => entry.value)
              .toList(growable: false);
          _error = unknown.isEmpty ? null : unknown.join('\n');
        });
        // Re-run field validators so server errors appear beside their fields.
        _formKey.currentState?.validate();
      } else {
        setState(() {
          _submitting = false;
          _error = failure.message;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Create your RondiTrack account')),
    body: Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 440),
        child: Form(
          key: _formKey,
          child: ListView(
            shrinkWrap: true,
            padding: const EdgeInsets.all(24),
            children: [
              const Icon(Icons.person_add_alt_1, size: 52),
              const SizedBox(height: 12),
              Text(
                'Create an account',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              const Text(
                'After registration, sign in to access your stokvels.',
              ),
              if (widget.from != null)
                const Padding(
                  padding: EdgeInsets.only(top: 8),
                  child: Text(
                    'Your invitation will still be waiting after sign-in.',
                  ),
                ),
              const SizedBox(height: 20),
              TextFormField(
                key: const Key('register-full-name'),
                controller: _fullName,
                maxLength: 100,
                textCapitalization: TextCapitalization.words,
                textInputAction: TextInputAction.next,
                decoration: const InputDecoration(
                  labelText: 'Full name',
                  border: OutlineInputBorder(),
                ),
                validator: _validateFullName,
                onChanged: (_) => _clearServerErrors(),
              ),
              const SizedBox(height: 12),
              TextFormField(
                key: const Key('register-email'),
                controller: _email,
                maxLength: 200,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
                autocorrect: false,
                decoration: const InputDecoration(
                  labelText: 'Email address',
                  border: OutlineInputBorder(),
                ),
                validator: _validateEmail,
                onChanged: (_) => _clearServerErrors(),
              ),
              const SizedBox(height: 12),
              TextFormField(
                key: const Key('register-password'),
                controller: _password,
                obscureText: !_showPassword,
                textInputAction: TextInputAction.next,
                decoration: InputDecoration(
                  labelText: 'Password (at least 12 characters)',
                  border: const OutlineInputBorder(),
                  suffixIcon: IconButton(
                    tooltip: _showPassword ? 'Hide password' : 'Show password',
                    onPressed: () =>
                        setState(() => _showPassword = !_showPassword),
                    icon: Icon(
                      _showPassword ? Icons.visibility_off : Icons.visibility,
                    ),
                  ),
                ),
                validator: _validatePassword,
                onChanged: (_) => _clearServerErrors(),
              ),
              const SizedBox(height: 12),
              TextFormField(
                key: const Key('register-confirm-password'),
                controller: _confirmPassword,
                obscureText: !_showConfirmPassword,
                textInputAction: TextInputAction.done,
                onFieldSubmitted: (_) => _submit(),
                decoration: InputDecoration(
                  labelText: 'Confirm password',
                  border: const OutlineInputBorder(),
                  suffixIcon: IconButton(
                    tooltip: _showConfirmPassword
                        ? 'Hide password'
                        : 'Show password',
                    onPressed: () => setState(
                      () => _showConfirmPassword = !_showConfirmPassword,
                    ),
                    icon: Icon(
                      _showConfirmPassword
                          ? Icons.visibility_off
                          : Icons.visibility,
                    ),
                  ),
                ),
                validator: _validateConfirmPassword,
                onChanged: (_) => _clearServerErrors(),
              ),
              if (_error != null)
                Padding(
                  padding: const EdgeInsets.only(top: 12),
                  child: Semantics(
                    liveRegion: true,
                    child: Text(
                      _error!,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                  ),
                ),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: _submitting ? null : _submit,
                child: Text(
                  _submitting ? 'Creating account...' : 'Create account',
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
