import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:parcial_1/presentation/providers/app_user_provider.dart';
import 'package:parcial_1/presentation/widgets/custom_input_text.dart';
import 'package:parcial_1/presentation/widgets/drawer_menu.dart';
import 'package:parcial_1/presentation/widgets/snack_bar.dart';

class ProfileScr extends ConsumerStatefulWidget {
  const ProfileScr({super.key});

  @override
  ConsumerState<ProfileScr> createState() => _ProfileScrState();
}

class _ProfileScrState extends ConsumerState<ProfileScr> {

  bool passwordHide = true;

  TextEditingController oldPassword = TextEditingController();
  TextEditingController newPassword1 = TextEditingController();
  TextEditingController newPassword2 = TextEditingController();

  String? oldPasswordError;
  String? newPassword1Error;
  String? newPassword2Error;

  @override
  Widget build(BuildContext context) {
    
    final user = ref.read(appUserProvider);
    final textStyle = Theme.of(context).textTheme;
    final games = (user.games == null) ? 0 : user.games!.length;

    return Scaffold(
      appBar: AppBar(
        title: Text('Perfil'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(25.0),
            child: Row(children: [
                  Spacer(),
                  Image.network(
                    'https://raw.githubusercontent.com/kalibrado/js-avatars-images/main/images/Prime Video/adult-9.png?raw=true', 
                    width: 100,
                    height: 100,
                    fit: BoxFit.cover,
                  ),
                  const SizedBox(width: 20),
                  Column(children: [
                    Text(user.name, style: textStyle.headlineLarge),
                    Text('Juegos guardados: $games', style: textStyle.titleMedium),
                  ]),
                  Spacer(),
            ]),
          ),
          const SizedBox(height: 25),
          CustomInputText(label: 'Contraseña', canBeHided: true, controller: oldPassword, errorText: oldPasswordError),
          const SizedBox(height: 5),
          CustomInputText(label: 'Nueva contraseña', controller: newPassword1, errorText: newPassword1Error),
          const SizedBox(height: 5),
          CustomInputText(label: 'Repita la nueva contraseña', controller: newPassword2, errorText: newPassword2Error),
          const SizedBox(height: 25),
          Row(
            children: [
              const SizedBox(width: 25),
              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.redAccent,
                ),
                child: Text('Eliminar cuenta'),
                onPressed: () async {

                  setState(() {

                    newPassword1Error = null;
                    newPassword2Error = null;
                    if(oldPassword.text != user.password) {
                      oldPasswordError = 'La contraseña es incorrecta';
                    }
                    else {
                      oldPasswordError = null;
                    }

                  });

                  if(oldPassword.text != user.password) return;

                  int? retValue = await showDialog<int>(
                    context: context,
                    builder: (_) => AlertDialog(
                      title: const Text('Eliminar'),
                      content: const Text('¿Desea eliminar la cuenta?\nEste cambio es irreversible!'),
                      actions: <Widget>[
                        FilledButton(
                          onPressed: () async { 
                            context.pop(await ref.read(appUserProvider.notifier).statusDelete());
                          },
                          child: const Text('Eliminar'),
                        ),
                        OutlinedButton(
                          onPressed: () {
                            context.pop(-1);
                          },
                          child: const Text('Cancelar'),
                        ),
                      ],
                    ),
                  );

                  if(!context.mounted) return;
                  if(retValue == null || retValue < 0) return;

                  if(retValue > 0) {
                    showSnackBar(context, 'Cuenta eliminada!', 3000);
                    ref.watch(appUserProvider.notifier).update(name: '', password: '', status: 'logout');
                    context.go('login');
                  }
                  else {
                    showSnackBar(context, 'No se pudo eliminar la cuenta.', 3000);
                  }

                },
              ),
              Spacer(),
              FilledButton(
                child: Text('Aplicar'),
                onPressed: () async {

                  setState(() {

                    if(oldPassword.text != user.password) {
                      oldPasswordError = 'La contraseña es incorrecta';
                    }
                    else {
                      oldPasswordError = null;
                    }

                    if(newPassword1.text.isEmpty) {
                      newPassword1Error = 'La contraseña nueva no puede estar vacía!';
                    }
                    else {
                      newPassword1Error = null;
                    }

                    if(newPassword2.text != newPassword1.text) {
                      newPassword2Error = 'Las contraseñas no coinciden';
                    }
                    else {
                      newPassword2Error = null;
                    }

                  });

                  if(oldPassword.text != user.password) return;
                  if(newPassword1.text.isEmpty) return;
                  if(newPassword1.text != newPassword2.text) return;

                  int retValue = await ref.read(appUserProvider.notifier).changePassword(newPassword1.text);
                  if(!context.mounted) return;
                  if(retValue > 0) {
                    oldPassword.clear();
                    newPassword1.clear();
                    newPassword2.clear();
                    showSnackBar(context, 'Contraseña cambiada!', 3000);
                  }
                  else {
                    showSnackBar(context, 'No se pudo cambiar la contraseña.', 3000);
                  }

                },
              ),
              const SizedBox(width: 25),
            ],
          )
        ],
      ),
      drawer: DrawerMenu(),
    );
  }
}
