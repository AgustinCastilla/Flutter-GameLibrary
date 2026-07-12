import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:parcial_1/models/local_config.dart';
import 'package:parcial_1/presentation/providers/app_localconfig_provider.dart';
import 'package:parcial_1/presentation/widgets/custom_incdec_listtile.dart';
import 'package:parcial_1/presentation/widgets/drawer_menu.dart';

class SettingsScr extends ConsumerStatefulWidget {
  const SettingsScr({super.key});

  @override
  ConsumerState<SettingsScr> createState() => _SettingsScrState();
}

class _SettingsScrState extends ConsumerState<SettingsScr> {

  bool darkMode = true;

  @override
  Widget build(BuildContext context) {

    final textStyle = Theme.of(context).textTheme;

    final localConfig = ref.watch(appConfigProvider);
    final localConfigNotifier = ref.watch(appConfigProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Configuración'),
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          CustomIncDecListTile(
            title: Text('Juegos por página: ${localConfig.listPaging}', style: textStyle.titleLarge),
            onMinusPressed: () {
              setState(() {
                localConfigNotifier.decreaseListPaging();
              });
            },
            onPlusPressed: () {
              setState(() {
                localConfigNotifier.increaseListPaging();
              });
            },
          ),
          const SizedBox(height: 20),
          ListTile(
            title: Text('Modo noche', style: textStyle.titleLarge),
            trailing: Switch(
              padding: EdgeInsetsGeometry.all(-5),
              value: localConfig.darkMode,
              onChanged: (bool value) {
                setState(() {
                  localConfigNotifier.setDarkMode(value);
                });
              },
              activeThumbColor: const Color.fromARGB(255, 51, 102, 223),
              inactiveThumbColor: const Color.fromARGB(255, 223, 134, 51),
            ),
          ),
          const SizedBox(height: 20),
          ListTile(
            title: Text('Color del sistema', style: textStyle.titleLarge, textAlign: TextAlign.left),
            trailing: Container(
              height: 50,
              width: 50,
              decoration: BoxDecoration(
                color: colors[localConfig.colorIndex],
                borderRadius: BorderRadius.circular(5),
                border: Border.all(
                  color: Colors.black38,
                  width: 2,
                ),
              ),
              child: Center(
                child: Text('${localConfig.colorIndex}', style: textStyle.titleLarge, textAlign: TextAlign.center)
              )
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: GridView.builder(
              itemCount: colors.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                crossAxisSpacing: 10.0,
                mainAxisSpacing: 10.0,
              ),
              padding: const EdgeInsets.all(16.0), 
              itemBuilder: (context, index) {
                return GestureDetector(
                  onTap: (() {
                    localConfigNotifier.setThemeColor(index);
                  }),
                  child: Container(
                    decoration: BoxDecoration(
                      color: colors[index],
                      borderRadius: BorderRadius.circular(5),
                      border: Border.all(
                        color: Colors.black38,
                        width: 2,
                      ),
                    ),
                    child: Center(child: Text('$index')),
                  ),
                );
              },
            ),
          ),
        ],
      ),
      drawer: DrawerMenu(),
    );
  }
}