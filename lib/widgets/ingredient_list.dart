import 'package:flutter/material.dart';

class IngredientList extends StatelessWidget {
  final Map<String, String> ingredients;

  const IngredientList({required this.ingredients, super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: ingredients.entries
          .map((e) => ListTile(
        title: Text(e.key),
        trailing: Text(e.value),
      ))
          .toList(),
    );
  }
}
