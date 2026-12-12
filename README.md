# Conversor Y Calculadora de Presupuesto de viaje (`calculadora_jd`) 📱

¡Hola! Soy **Daniel** 👋 👨‍💻, estudiante de Desarrollo de Software y fundador de **RoxMonTech** y **Prodisec**.

<div align="center">
<img width="800" alt="RoxMonTech Logo" src="./RoxMonTech.png" />
</div>

Este repositorio contiene el código fuente de una aplicación móvil desarrollada en **Flutter** que Crea una pantalla (StatefulWidget) llamada `TripBudgetScreen` que permite a un usuario calcular el costo estimado de un viaje diario a partir de dos valores numéricos y realizar dos operaciones relacionadas.

---

## ✨ Características del Proyecto

- **Entradas numéricas decimales:** Dos campos (`TextField`) con `OutlineInputBorder` y teclado decimal (`TextInputType.numberWithOptions(decimal: true)`) para ingresar el costo diario de hospedaje y alimentación.
- **Cálculo diario:** Botón **Calcular 1 día** que suma ambos costos (`hospedaje + alimentación`).
- **Cálculo semanal:** Botón **Calcular semana (7 días)** que proyecta el gasto total para 7 días (`(hospedaje + alimentación) * 7`).
- **Limpieza rápida:** Botón **Limpiar** que restablece ambos campos de texto y borra el resultado o mensaje en pantalla.
- **Validación segura:** Conversión con `double.tryParse` para evitar errores ante campos vacíos, texto no numérico o valores negativos, mostrando mensajes claros en una tarjeta (`_TarjetaResultado`).
- **Gestión de estado y ciclo de vida:** Uso limpio de `setState` y liberación de los `TextEditingController` en `dispose()`.
- Diseño limpio basado en Material Design (`material_ui`) con uso de `const` para optimizar reconstrucciones.

## 📂 Estructura del Código

```text
calculadora_jd/
├── explicacion.md
└── lib/
    ├── main.dart
    └── trip_budget_screen.dart
```

---

## 🚀 Cómo ejecutar el proyecto localmente

### Requisitos previos
- [Flutter SDK](https://docs.flutter.dev/get-started/install) (Dart SDK `^3.14.0`)
- Un emulador, dispositivo físico o navegador configurado.

### Pasos

1. **Clonar el repositorio:**
   ```bash
   git clone https://github.com/Eluzu/tarjeta_perfil_jd.git
   cd tarjeta_perfil_jd
   ```

2. **Instalar las dependencias:**
   ```bash
   flutter pub get
   ```

3. **Ejecutar la aplicación:**
   ```bash
   flutter run
   ```

4. **Ejecutar pruebas (opcional):**
   ```bash
   flutter test
   ```

---

## 👨‍💻 Sobre mí
- 🔭 Actualmente enfocado en la carrera de **Desarrollo de Software**.
- ☁️ Preparándome para la certificación **Azure Developer Associate**.
- 📈 Fundador de **RoxMonTech** y **Prodisec**.
- 🌿 Interesado en el desarrollo de soluciones tecnológicas para optimizar procesos en diferentes industrias (Proyecto **CannaAzure Ecuador**).
- 📫 GitHub: [Eluzu](https://github.com/Eluzu)