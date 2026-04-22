# 🌶️ Fridge Chef

A simple and interactive Flutter app that helps users discover recipes based on ingredients they already have. Select what’s in your fridge and instantly see matching recipes.

---

## 🚀 Features

* Ingredient selection using interactive chips
* Real-time recipe filtering
* Clean and responsive UI
* Displays recipe name and short description

---

## 🛠️ Tech Stack

* Flutter
* Dart
* Material Design

---

## 📂 Project Structure

lib/
└── main.dart

---

## ⚙️ How It Works

1. A list of ingredients is displayed on screen
2. User selects ingredients using chips
3. App filters recipes based on selection
4. Only recipes containing all selected ingredients are shown

---

## 🧠 Core Logic

List<Map<String, dynamic>> getFilteredRecipes() {
return recipes.where((recipe) {
return selected.every(
(item) => recipe["ingredients"].contains(item),
);
}).toList();
}

---

## ▶️ Getting Started

### Prerequisites

* Flutter installed
* Android/iOS emulator or physical device

### Run the App

flutter pub get
flutter run

---

## 🎯 Future Improvements

* Add search functionality
* Include recipe images
* Add detailed recipe instructions
* Save favorite recipes
* AI-based recommendations

---

## 🤝 Contributing

Pull requests are welcome. Feel free to fork and improve the project.

---

## 📄 License

This project is licensed under the MIT License.
