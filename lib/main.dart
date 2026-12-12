import 'package:material_ui/material_ui.dart';

import 'trip_budget_screen.dart';

// Punto de entrada principal de la aplicación.
// Usamos => para indicar que la función es simple y solo retorna un valor.
// Equivale a escribir void main() {
//  runApp(const MyApp());
// }
void main() => runApp(const MyApp());

// Widget raíz de la aplicación (no cambia su estado interno).
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Configura el tema, título y la pantalla inicial de la app.
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Presupuesto de Viaje',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 226, 36, 233)),
      ),
      home: const TripBudgetScreen(),
    );
  }
}
