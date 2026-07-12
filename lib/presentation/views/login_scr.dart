
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:parcial_1/presentation/providers/app_localconfig_provider.dart';
import 'package:parcial_1/presentation/providers/app_user_provider.dart';
import 'package:parcial_1/presentation/widgets/custom_input_text.dart';
import 'package:firebase_auth/firebase_auth.dart';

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

    final appConfig = ref.watch(appConfigProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Login'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Spacer(),
            Image.network(
              (appConfig.darkMode) ?
                'https://github.com/AL2009man/Gamepad-Asset-Pack/blob/main/Connection%20Icon%20Pack/Controller%20Type/Templates/White%20Theme/VSCView%20-%20Steam%20Controller%20(white).png?raw=true' :
                'https://github.com/AL2009man/Gamepad-Asset-Pack/blob/main/Connection%20Icon%20Pack/Controller%20Type/Templates/Dark%20Theme/VSCView%20-%20Steam%20Controller.png?raw=true',
              width: 150,
              height: 150,
            ),
            const SizedBox(height: 30),
            CustomInputText(
              label: 'Usuario',
              controller: _inputName,
              maxLength: 32,
              enabled: !_verifying,
              hintText: 'Escribe tu usuario',
              errorText: _userErrorText,
              padding: const EdgeInsets.only(left: 14, right: 14),
              contentPadding: const EdgeInsets.all(18),
            ),
            const SizedBox(height: 24),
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
            (_verifying == true)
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

                bool loginStatus;
                try {
                  final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
                    email: _inputName.text,
                    password: _inputPassword.text
                  );
                  if(credential.user == null) { }
                  else {
                    ref.watch(appUserProvider.notifier).localLogin(credential.user!);
                  }
                  loginStatus = true;
                } on FirebaseAuthException catch (e) {
                  if (e.code == 'user-not-found') {
                    loginStatus = false;
                  } else if (e.code == 'wrong-password') {
                    loginStatus = false;
                  } else {
                    loginStatus = false;
                  }
                }

                if (!context.mounted) return;

                setState(() {
                  _verifying = false;
                });

                if(loginStatus == false) {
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

                context.go('/home');
              },
              child: Text('Ingresar'),
            ),
            const SizedBox(height: 24),
            (_verifying == true)
            ? const SizedBox(width: 0)
            : FilledButton(
              child: const Text('Google Account'),
              onPressed: () async {

                bool loginStatus = false;

                setState(() {
                  _verifying = true;
                });
                
                await GoogleSignIn.instance.initialize(
                  serverClientId: '874303186101-d8b2oq1scdqfl9umgipvgfed0ttn86ti.apps.googleusercontent.com',
                );

                //Future<UserCredential> signInWithGoogle() async {
                // Trigger the authentication flow
                final GoogleSignInAccount googleUser = await GoogleSignIn.instance.authenticate();

                // Obtain the auth details from the request
                final GoogleSignInAuthentication googleAuth = googleUser.authentication;

                // Create a new credential
                final authCredential = GoogleAuthProvider.credential(idToken: googleAuth.idToken);

                // Once signed in, return the UserCredential
                final credential = await FirebaseAuth.instance.signInWithCredential(authCredential);

                if(credential.user != null) {
                  ref.watch(appUserProvider.notifier).localLogin(credential.user!);
                  loginStatus = true;
                }

                if (!context.mounted) return;

                setState(() {
                  _verifying = false;
                });

                if(loginStatus == false) {
                  showDialog(
                    context: context,
                    builder: (_) => AlertDialog(
                      title: const Text('Error'),
                      content: const Text('No se pudo iniciar sesión.'),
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

                context.go('/home');

              //}
              },
            ),
            Spacer(flex: 2),
            OutlinedButton(
              onPressed: () {
                context.push('/register');
              },
              child: const Text('Registrarme'),
            ),
            const SizedBox(height: 30),
          ],
        )
      ),
      //drawer: DrawerMenu(),
    );
  }
}