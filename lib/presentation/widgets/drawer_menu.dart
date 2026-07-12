import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:parcial_1/presentation/providers/app_user_provider.dart';

class DrawerMenu extends ConsumerWidget {
  const DrawerMenu({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    //final localUser = ref.watch(appUserProvider);
    final colorScheme = Theme.of(context).colorScheme;

    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: BoxDecoration(
              color: colorScheme.primaryContainer
            ),
            child: Column(
              children: [
                Image.network(
                  'https://raw.githubusercontent.com/kalibrado/js-avatars-images/main/images/Prime Video/adult-9.png?raw=true', 
                  width: 100,
                  height: 100,
                  fit: BoxFit.cover,
                ),
                const SizedBox(height: 10),
                Text(ref.watch(appUserProvider.notifier).getDisplayName()),
              ],
            ),
          ),
          ListTile(
            title: const Text('Home'),
            leading: const Icon(Icons.house),
            onTap: () {
              context.go('home');
            }
          ),
          ListTile(
            title: const Text('Noticias'),
            leading: const Icon(Icons.newspaper),
            onTap: () {
                context.go('/news');
            },
          ),
          ListTile(
            title: const Text('Cuenta'),
            leading: const Icon(Icons.person),
            onTap: () {
                context.go('profile');
            },
          ),
          ListTile(
            title: const Text('Configuración'), 
            leading: const Icon(Icons.settings),
            onTap: () {
              context.go('settings');
            },
          ),
          ListTile(
            title: const Text('Cerrar sesión'),
            leading: const Icon(Icons.exit_to_app),
            onTap: () async {
              await FirebaseAuth.instance.signOut();
              ref.watch(appUserProvider.notifier).logout();
              if (!context.mounted) return;
              context.go('login');
            },
          ),
        ],
      ),
    );
  }
}