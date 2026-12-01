import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'providers/kost_provider.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => KostProvider(),
      child: const KostApp(),
    ),
  );
}

class KostApp extends StatelessWidget {
  const KostApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kost Finder',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: const Color.fromRGBO(46, 125, 107, 1),
        scaffoldBackgroundColor: const Color.fromRGBO(246, 248, 247, 1),
      ),
      home: const HomeScreen(),
    );
  }
}