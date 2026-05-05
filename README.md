# Neumorphic Calculator 

A **fully customizable, developer-friendly neumorphic calculator t** for Flutter.
Built with clean architecture, stateless widgets, and flexible controller-based logic.

---

## ✨ Features

* 🎨 Beautiful **Neumorphic UI**
* ⚡ **Plug & Play** (minimal setup)
* 🧠 Built-in calculator logic (with `math_expressions`)
* 🔙 Backspace & Clear support
* 📳 Optional **Haptic Feedback**
* 🎯 **Custom Buttons Layout**
* 🌗 Light & Dark Theme
* 🔥 Highly **Customizable**
* 🧩 Stateless + Controller-based architecture

---

## 🎥 Demo

https://github.com/user-attachments/assets/8233d700-cfc3-4331-bc86-9d8a186b04c2

---

## 📦 Installation

### 🔹 Local (for development)

```yaml
dependencies:
  flutter_neumorphic_calculator:
    path: ../
```

### 🔹 From pub.dev (after publish)

```yaml
dependencies:
  flutter_neumorphic_calculator: ^1.0.0
```

Then run:

```bash
flutter pub get
```

---

## 🚀 Basic Usage

```dart
import 'package:flutter_neumorphic_calculator/flutter_neumorphic_calculator.dart';

final controller = CalculatorController();

NeumorphicCalculator(
  controller: controller,
);
```

---

## 🎨 Dark Theme Example

```dart
NeumorphicCalculator(
  controller: controller,
  theme: NeumorphicCalculatorTheme.dark(),
);
```

---

## 🔥 Advanced Usage

```dart
NeumorphicCalculator(
  controller: controller,

  theme: NeumorphicCalculatorTheme.dark(),

  onResult: (value) {
    print("Result: $value");
  },

  buttons: [
    "C","⌫","%","/",
    "7","8","9","*",
    "4","5","6","-",
    "1","2","3","+",
    "0",".","=",
  ],

  showDisplay: true,
  enableHaptic: true,
  enableLongPressClear: true,

  operatorColor: Colors.orange,
  numberColor: Colors.white,
);
```

---

## 🧠 Controller Usage

```dart
final controller = CalculatorController();

// Access values
controller.input.value;
controller.output.value;

// Access history
controller.history;
```

---

## 🎯 Customization Options

| Property               | Description               |
| ---------------------- | ------------------------- |
| `theme`                | Custom neumorphic theme   |
| `buttons`              | Custom button layout      |
| `onResult`             | Callback when "=" pressed |
| `enableHaptic`         | Enable vibration          |
| `enableLongPressClear` | Long press to clear       |
| `operatorColor`        | Operator button color     |
| `numberColor`          | Number button color       |
| `showDisplay`          | Show/hide display         |

---

## 🧩 Architecture

* Stateless UI components
* Controller-driven logic
* Modular structure
* Easy to extend

---

## 📁 Folder Structure

```
lib/
├── flutter_neumorphic_calculator.dart
└── src/
    ├── core/
    │   └── controller.dart
    ├── widgets/
    │   ├── calculator.dart
    │   ├── button.dart
    │   └── display.dart
    └── models/
        └── model.dart
```

---

## 📄 License

MIT License

Copyright (c) Excelsior Technologies

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all
copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
SOFTWARE.

