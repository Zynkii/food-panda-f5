import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:food_panda/search_screen.dart';

import 'Widgets/app_bar.dart' show MyAppBar;
import 'Widgets/my_drawer.dart';
import 'Widgets/restaurant_card.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {

    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.pink,
      )
    );
    return MaterialApp(
      title: 'Flutter Demo',
      themeMode: ThemeMode.system,
      theme: ThemeData(
           colorScheme: ColorScheme.fromSeed(seedColor: Colors.pink),
        // useMaterial3: true,
       // colorScheme: Colors.deepOrange,
        primaryColor: Colors.pink,
        primarySwatch: Colors.pink,
        appBarTheme: const AppBarTheme(
          iconTheme: IconThemeData(color: Colors.pink),
        ),
        scaffoldBackgroundColor: Colors.grey.shade100,
        textTheme: Theme.of(context).textTheme.apply(
          fontFamily: 'Poppins',
        )
      ),
      darkTheme:ThemeData(
          colorScheme: .fromSeed(seedColor: Colors.deepOrange),
          // useMaterial3: true,
          // colorScheme: Colors.deepOrange,
          scaffoldBackgroundColor: Colors.grey.shade100,
          textTheme: Theme.of(context).textTheme.apply(
            fontFamily: 'Poppins',
          )
      ),
      home: const MyHomePage(title: 'Flutter Demo Home'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final GlobalKey<ScaffoldState> _key = GlobalKey();

  var cardStyle = BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(15),
  );


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _key,
      appBar: MyAppBar(key: _key),
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            automaticallyImplyLeading: false,
            expandedHeight: 60,
            flexibleSpace: FlexibleSpaceBar(
              // title: Text('Flexible Space Bar'),
              background: Container(
               padding: const EdgeInsets.only(
                 left: 10,right: 10,top: 5,bottom: 5,
               ) ,
                color: Colors.pinkAccent,
                child: InkWell(
                  onTap: (){
                    Navigator.push(context,
                    MaterialPageRoute(
                        builder: (context)=> SearchScreen())
                    );
                  },
                  child: Container(
                    decoration: BoxDecoration(
                        color: Colors.white,
                      borderRadius: BorderRadius.circular(30)
                    ),
                    child: const Row(
                      children: [
                        SizedBox(width: 15,),
                        Icon(Icons.search),
                        SizedBox(width: 10,),
                        Text('Search for shops & resturants'),
                      ],
                    ),
                  ),
                ),
              )
            ),
             backgroundColor: Colors.transparent,
          ),
          // SliverList(
          //     delegate: SliverChildBuilderDelegate(
          //       (context, index) => ListTile(
          //         tileColor: (index %2 == 0) ? Colors.greenAccent : Colors.blueAccent,
          //         title: Text('Index $index',
          //         style:const TextStyle(fontWeight: FontWeight.bold),
          //         ),
          //       ),
          //       childCount: 30
          //    )
          // )
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(15.0),
              child: Container(
                width: double.infinity,
                height: 200,
                decoration: cardStyle,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(
                        top: 15,
                        left: 15,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Food delivery",
                            style: TextStyle(fontWeight: FontWeight.bold,fontSize: 25),

                          ),
                          Text("Order food you love"),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(5.0),
                      child: Column(
                        verticalDirection: VerticalDirection.up,
                        children: [
                          SizedBox(
                              width:150,
                              height: 150,
                              child: Image.asset('assets/images/pngegg (6).png'))
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: 300,
                    margin: EdgeInsets.symmetric(horizontal: 15),
                    decoration: cardStyle,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Shop',
                                  style: TextStyle(fontWeight: FontWeight.bold,fontSize: 25)
                              ),
                              Text('Groceries and more')
                            ],
                          ),
                        ),
                        Align(
                          alignment: Alignment.bottomRight,
                          child: Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: SizedBox(
                                width: 120,
                                height: 120,
                                child: Image.asset('assets/images/pngegg (5).png')),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    height: 300,
                    margin: EdgeInsets.symmetric(horizontal: 15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          flex: 4,
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 8), // ✅ spacing added
                            padding: const EdgeInsets.all(10),
                            decoration: cardStyle,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('Pick-up',
                                    style: TextStyle(fontWeight: FontWeight.bold,fontSize: 22)
                                ),
                                Text('Up to 50% off'),
                                const Spacer(),
                                Align(
                                  alignment: Alignment.bottomRight,
                                  child: Padding(
                                    padding: const EdgeInsets.all(7.0),
                                    child: SizedBox(
                                        width: 90,
                                        height: 90,
                                        child: Image.asset('assets/images/pngegg (5).png')),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 2,
                          child:Container(
                            margin: EdgeInsets.only(top: 7),
                            decoration: cardStyle,
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('pandashop',
                                  style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16),
                                  ),
                                  SizedBox(height: 4),
                                  Text('Express'),
                                  Text('Delivery'),
                                  Align(
                                    alignment: Alignment.bottomRight,
                                    child: SizedBox(
                                        width: 10,
                                        height: 10,
                                        child: Image.asset('assets/images/pngegg (5).png')),
                                  ),



                                ],

                              ),
                            ),

                          ),
                          ),
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
          SliverToBoxAdapter(
            child: Container(
                margin: EdgeInsets.only(left: 15, top: 10),
                child: Text('Recommended for you', style:
                  TextStyle(fontWeight: FontWeight.bold,
                    fontSize: 20
                  ),
                )) ,
          ),
          SliverToBoxAdapter(
              child: Container(
                margin: EdgeInsets.only(left: 15, right: 15, top: 15),
                height: 350,
                child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: 10,
                    itemBuilder: (context, index) {
                      return RestaurantCard();
                    }),
              ),
            ),
          SliverToBoxAdapter(
            child: Container(
              margin: EdgeInsets.all(15),
              padding: EdgeInsets.only(left: 15,right: 15),
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                border: Border.all(width: 2,color: Colors.black12)
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Become a pro',
                          style: TextStyle(fontSize: 22,fontWeight: FontWeight.bold),
                        ),
                        Text('and get exlusive deals')
                      ],
                  ),
                  Transform.rotate(
                    angle: -0.1,
                    child: Image.network('https://miro.medium.com/v2/resize:fit:1400/1*u7FtKnh0YEUs9uY1oOR_6g.png',
                    width: 110,height: 90,),
                  ),
                ],
              ),
            ),
          )
        ],
      ),
      drawer: MyDrawer() ,
      // floatingActionButton: FloatingActionButton(
      //   onPressed: _incrementCounter,
      //   tooltip: 'Increment',
      //   child: const Icon(Icons.add),
      // ),
    );
  }
}




