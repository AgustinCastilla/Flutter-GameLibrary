
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:parcial_1/models/user.dart';
import 'package:parcial_1/presentation/providers/app_theme_provider.dart';
import 'package:parcial_1/presentation/providers/app_user_provider.dart';
import 'package:parcial_1/presentation/widgets/custom_input_text.dart';

class LoginScr extends ConsumerStatefulWidget {
  const LoginScr({super.key});

  @override
  ConsumerState<LoginScr> createState() => _LoginScrState();
}

class _LoginScrState extends ConsumerState<LoginScr> {

  String? _userErrorText;
  String? _passwordErrorText;

  bool _verifying = false;

  final TextEditingController _inputName = TextEditingController();
  final TextEditingController _inputPassword = TextEditingController();

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text('Login'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomInputText(
              label: 'Usuario',
              controller: _inputName,
              maxLength: 20,
              enabled: !_verifying,
              hintText: 'Escribe tu usuario',
              errorText: _userErrorText,
              padding: const EdgeInsets.only(left: 14, right: 14),
              contentPadding: const EdgeInsets.all(18),
            ),
            const SizedBox(height: 30),
            CustomInputText(
              label: 'Contraseña',
              controller: _inputPassword,
              enabled: !_verifying,
              canBeHided: true,
              hintText: 'Escribe tu contraseña',
              errorText: _passwordErrorText,
              padding: const EdgeInsets.only(left: 14, right: 14),
              contentPadding: const EdgeInsets.all(18),
            ),
            const SizedBox(height: 24),
            (_verifying == true )
            ? const CircularProgressIndicator()
            : FilledButton(
              onPressed: () async {

                if(_inputName.text.isEmpty || _inputPassword.text.isEmpty) {
                  setState(() { 
                    _userErrorText = _inputName.text.isEmpty
                      ? 'Debe ingresar un nombre!'
                      : null;
                    _passwordErrorText = _inputPassword.text.isEmpty
                      ? 'Debe ingresar una contraseña!'
                      : null;
                  });
                  return;
                }

                setState(() {
                  _verifying = true;
                  _userErrorText = null;
                  _passwordErrorText = null;
                });

                final user = await User.checkUser(_inputName.text, _inputPassword.text);
                if (!context.mounted) return;

                setState(() {
                  _verifying = false;
                });

                if(user == null) {
                  showDialog(
                    context: context,
                    builder: (_) => AlertDialog(
                      title: const Text('Error'),
                      content: const Text('Usuario o contraseña incorrectos.'),
                      actions: <Widget>[
                        OutlinedButton(
                          onPressed: () { 
                            context.pop();
                          },
                          child: const Text('Aceptar'),
                        ),
                      ],
                    ),
                  );

                  return;
                }

                ref.watch(appUserProvider.notifier).setUser(user);
                if(user.colorIndex != null) {
                  ref.read(appThemeProvider.notifier).setThemeColor(user.colorIndex!);
                }
                //print('USER LOGIN WITH colorIndex: ${ref.read(appUserProvider).colorIndex}');

                context.go('/home');
              },
              child: Text('Ingresar'),
            ),
          ],
        )
      ),
      //drawer: DrawerMenu(),
    );
  }
}