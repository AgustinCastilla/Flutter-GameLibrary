
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:parcial_1/presentation/providers/app_user_provider.dart';
import 'package:parcial_1/presentation/widgets/custom_input_text.dart';
import 'package:firebase_auth/firebase_auth.dart';

class RegisterScr extends ConsumerStatefulWidget {
  const RegisterScr({super.key});

  @override
  ConsumerState<RegisterScr> createState() => _RegisterScrState();
}

class _RegisterScrState extends ConsumerState<RegisterScr> {

  String? emailErrorText;
  String? password1ErrorText;
  String? password2ErrorText;

  bool _verifying = false;

  final TextEditingController inputEmail = TextEditingController();
  final TextEditingController inputPassword1 = TextEditingController();
  final TextEditingController inputPassword2 = TextEditingController();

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
            Spacer(),
            Image.network(
              'https://raw.githubusercontent.com/kalibrado/js-avatars-images/main/images/Prime Video/adult-9.png?raw=true', 
              width: 150,
              height: 150,
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 40),
            CustomInputText(
              label: 'Email',
              controller: inputEmail,
              maxLength: 32,
              enabled: !_verifying,
              hintText: 'Escribe tu dirección de correo',
              errorText: emailErrorText,
              padding: const EdgeInsets.only(left: 14, right: 14),
              contentPadding: const EdgeInsets.all(18),
            ),
            const SizedBox(height: 16),
            CustomInputText(
              label: 'Contraseña',
              controller: inputPassword1,
              enabled: !_verifying,
              canBeHided: true,
              hintText: 'Escribe tu contraseña',
              errorText: password1ErrorText,
              padding: const EdgeInsets.only(left: 14, right: 14),
              contentPadding: const EdgeInsets.all(18),
            ),
            const SizedBox(height: 35),
            CustomInputText(
              label: 'Contraseña',
              controller: inputPassword2,
              enabled: !_verifying,
              canBeHided: true,
              hintText: 'Repite tu contraseña',
              errorText: password2ErrorText,
              padding: const EdgeInsets.only(left: 14, right: 14),
              contentPadding: const EdgeInsets.all(18),
            ),
            const SizedBox(height: 24),
            (_verifying == true )
            ? const CircularProgressIndicator()
            : FilledButton(
              onPressed: () async {

                bool valid = true;

                if(inputEmail.text.isEmpty) {
                  valid = false;
                  setState(() {
                    emailErrorText = 'Debe ingresar un email!';
                  });
                }
                else if(!inputEmail.text.contains('@')) {
                  valid = false;
                  setState(() {
                    emailErrorText = 'El email es inválido!';
                  });
                }
                else {
                  emailErrorText = null;
                }

                if(inputPassword1.text.isEmpty) {
                  valid = false;
                  setState(() {
                    password1ErrorText = 'Debe ingresar una contraseña!';
                  });
                }
                else {
                  password1ErrorText = null;
                }

                if(inputPassword2.text.isEmpty) {
                  valid = false;
                  setState(() {
                    password2ErrorText = 'Debe ingresar una contraseña!';
                  });
                }
                else if(inputPassword1.text != inputPassword2.text) {
                  valid = false;
                  setState(() {
                    password2ErrorText = 'Las contraseñas no coincide!';
                  });
                }
                else {
                  password2ErrorText = null;
                }

                if(!valid) return;
                
                setState(() {
                  _verifying = true;
                  emailErrorText = null;
                  password1ErrorText = null;
                  password2ErrorText = null;
                });

                bool loginStatus;
                try {
                  await FirebaseAuth.instance.createUserWithEmailAndPassword(
                    email: inputEmail.text,
                    password: inputPassword1.text,
                  );
                  final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
                    email: inputEmail.text,
                    password: inputPassword1.text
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
                  context.pop();
                  return;
                }
                else {
                  context.go('/home');
                  return;
                }

              },
              child: Text('Registrar'),
            ),
            Spacer(flex: 3),
          ],
        )
      ),
      //drawer: DrawerMenu(),
    );
  }
}