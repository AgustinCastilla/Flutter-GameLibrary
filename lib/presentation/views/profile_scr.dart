import 'dart:io';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:parcial_1/presentation/providers/app_localconfig_provider.dart';
import 'package:parcial_1/presentation/providers/app_user_provider.dart';
import 'package:parcial_1/presentation/widgets/custom_incdec_listtile.dart';
import 'package:parcial_1/presentation/widgets/custom_input_text.dart';
import 'package:parcial_1/presentation/widgets/drawer_menu.dart';
import 'package:parcial_1/presentation/widgets/error_dialog.dart';
import 'package:parcial_1/presentation/widgets/profile_picture.dart';
import 'package:parcial_1/presentation/widgets/snack_bar.dart';

class ProfileScr extends ConsumerStatefulWidget {
  const ProfileScr({super.key});

  @override
  ConsumerState<ProfileScr> createState() => _ProfileScrState();
}

class _ProfileScrState extends ConsumerState<ProfileScr> {

  TextEditingController username = TextEditingController();

    final TextEditingController inputUsername = TextEditingController();
    String? inputUsernameError;

    bool uploadingPhoto = false;

  @override
  Widget build(BuildContext context) {
    
    final localUser = ref.watch(appUserProvider);
    final localUserNotifier = ref.watch(appUserProvider.notifier);

    final appConfig = ref.watch(appConfigProvider);

    final textStyle = Theme.of(context).textTheme;
    final games = (localUser.games == null) ? 0 : localUser.games!.length;

    inputUsername.text = localUserNotifier.getDisplayName();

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
              Stack(
                children: [
                  ProfilePicture(),
                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: Container(
                      decoration: BoxDecoration(
                        color: appConfig.getThemeData().colorScheme.primaryContainer,
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                      ),
                      width: 40,
                      height: 40,
                      child: IconButton(
                        icon: const Icon(Icons.edit, size: 15, color: Colors.white),
                        constraints: const BoxConstraints(), // Removes default padding
                        padding: const EdgeInsets.all(8),
                        onPressed: () {
                          showModalBottomSheet<dynamic>(
                            isScrollControlled: true,
                            context: context,
                            builder: (BuildContext context) {
                              return Wrap(
                                children: [
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    //mainAxisSize: .min,
                                    children: <Widget>[
                                      const SizedBox(height: 10),
                                      ListTile(
                                        title: Text('Cámara', style: textStyle.titleLarge),
                                        leading: const Icon(Icons.camera_alt),
                                        onTap: () async {

                                          final picker = ImagePicker();
                                          final XFile? image = await picker.pickImage(source: ImageSource.camera);
                                          if(image == null) {
                                            if(!context.mounted) return;
                                            showErrorDialog(context, 'Error', 'Hubo un error con la cámara');
                                          }
                                          else {
                                            // Create a reference to Cloud location
                                            File file = File(image.path);
                                            if(!context.mounted) return;

                                            setState(() {
                                              uploadingPhoto = true;
                                            });
                                            if (context.canPop()) {
                                              context.pop();
                                            }

                                            await localUserNotifier.updatePhoto(file);

                                            setState(() {
                                              uploadingPhoto = false;
                                            });
                                          }

                                        },
                                      ),
                                      ListTile(
                                        title: Text('Galería', style: textStyle.titleLarge),
                                        leading: const Icon(Icons.photo),
                                        onTap: () async {

                                          final picker = ImagePicker();
                                          final XFile? image = await picker.pickImage(source: ImageSource.gallery);
                                          if(image == null) {
                                            if(!context.mounted) return;
                                            showErrorDialog(context, 'Error', 'Hubo un error con el archivo');
                                          }
                                          else {
                                            // Create a reference to Cloud location
                                            File file = File(image.path);
                                            if(!context.mounted) return;

                                            setState(() {
                                              uploadingPhoto = true;
                                            });
                                            if (context.canPop()) {
                                              context.pop();
                                            }

                                            await localUserNotifier.updatePhoto(file);

                                            setState(() {
                                              uploadingPhoto = false;
                                            });
                                          }

                                        },
                                      ),
                                      ?(localUserNotifier.isLogedWithGoogle() && localUserNotifier.userHaveCustomPhoto()) ?
                                        ListTile(
                                          title: Text('Restaurar', style: textStyle.titleLarge),
                                          leading: const Icon(Icons.restore_sharp),
                                          onTap: () async {
                                            await localUserNotifier.restoreGooglePhoto();
                                            if(!context.mounted) return;
                                            if (context.canPop()) {
                                              context.pop();
                                            }
                                          },
                                        )
                                        : null,
                                      const SizedBox(height: 50),
                                    ],
                                  ),
                                ],
                              );
                            },
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 20),
              Column(children: [
                Text(localUserNotifier.getDisplayName(), style: textStyle.headlineLarge),
                Text('Juegos guardados: $games', style: textStyle.titleMedium),
              ]),
              Spacer(),
            ]),
          ),
          if(uploadingPhoto) ...[
            SizedBox(
              width: 380, // Limits the width
              child: LinearProgressIndicator(
              ),
            ),
            SizedBox(height: 10),
            Text('Subiendo imagen (${localUser.bytesTransferred} de ${localUser.totalBytes} bytes)...'),
          ],
          Divider(),
          const SizedBox(height: 20),
          CustomInputText(
            controller: inputUsername,
            label: 'Nombre de usuario',
            errorText: inputUsernameError,
            maxLength: 24,
            padding: EdgeInsetsGeometry.only(left: 15, right: 15, bottom: 10),
          ),
          CustomIncDecListTile(
            title: Text('Edad: ${localUser.age} años', style: textStyle.titleLarge),
            onMinusPressed: () {
              setState(() {
                localUser.age --;
                if(localUser.age < 10) {
                  localUser.age = 10;
                }
              });
            },
            onPlusPressed: () {
              setState(() {
                localUser.age ++;
                if(localUser.age > 99) {
                  localUser.age = 99;
                }
              });
            },
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              const SizedBox(width: 15),
              OutlinedButton(
                child: Text('Solicitar cambio de contraseña'),
                onPressed: () async {

                  FirebaseAuth.instance.sendPasswordResetEmail(email: localUser.user!.email!);
              
                  showDialog<int>(
                    context: context,
                    builder: (_) => AlertDialog(
                      title: const Text('Contraseña'),
                      content: const Text('Se ha enviado un email para continuar con el cambio de contraseña.'),
                      actions: <Widget>[
                        OutlinedButton(
                          onPressed: () {
                            if (context.canPop()) {
                              context.pop();
                            }
                          },
                          child: const Text('Aceptar'),
                        ),
                      ],
                    ),
                  );
              
                },
              ),
              Spacer(),
              FilledButton(
                child: Text('Aplicar'),
                onPressed: () async {

                  bool nameSuccess = false;
                  bool ageSuccess = false;

                  if(inputUsername.text.isNotEmpty) {
                    nameSuccess = await localUserNotifier.changeDisplayName(inputUsername.text);
                    ageSuccess = localUserNotifier.changeAge(localUser.age);
                  }

                  if(!context.mounted) return;
                  setState(() {
                    if(inputUsername.text.isEmpty) {
                      inputUsernameError = 'El nombre de usuario no puede estar vacío.';
                    }
                    else {
                      inputUsernameError = null;
                    }
                  });
                  if(nameSuccess && ageSuccess) {
                    showSnackBar(context, 'Cambios aplicados!', 3000);
                  }
                  else if(nameSuccess && !ageSuccess) {
                    showSnackBar(context, 'La edad no pudo ser cambiada!', 3000);
                  }
                  else if(!nameSuccess && ageSuccess) {
                    showSnackBar(context, 'El nombre no pudo ser cambiado!', 3000);
                  }
                  else {
                    showSnackBar(context, 'Los cambios no fueron aplicados!', 3000);
                  }

                },
              ),
              const SizedBox(width: 15),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              const SizedBox(width: 15),
              FilledButton(
                style: OutlinedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  foregroundColor: Colors.black87,
                ),
                child: Text('Eliminar cuenta'),
                onPressed: () async {
              
                  int? retValue = await showDialog<int>(
                    context: context,
                    builder: (_) => AlertDialog(
                      title: const Text('Eliminar'),
                      content: const Text('¿Desea eliminar la cuenta?\nEste cambio es irreversible!'),
                      actions: <Widget>[
                        FilledButton(
                          onPressed: () {
                            context.pop(1);
                          },
                          child: const Text('Eliminar'),
                        ),
                        OutlinedButton(
                          onPressed: () {
                            context.pop(0);
                          },
                          child: const Text('Cancelar'),
                        ),
                      ],
                    ),
                  );
                  
                  if(!context.mounted) return;
                  if(retValue == null || retValue <= 0) {
                    return;
                  } else {
                    localUserNotifier.delete();
                    showSnackBar(context, 'Cuenta eliminada!', 3000);
                    context.go('login');
                  }
              
                },
              ),
              Spacer(),
            ],
          ),
          const SizedBox(height: 20),
        ],
      ),
      drawer: DrawerMenu(),
    );
  }
}
