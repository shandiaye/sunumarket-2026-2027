import 'dart:async';
import 'package:material_ui/material_ui.dart';
import '../home/home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
void initState() {
  super.initState();
  WidgetsBinding.instance.addPostFrameCallback((_) { //cela vet die 'après que le premier ecran ait ete dessine fais ceci , Cela garantit que la navigation vers l'écran d'accueil se produira après que le splash screen a été affiché pendant 2 secondes.
    Timer(const Duration(seconds: 2), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const HomeScreen()),
      );
    });
  });
}

  @override
Widget build(BuildContext context) {
  final largeur = MediaQuery.of(context).size.width;

  return Scaffold(
    backgroundColor: Colors.white,
    body: Center(
      child: Image.asset('assets/images/logo.png', width: largeur * 0.85),
    ),
  );
}
}