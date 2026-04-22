import 'package:flutter/material.dart';

void main() {
  runApp(FridgeChefApp());
}

class FridgeChefApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: HomePage());
  }
}

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<String> ingredients = [
    "Egg",
    "Tomato",
    "Bread",
    "Cheese",
    "Onion",
    "Potato",
  ];
  List<String> selected = [];
  final List<Map<String, dynamic>> recipes = [
    {
      "name": "Omelette Sandwich",
      "ingredients": ["Egg", "Bread", "Onion"],
      "desc": "A quick protein-packed breakfast!",
    },
    {
      "name": "Cheesy Toast",
      "ingredients": ["Bread", "Cheese"],
      "desc": "Crispy, cheesy delight!",
    },
    {
      "name": "Masala Potato Fry",
      "ingredients": ["Potato", "Onion"],
      "desc": "Spicy Indian style fry 🌶️",
    },
    {
      "name": "Tomato Omelette",
      "ingredients": ["Egg", "Tomato"],
      "desc": "Tangy and delicious!",
    },
  ];
  List<Map<String, dynamic>> getFilteredRecipes() {
    return recipes.where((recipe) {
      return selected.every((item) => recipe["ingredients"].contains(item));
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    var results = getFilteredRecipes();
    return Scaffold(
      appBar: AppBar(title: Text("🌶️ Fridge Chef"), centerTitle: true),
      body: Column(
        children: [
          SizedBox(height: 10),
          // Ingredient Chips
          Wrap(
            spacing: 8,
            children: ingredients.map((item) {
              final isSelected = selected.contains(item);
              return FilterChip(
                label: Text(item),
                selected: isSelected,
                onSelected: (_) {
                  setState(() {
                    isSelected ? selected.remove(item) : selected.add(item);
                  });
                },
              );
            }).toList(),
          ),
          SizedBox(height: 20),
          Expanded(
            child: results.isEmpty
                ? Center(child: Text("No recipes found 🌶️"))
                : ListView.builder(
                    itemCount: results.length,
                    itemBuilder: (context, index) {
                      final recipe = results[index];
                      return Card(
                        margin: EdgeInsets.all(10),
                        elevation: 5,
                        child: ListTile(
                          title: Text(recipe["name"]),
                          subtitle: Text(recipe["desc"]),
                          trailing: Icon(Icons.fastfood),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
