import 'package:flutter/material.dart';

/* the purpose of this syntax is to import the flutter material design library widgets
* tools for building the material design ui (google design system)


import - dart keyword to include external libraries
package:flutter - refers to the material package that comes with further

* this is essential for building flutter apps w/ a standard UI
* */

void main (){ // entry point of a flutter app
  runApp(const MyApp()); // runApp() that initialize the app and attached the root widget(MyApp) to the screen,
  //creates an instance of the MyApp widget, that marked cont for compile-time (immutable)
}

class MyApp extends StatelessWidget{
  //MyApp is a custom class that extends StatelessWidget
  //statelesswidget - base class for widgets that do not hold mutable state
  const MyApp ({super.key}); //constructor

  @override
  Widget build(BuildContext context) {
    return MaterialApp(// app structure
      title: 'Hello flutter',
      theme: ThemeData(
        primarySwatch: Colors.red,
      ),
      home: const MyHomePage(), //initial screen
    );

  }


}


class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hello Flutter app'),
      ),
      body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.network('assets/poster2.png',
                width:700,
                height: 700,),

              const SizedBox(height: 5),
              const Text(
                  'OVERLORD THE SACRED KINGDOM',
                  style: TextStyle(fontSize: 24)
              ),
            const Text('After twelve years of playing his favorite MMORPG game, Momonga logs in for the last time only to find himself transported into its world playing it indefinitely.'
                ' Throughout his adventures, his avatar ascends to the title of Sorcerer King Ains Ooal Gown.'
                ' Once prosperous but now on the brink of ruin, The Sacred Kingdom enjoyed years of peace after construction of an enormous wall protecting them from neighboring invasions.'
                ' But, one day this comes to an end when the Demon Emperor Jaldabaoth arrives with an army of villainous demi-humans.'
                ' Fearing invasion of their own lands, the neighboring territory of the Slane Theocracy is forced to beg their enemies at the Sorcerer Kingdom for help', style: TextStyle(fontSize: 20),)
            ],
          )
      ),
    );
  }

}