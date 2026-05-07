
import 'package:flutter/material.dart';

class MyDrawer extends StatelessWidget {
  const MyDrawer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: MediaQuery.of(context).size.width*0.85,
      child: ListView(
        children:  [
          UserAccountsDrawerHeader(
              currentAccountPicture: ClipRRect(
                  borderRadius: BorderRadius.circular(60),
                  child: Image.network('https://downloadr2.apkmirror.com/wp-content/uploads/2023/02/93/63eb75b425f71.png')),
              currentAccountPictureSize: const Size.square(65),
              accountName: null,
              accountEmail: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment:MainAxisAlignment.center,
                    children: [
                      Text('Rith Chanvibol'),
                      Text('Personal Account')
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: ElevatedButton(onPressed: (){}, child: Text('Swtich')),
                  )
                ],
              )),
          // DrawerHeader(child: Text('This is the header')),

          const ListTile(title: Text("Option 1"),leading: Icon(Icons.home),),
          const ListTile(title: Text("Option 1"),leading: Icon(Icons.home),),
          const ListTile(title: Text("Option 1"),leading: Icon(Icons.home),),
          const ListTile(title: Text("Option 1"),leading: Icon(Icons.home),),
          const ListTile(title: Text("Option 1"),leading: Icon(Icons.home),),
          const ListTile(title: Text("Option 1"),leading: Icon(Icons.home),),

        ],
      ),
    );
  }
}
