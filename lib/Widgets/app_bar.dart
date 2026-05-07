
import 'package:flutter/material.dart';

class MyAppBar extends StatelessWidget implements PreferredSizeWidget {
  const MyAppBar({
    required GlobalKey<ScaffoldState> key,
  }) : _key = key;

  final GlobalKey<ScaffoldState> _key;

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      title: ListTile(
        title: Text('2 st 762',style: TextStyle(
          fontWeight: FontWeight.bold,
        ),),
        subtitle: Text('Phnom Penh'),
      ),
      // centerTitle: true,
      // leading: IconButton(
      //     onPressed: () {
      //       // Scaffold.of(context).openDrawer();
      //       _key.currentState!.openDrawer();
      //     },
      //     icon: const Icon(Icons.line_weight,)),
      // leadingWidth: 20,
      actions: [
        Icon(Icons.favorite),
        SizedBox(width: 10,),
        Icon(Icons.shopping_basket),
        SizedBox(width: 10,),
      ],
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(50);
}