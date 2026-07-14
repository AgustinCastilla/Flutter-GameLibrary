
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:parcial_1/presentation/providers/app_localconfig_provider.dart';
import 'package:parcial_1/presentation/providers/app_user_provider.dart';
import 'package:parcial_1/presentation/widgets/custom_input_text.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:parcial_1/presentation/widgets/error_dialog.dart';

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

                bool successLogin = false;
                try {
                  final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
                    email: _inputName.text,
                    password: _inputPassword.text
                  );
                  if (!context.mounted) return;
                  if(credential.user == null) {
                    showErrorDialog(context, 'Error', 'Hubo un error desconocido intentando iniciar sesión.');
                  }
                  else {
                    successLogin = true;
                    ref.watch(appUserProvider.notifier).localLogin(credential.user!);
                  }
                  //loginStatus = true;
                } on FirebaseAuthException catch (e) {
                  
                  if (e.code == 'invalid-email') {
                    showErrorDialog(context, 'Error', 'El email ingresado es inválido.');
                  } else if (e.code == 'user-disabled') {
                    showErrorDialog(context, 'Error', 'El email ingresado está deshabilitado.');
                  } else if (e.code == 'too-many-requests') {
                    showErrorDialog(context, 'Error', 'Ha realizado muchas peticiones en poco tiempo.\nReintente más tarde.');
                  } else if (e.code == 'user-token-expired') {
                    showErrorDialog(context, 'Error', 'La conexión ha caducado.\nReinicie la aplicación.');
                  } else if (e.code == 'network-request-failed') {
                    showErrorDialog(context, 'Error', 'No se ha podido establecer conexión con el servidor.\nRevise su conexión.');
                  } else if (e.code == 'invalid-credential') {
                    showErrorDialog(context, 'Error', 'El email o la contraseña son inválidos.');
                  } else if (e.code == 'woperation-not-allowed') {
                    showErrorDialog(context, 'Error', 'La operación ha sido denegada.\nSu email o contraseña están deshabilitados.');
                  } else {
                    showErrorDialog(context, 'Error', 'Hubo un error desconocido intentando iniciar sesión.\nError: ${e.code}');
                  }
                }

                setState(() {
                  _verifying = false;
                });
                if(successLogin) {
                  context.go('/home');
                }
              },
              child: Text('Ingresar'),
            ),
            const SizedBox(height: 24),
            (_verifying == true)
            ? const SizedBox(width: 0)
            : FilledButton(
              child: const Text('Google Account'),
              onPressed: () async {

                bool googleStatus = false;
                bool successLogin = false;

                setState(() {
                  _verifying = true;
                });

                try {
                  await GoogleSignIn.instance.initialize(
                    serverClientId: '874303186101-d8b2oq1scdqfl9umgipvgfed0ttn86ti.apps.googleusercontent.com',
                  );
                  // Trigger the authentication flow
                  final GoogleSignInAccount googleUser = await GoogleSignIn.instance.authenticate();

                  // Obtain the auth details from the request
                  final GoogleSignInAuthentication googleAuth = googleUser.authentication;

                  // Create a new credential
                  final authCredential = GoogleAuthProvider.credential(idToken: googleAuth.idToken);

                  // Once signed in, return the UserCredential
                  final credential = await FirebaseAuth.instance.signInWithCredential(authCredential);

                  googleStatus = true;

                  if (!context.mounted) return;
                  if(credential.user == null) {
                    showErrorDialog(context, 'Error', 'Hubo un error desconocido intentando iniciar sesión.');
                  }
                  else {
                    successLogin = true;
                    ref.watch(appUserProvider.notifier).localLogin(credential.user!);
                  }

                  setState(() {
                    _verifying = false;
                  });
                  if(successLogin) {
                    context.go('/home');
                  }
                }
                catch (e) {
                  setState(() {
                    _verifying = false;
                  });
                  if(googleStatus == false) {
                    showErrorDialog(context, 'Error', 'No se pudo conectar con los servidores de Google\nError: $e.');
                  }
                  else {
                    showErrorDialog(context, 'Error', 'Hubo un error desconocido intentando iniciar sesión.\nError: $e.');
                  }
                }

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