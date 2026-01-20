import 'package:first_app/data/classes/route_names.dart';
import 'package:first_app/data/riverpod_data.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class ProfilePage extends ConsumerWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: EdgeInsets.all(20.0),
      child: Column(
        children: [
          CircleAvatar(
            radius: 50.0,
            backgroundImage: AssetImage('assets/images/bg.jpg'),
          ),
          ListTile(
            title: Text('Logout'),
            onTap: () {
              ref.read(selectedPage.notifier).updateSelectedPage(RouteNames.home);
              context.goNamed(RouteNames.welcome);
            },
          ),
        ],
      ),
    );
  }
}
