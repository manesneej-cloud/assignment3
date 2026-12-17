import 'app_drawer.dart';
return Scaffold (
  drawer: const AppDrawer(current: AppPage.register),
)
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'theme_toggle.dart';

/// One submitted registration (password is NOT stored).
class Registration {
  final String name;
  final String email;
  final int age;
  final String major;
  final int level;
  const Registration({
    required this.name,
    required this.email,
    required this.age,
    required this.major,
    required this.level,
  });
}

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  static const List<String> _majors = [
    'Computer Science',
    'Software Engineering',
    'Information Systems',
    'Cyber Security',
  ];
  static const List<String> _levelLabels = [
    'Very low',
    'Low',
    'Medium',
    'High',
    'Very high',
  ];

  final _formKey = GlobalKey<FormState>();

  // Starts disabled. After the first failed submit we switch it to
  // onUserInteraction so fields re-validate while the user types.
  AutovalidateMode _autoMode = AutovalidateMode.disabled;

  bool _obscure = true; // show / hide password

  // Values filled by save()
  String _name = '';
  String _email = '';
  int _age = 0;
  String? _major;
  double _level = 3;

  final List<Registration> _registrations = [];

  // ---------- validators ----------
  String? _validateName(String? v) {
    final value = v?.trim() ?? '';
    if (value.isEmpty) return 'Full name is required';
    if (value.length < 3) return 'Name must be at least 3 characters';
    return null;
  }

  String? _validateEmail(String? v) {
    final value = v?.trim() ?? '';
    if (value.isEmpty) return 'Email is required';
    final ok = RegExp(r'^[\w.+-]+@[\w-]+(\.[\w-]+)+$').hasMatch(value);
    if (!ok) return 'Enter a valid email like name@example.com';
    return null;
  }

  String? _validatePassword(String? v) {
    final value = v ?? '';
    if (value.isEmpty) return 'Password is required';
    if (value.length < 8) return 'Password must be at least 8 characters';
    return null;
  }

  String? _validateAge(String? v) {
    final value = v?.trim() ?? '';
    if (value.isEmpty) return 'Age is required';
    final age = int.tryParse(value);
    if (age == null) return 'Digits only';
    if (age < 16 || age > 100) return 'Age must be between 16 and 100';
    return null;
  }

  // ---------- actions ----------
  void _submit() {
    final form = _formKey.currentState!;

    if (!form.validate()) {
      // First failed submit: from now on re-validate while typing.
      setState(() => _autoMode = AutovalidateMode.onUserInteraction);
      return;
    }

    form.save(); // runs every onSaved

    final reg = Registration(
      name: _name,
      email: _email,
      age: _age,
      major: _major!,
      level: _level.round(),
    );
    setState(() => _registrations.insert(0, reg));

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Registration saved for ${reg.name}')),
    );

    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Registration summary'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Name: ${reg.name}'),
            Text('Email: ${reg.email}'),
            Text('Age: ${reg.age}'),
            Text('Major: ${reg.major}'),
            Text('Experience: ${_levelLabels[reg.level - 1]}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('OK'),
          ),
        ],
      ),
    );

    _reset();
  }

  void _reset() {
    _formKey.currentState!.reset(); // clears every field
    setState(() {
      _autoMode = AutovalidateMode.disabled;
      _obscure = true;
    });
  }

  // ---------- UI ----------
  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Registration'),
        actions: const [ThemeToggleButton()],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 500),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Form(
                    key: _formKey,
                    autovalidateMode: _autoMode,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Full name
                        TextFormField(
                          decoration: const InputDecoration(
                            labelText: 'Full name',
                            prefixIcon: Icon(Icons.person),
                          ),
                          textInputAction: TextInputAction.next,
                          validator: _validateName,
                          onSaved: (v) => _name = v!.trim(),
                        ),
                        const SizedBox(height: 16),

                        // Email
                        TextFormField(
                          decoration: const InputDecoration(
                            labelText: 'Email',
                            prefixIcon: Icon(Icons.email),
                          ),
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.next,
                          validator: _validateEmail,
                          onSaved: (v) => _email = v!.trim(),
                        ),
                        const SizedBox(height: 16),

                        // Password with show / hide button
                        TextFormField(
                          obscureText: _obscure,
                          decoration: InputDecoration(
                            labelText: 'Password',
                            prefixIcon: const Icon(Icons.lock),
                            suffixIcon: IconButton(
                              tooltip: _obscure ? 'Show password' : 'Hide password',
                              icon: Icon(_obscure ? Icons.visibility : Icons.visibility_off),
                              onPressed: () => setState(() => _obscure = !_obscure),
                            ),
                          ),
                          textInputAction: TextInputAction.next,
                          validator: _validatePassword,
                        ),
                        const SizedBox(height: 16),

                        // Age: digits only
                        TextFormField(
                          decoration: const InputDecoration(
                            labelText: 'Age',
                            prefixIcon: Icon(Icons.cake),
                          ),
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            LengthLimitingTextInputFormatter(3),
                          ],
                          validator: _validateAge,
                          onSaved: (v) => _age = int.parse(v!.trim()),
                        ),
                        const SizedBox(height: 16),

                        // Major (dropdown)
                        DropdownButtonFormField<String>(
                          isExpanded: true,
                          decoration: const InputDecoration(
                            labelText: 'Major',
                            prefixIcon: Icon(Icons.school),
                          ),
                          items: _majors
                              .map((m) => DropdownMenuItem(value: m, child: Text(m)))
                              .toList(),
                          onChanged: (_) {},
                          validator: (v) => v == null ? 'Please choose your major' : null,
                          onSaved: (v) => _major = v,
                        ),
                        const SizedBox(height: 8),

                        // Terms checkbox (inside a FormField so it can be validated)
                        FormField<bool>(
                          initialValue: false,
                          validator: (v) => v == true ? null : 'You must accept the terms',
                          builder: (state) {
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CheckboxListTile(
                                  contentPadding: EdgeInsets.zero,
                                  controlAffinity: ListTileControlAffinity.leading,
                                  title: const Text('I accept the terms and conditions'),
                                  value: state.value ?? false,
                                  onChanged: (v) => state.didChange(v),
                                ),
                                if (state.hasError)
                                  Padding(
                                    padding: const EdgeInsets.only(left: 12),
                                    child: Text(
                                      state.errorText!,
                                      style: tt.bodySmall?.copyWith(color: cs.error),
                                    ),
                                  ),
                              ],
                            );
                          },
                        ),
                        const SizedBox(height: 8),

                        // Experience level slider (with divisions and label)
                        FormField<double>(
                          initialValue: 3,
                          onSaved: (v) => _level = v ?? 3,
                          builder: (state) {
                            final value = state.value ?? 3;
                            final label = _levelLabels[value.round() - 1];
                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Experience level: $label', style: tt.bodyLarge),
                                Slider(
                                  value: value,
                                  min: 1,
                                  max: 5,
                                  divisions: 4,
                                  label: label,
                                  onChanged: (v) => state.didChange(v),
                                ),
                              ],
                            );
                          },
                        ),
                        const SizedBox(height: 16),

                        // Buttons (styled by the theme)
                        Row(
                          children: [
                            Expanded(
                              child: FilledButton.icon(
                                onPressed: _submit,
                                icon: const Icon(Icons.check),
                                label: const Text('Submit'),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: OutlinedButton.icon(
                                onPressed: _reset,
                                icon: const Icon(Icons.refresh),
                                label: const Text('Reset'),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // Gesture: swipe a registration left or right to delete it.
                  if (_registrations.isNotEmpty) ...[
                    const SizedBox(height: 24),
                    Text('Submitted registrations (swipe to delete)', style: tt.titleMedium),
                    const SizedBox(height: 8),
                    for (final r in _registrations)
                      Dismissible(
                        key: ObjectKey(r),
                        background: _swipeBackground(cs, Alignment.centerLeft),
                        secondaryBackground: _swipeBackground(cs, Alignment.centerRight),
                        onDismissed: (_) {
                          setState(() => _registrations.remove(r));
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('${r.name} deleted')),
                          );
                        },
                        child: Card(
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: cs.primaryContainer,
                              foregroundColor: cs.onPrimaryContainer,
                              child: Text(r.name[0].toUpperCase()),
                            ),
                            title: Text(r.name),
                            subtitle: Text('${r.major} - ${r.email}'),
                          ),
                        ),
                      ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _swipeBackground(ColorScheme cs, Alignment alignment) {
    return Container(
      alignment: alignment,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      color: cs.errorContainer,
      child: Icon(Icons.delete, color: cs.onErrorContainer),
    );
  }
}