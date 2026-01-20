import 'package:first_app/data/classes/route_names.dart';
import 'package:first_app/data/constants.dart';
import 'package:first_app/data/riverpod_data.dart';
import 'package:first_app/views/pages/home_page.dart';
import 'package:first_app/views/pages/profile_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'widgets/navbar_widget.dart';


class WidgetTree extends ConsumerWidget {
  const WidgetTree({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Slim First Flutter App'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () async {
              ref.read(themeMode.notifier).changeBrightness();
              final SharedPreferences prefs = await SharedPreferences.getInstance();
              await prefs.setBool(KConstants.themeModeKey, ref.read(themeMode).isLightMode);
            },
            icon: Icon(ref.watch(themeMode).isLightMode ? Icons.dark_mode : Icons.light_mode),
          ),
          IconButton(
            onPressed: () {
                context.goNamed(RouteNames.settings);
            },
            icon: Icon(Icons.settings),
          ),
        ],
      ),
      body: IndexedStack(
        index: WidgetTreePages.pages.indexOf(ref.watch(selectedPage).selectedPage),
        children: [
          HomePage(),
          ProfilePage(),
        ],
      ),
      //body: context.goNamed(ref.watch(selectedPage).selectedPage),
      bottomNavigationBar: NavbarWidget(),
    );
  }
}
      