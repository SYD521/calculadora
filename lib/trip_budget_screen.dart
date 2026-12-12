import 'package:material_ui/material_ui.dart';

// Pantalla principal con estado para calcular el presupuesto del viaje.
class TripBudgetScreen extends StatefulWidget {
  const TripBudgetScreen({super.key});

  // aqui usamos => para indicar que la función es simple y solo retorna un valor.
  // equivale a escribir State<TripBudgetScreen> createState() {
  //  return _TripBudgetScreenState();
  // }
  @override
  State<TripBudgetScreen> createState() => _TripBudgetScreenState();
}

// Estado de la pantalla TripBudgetScreen, donde se maneja la lógica y la interfaz.
class _TripBudgetScreenState extends State<TripBudgetScreen> {
  // Controladores para leer y limpiar el texto de cada campo.
  final TextEditingController _controladorHospedaje = TextEditingController();
  final TextEditingController _controladorAlimentacion =
      TextEditingController();

  // Variables de estado para mostrar el resultado o mensaje de error.
  String _mensajeResultado = '';
  bool _esError = false; // le ponemos false para que no muestre error al inicio

  // Libera la memoria de los controladores cuando la pantalla se destruye.
  @override
  void dispose() {
    _controladorHospedaje.dispose();
    _controladorAlimentacion.dispose();
    super.dispose();
  }

  // Valida las entradas y calcula el presupuesto según la cantidad de días.
  void _calcularPresupuesto({required int dias}) {
    final String textoHospedaje = _controladorHospedaje.text.trim();
    final String textoAlimentacion = _controladorAlimentacion.text.trim();

    // Verifica que ambos campos tengan contenido.
    if (textoHospedaje.isEmpty || textoAlimentacion.isEmpty) {
      setState(() {
        _mensajeResultado = 'Por favor, ingresa ambos costos diarios.';
        _esError = true;
      });
      return;
    }

    // Convierte el texto a número decimal de forma segura.
    final double? costoHospedaje = double.tryParse(textoHospedaje);
    final double? costoAlimentacion = double.tryParse(textoAlimentacion);

    // Verifica que ambos valores sean números válidos.
    if (costoHospedaje == null || costoAlimentacion == null) {
      setState(() {
        _mensajeResultado =
            'Ingresa valores numéricos válidos (usa punto para decimales).';
        _esError = true;
      });
      return;
    }

    // Evita cálculos con números negativos.
    if (costoHospedaje < 0 || costoAlimentacion < 0) {
      setState(() {
        _mensajeResultado = 'Los costos no pueden ser valores negativos.';
        _esError = true;
      });
      return;
    }

    // Realiza la suma diaria y multiplica por los días solicitados.
    final double totalDiario = costoHospedaje + costoAlimentacion;
    final double total = totalDiario * dias;
    final String etiqueta = dias == 1 ? '1 día' : 'semana (7 días)';

    // Actualiza la interfaz con el resultado formateado a 2 decimales.
    setState(() {
      _mensajeResultado =
          'Gasto total estimado para $etiqueta: \$${total.toStringAsFixed(2)}';
      _esError = false;
    });
  }

  // Limpia los campos de texto y borra el mensaje en pantalla.
  void _limpiarCampos() {
    _controladorHospedaje.clear();
    _controladorAlimentacion.clear();
    setState(() {
      _mensajeResultado = '';
      _esError = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Estructura principal de la pantalla con barra superior y cuerpo.
    // tratamos de cumplir la estructura del body recomendada por el Ing.
    return Scaffold(
      appBar: AppBar(
        title: const Text('Presupuesto de Viaje'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Título de la sección.
                const Text(
                  'Calculadora de Presupuesto Diario y Semanal',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),

                // Campo de entrada para el costo diario de hospedaje.
                TextField(
                  controller: _controladorHospedaje,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: const InputDecoration(
                    labelText: 'Costo diario de hospedaje',
                    hintText: 'Ej. 45.50',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 16),

                // Campo de entrada para el costo diario de alimentación.
                TextField(
                  controller: _controladorAlimentacion,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: const InputDecoration(
                    labelText: 'Costo diario de alimentación',
                    hintText: 'Ej. 25.00',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 20),

                // Botón para calcular el gasto de 1 día.
                FilledButton(
                  onPressed: () => _calcularPresupuesto(dias: 1),
                  child: const Text('Calcular 1 día'),
                ),
                const SizedBox(height: 12),

                // Botón para calcular el gasto de 7 días.
                FilledButton(
                  onPressed: () => _calcularPresupuesto(dias: 7),
                  child: const Text('Calcular semana (7 días)'),
                ),
                const SizedBox(height: 12),

                // Botón para limpiar los campos y el resultado.
                OutlinedButton(
                  onPressed: _limpiarCampos,
                  child: const Text('Limpiar'),
                ),
                const SizedBox(height: 24),

                // Tarjeta de resultado: solo se muestra si hay un mensaje.
                if (_mensajeResultado.isNotEmpty)
                  _TarjetaResultado(
                    mensaje: _mensajeResultado,
                    esError: _esError,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Widget reutilizable para mostrar el resultado o error dentro de una tarjeta.
class _TarjetaResultado extends StatelessWidget {
  const _TarjetaResultado({
    required this.mensaje,
    required this.esError,
  });

  final String mensaje;
  final bool esError;

  @override
  Widget build(BuildContext context) {
    final ColorScheme esquemaColores = Theme.of(context).colorScheme;

    return Card(
      color: esError
          ? esquemaColores.errorContainer
          : esquemaColores.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Text(
          mensaje,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: esError
                ? esquemaColores.onErrorContainer
                : esquemaColores.onPrimaryContainer,
          ),
        ),
      ),
    );
  }
}
