
📄 README.txt — Flutter Todo List App
=====================================

📝 Project Description
----------------------
This Flutter application is a beautiful, animated Todo List app. It fetches data from a REST API, supports adding, editing, deleting, and filtering todos, supports dark mode, swipe gestures, and clean animations using flutter_animate.

---

🚀 Getting Started
------------------

📦 Prerequisites:
- Flutter SDK (3.10+)
- Dart SDK (comes with Flutter)
- Android Studio / VS Code (with Flutter & Dart plugins)
- Android Emulator or a physical Android device

Verify setup:
    flutter doctor

---

📁 Project Structure
--------------------

lib/
│
├── main.dart                 # Entry point with theme switch logic
├── models/
│   └── todo.dart             # Todo model class
├── services/
│   └── todo_service.dart     # Fetch todos from REST API
├── screens/
│   └── todo_list_screen.dart # Main UI logic, filtering, and state
├── widgets/
│   ├── todo_item.dart        # Individual todo UI, animation, swipe-to-delete
│   └── add_todo_form.dart    # Input form to add a new todo
└── theme/
    └── theme.dart            # Light and dark theme styles

---

🌲 Widget Tree Overview
------------------------

MaterialApp
└── TodoListScreen
    ├── AppBar (title, theme toggle)
    ├── ElevatedButton (Add Todo)
    ├── FilterChips (All, Done, Not Done)
    ├── AddTodoForm (TextField, Submit/Cancel)
    └── ListView.builder
        └── TodoItem (Dismissible)
            ├── IconButton (checkbox toggle)
            ├── AnimatedDefaultTextStyle (title)
            └── IconButtons (edit, delete)

---

⚙️ How to Run the App
----------------------

1. Clone or Extract:
    - Unzip the .zip file OR:
      git clone <your-repo-url>

2. Install dependencies:
    flutter pub get

3. Run on emulator or device:
    flutter run

---

🌐 Features
-----------

✅ Fetch todos from API (jsonplaceholder.typicode.com)  
✅ Add, Edit, and Delete Todos  
✅ Confirmation dialog before deleting  
✅ Filter buttons: All / Done / Not Done  
✅ Dark Mode toggle  
✅ Swipe to delete gesture  
✅ Entry & exit animations (fade/scale/slide)  
✅ Responsive and themed UI  

---

🔌 Dependencies in pubspec.yaml
-------------------------------

dependencies:
  flutter:
    sdk: flutter
  http: ^0.13.6
  flutter_animate: ^4.2.0

---

📌 Notes
--------

- Only the first 10 todos are shown by default.
- No external state management libraries are used.
- Animations provided via `flutter_animate`.
- The app works entirely offline after fetching todos.

---

📷 Deliverables
---------------

✅ Zipped Flutter project source  
✅ README.txt (this file)  
✅ Demo video showing the app running

---

Happy Coding! 🚀
