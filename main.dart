import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.light;

  void _setLightTheme() {
    setState(() {
      _themeMode = ThemeMode.light;
    });
  }

  void _setDarkTheme() {
    setState(() {
      _themeMode = ThemeMode.dark;
    });
  }

  @override
  Widget build(BuildContext context) {
    const appName = 'GeeksForGeeks';

    return MaterialApp(
      title: appName,
      themeMode: _themeMode,
      theme: ThemeData(
        brightness: Brightness.light,
        primaryColor: Colors.green,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.green,
          secondary: Colors.deepOrangeAccent,
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Colors.red,
        ),
        appBarTheme: const AppBarTheme(
          foregroundColor: Colors.white,
          backgroundColor: Colors.green,
        ),
        fontFamily: 'Georgia',
        textTheme: const TextTheme(
          displayLarge:
              TextStyle(fontSize: 72.0, fontWeight: FontWeight.bold),
          titleLarge:
              TextStyle(fontSize: 28.0, fontWeight: FontWeight.bold),
          bodyMedium: TextStyle(fontSize: 16.0, fontFamily: 'Hind'),
        ),
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          secondary: Colors.amber,
          brightness: Brightness.dark,
        ),
        appBarTheme: const AppBarTheme(
          foregroundColor: Colors.white,
          backgroundColor: Colors.deepPurple,
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: Colors.teal,
        ),
        textTheme: const TextTheme(
          titleLarge: TextStyle(
              fontSize: 28.0, fontWeight: FontWeight.bold, color: Colors.amber),
          bodyMedium: TextStyle(fontSize: 16.0, fontFamily: 'Hind'),
        ),
      ),
      debugShowCheckedModeBanner: false,
      home: MyHomePage(
        title: appName,
        setLightTheme: _setLightTheme,
        setDarkTheme: _setDarkTheme,
      ),
    );
  }
}

class MyHomePage extends StatelessWidget {
  final String title;
  final VoidCallback setLightTheme;
  final VoidCallback setDarkTheme;

  const MyHomePage({
    super.key,
    required this.title,
    required this.setLightTheme,
    required this.setDarkTheme,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        centerTitle: true,
        elevation: 4,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.secondary.withOpacity(0.2),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Theme.of(context).shadowColor.withOpacity(0.2),
                    blurRadius: 8,
                    offset: const Offset(2, 4),
                  ),
                ],
              ),
              child: Text(
                'HELLO, I AM SAMANTHA DAÑELLE!!',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
            const SizedBox(height: 40),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton.icon(
                  onPressed: setLightTheme,
                  icon: const Icon(Icons.wb_sunny, color: Colors.orange),
                  label: const Text("Light Mode"),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 12),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                ),
                const SizedBox(width: 20),
                ElevatedButton.icon(
                  onPressed: setDarkTheme,
                  icon: const Icon(Icons.nights_stay, color: Colors.white),
                  label: const Text("Dark Mode"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 12),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                ),
              ], // end Row children
            ), // end Row
          ], // end Column children
        ), // end Column
      ), // end Center
    ); // end Scaffold
  }
} // end MyHomePage