import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:parcial_1/core/theme/app_theme.dart';
import 'package:parcial_1/presentation/providers/app_theme_provider.dart';
import 'package:parcial_1/presentation/providers/app_user_provider.dart';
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

    final isDark = ref.watch(appThemeProvider).isDark;
    final colorIndex = ref.watch(appThemeProvider).color;
    //final user = ref.watch(appUserProvider);
    int gamesPerPage = ref.watch(appUserProvider).listMaxShown;
    final textStyle = Theme.of(context).textTheme;
    //const List<Color> colorList = colors;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Configuración'),
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          ListTile(
              title: Text('Juegos por página: $gamesPerPage', style: textStyle.titleLarge),
              trailing: Wrap(children: [
                IconButton.outlined(
                  icon: const Icon(Icons.remove),
                  style: IconButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0))),
                  onPressed: () {
                    setState(() {
                      gamesPerPage --;
                      if(gamesPerPage > 50) gamesPerPage = 50;
                      ref.watch(appUserProvider.notifier).changePaging(gamesPerPage);
                    });
                  },
                ),
                IconButton.outlined(
                  icon: const Icon(Icons.add),
                  style: IconButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0))),
                  onPressed: () {
                    setState(() {
                      gamesPerPage ++;
                      if(gamesPerPage < 1) gamesPerPage = 1;
                      ref.watch(appUserProvider.notifier).changePaging(gamesPerPage);
                    });
                  },
                )
              ]),
          ),
          const SizedBox(height: 20),
          ListTile(
            title: Text('Modo noche', style: textStyle.titleLarge),
            trailing: Switch(
              padding: EdgeInsetsGeometry.all(-5),
              value: isDark,
              onChanged: (bool value) {
                setState(() {
                  ref.read(appThemeProvider.notifier).setThemeMode(!isDark);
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
                color: colors[colorIndex],
                borderRadius: BorderRadius.circular(5),
                border: Border.all(
                  color: Colors.black38,
                  width: 2,
                ),
              ),
              child: Center(
                child: Text('$colorIndex', style: textStyle.titleLarge, textAlign: TextAlign.center)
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
                    ref.read(appThemeProvider.notifier).setThemeColor(index);
                    ref.read(appUserProvider.notifier).changeColor(index);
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