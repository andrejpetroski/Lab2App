import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/meal_detail.dart';
import '../widgets/ingredient_list.dart';

class RandomMealScreen extends StatefulWidget {
  const RandomMealScreen({super.key});

  @override
  State<RandomMealScreen> createState() => _RandomMealScreenState();
}

class _RandomMealScreenState extends State<RandomMealScreen> {
  final ApiService api = ApiService();
  MealDetail? meal;
  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadRandomMeal();
  }

  void loadRandomMeal() async {
    meal = await api.getRandomMeal();
    setState(() => loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Random Meal")),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(meal!.thumbnail),
            const SizedBox(height: 10),
            Text(
              meal!.name,
              style: const TextStyle(
                  fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text("Instructions:",
                style: Theme.of(context).textTheme.titleMedium),
            Text(meal!.instructions),
            const SizedBox(height: 10),
            Text("Ingredients:",
                style: Theme.of(context).textTheme.titleMedium),
            IngredientList(ingredients: meal!.ingredients),
          ],
        ),
      ),
    );
  }
}
