import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/meal_detail.dart';
import '../widgets/ingredient_list.dart';

class MealDetailScreen extends StatefulWidget {
  final String mealId;

  const MealDetailScreen({required this.mealId, super.key});

  @override
  State<MealDetailScreen> createState() => _MealDetailScreenState();
}

class _MealDetailScreenState extends State<MealDetailScreen> {
  final ApiService api = ApiService();
  MealDetail? meal;
  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadMeal();
  }

  void loadMeal() async {
    meal = await api.getMealDetail(widget.mealId);
    setState(() => loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Meal Details")),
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
            const SizedBox(height: 15),
            if (meal!.youtube.isNotEmpty)
              TextButton(
                child: const Text(
                  "Watch on YouTube",
                  style: TextStyle(fontSize: 18),
                ),
                onPressed: () {
                  // optionally launch URL
                },
              )
          ],
        ),
      ),
    );
  }
}
