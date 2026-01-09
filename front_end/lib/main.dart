import 'package:flutter/material.dart';
import 'package:front_end/Pages/HelpLineScreen.dart';
import 'package:front_end/Pages/Hmap.dart';
import 'package:front_end/Pages/Home.dart';
import 'package:front_end/Pages/Noti.dart';
import 'package:front_end/Pages/Profile.dart';
import 'package:front_end/Pages/Registar.dart';
import 'package:front_end/Pages/Request.dart';
import 'package:front_end/Pages/Search.dart';
import 'package:front_end/Pages/SignUp.dart';
import 'package:front_end/Pages/SplashSCreen.dart';
import 'package:front_end/Pages/UserProfile.dart';
import 'package:front_end/Provider/userProvider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => Userprovider())],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      // home: const MyHomePage(title: 'Flutter Demo Home Page'),
      initialRoute: '/',
      routes: {
        '/': (context) => Splashscreen(),
        '/home': (context) => MyHomePage(title: " "),
        '/login': (context) => Registar(),
        '/register': (context) => Signup(),
        '/profile': (context) => Profile(),
        '/search': (context) => Search(),
        '/Home': (context) => Home(),
        '/userprofile': (context) => Userprofile(),
        '/request': (context) => Request(),
        '/notification': (context) => Noti(),
        '/helpline': (context) => HelpLineScreen(),
      },
    );
  }
}

class wrapper extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final user = Provider.of<Userprovider>(context);

    // print(user.token);
    if (user.token == null) {
      return Registar();
    } else {
      return Home();
    }
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return Scaffold(body: wrapper());
  }
}
