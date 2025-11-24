import 'package:flutter/material.dart';
import 'package:mis_lab2_223047/models/meal.dart';
import 'package:mis_lab2_223047/services/api_service.dart';

import '../widgets/meals_grid.dart';

class MealsByCategoryScreen extends StatefulWidget{
  final String categoryName;

  const MealsByCategoryScreen({super.key, required this.categoryName});

  @override
  State<StatefulWidget> createState()=>_MealsByCategoryScreen();
  
}

class _MealsByCategoryScreen  extends State<MealsByCategoryScreen>{
  late List<Meal> _meals = [];
  bool isLoading = true;
  List<Meal> _filteredMeals = [];
  ApiService apiService = ApiService();
  
  @override
  void initState() {
    super.initState();
    loadMealsByCategory();
  }
  
  @override
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.categoryName),
        backgroundColor: Colors.red,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
        children: [
          // search bar
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: InputDecoration(
                hintText: "Search meal..",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: searchMeal,
            ),
          ),
          // all categories
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: MealsGrid(meals:_filteredMeals),
            ),
          ),
        ],
      ),
    );
  }

  void loadMealsByCategory() async {
    List<Meal> mealsList = await apiService.fetchMealsByCategory(widget.categoryName);
    setState(() {
      _meals=mealsList;
      _filteredMeals=mealsList;
      isLoading=false;
    });
    
  }

  //filtriranje na meals
  void searchMeal(String query){
    if(query.isEmpty){
     setState(() {
       _filteredMeals=_meals;
     });
    }else{
      setState(() {
        _filteredMeals = _meals
            .where((meal) => meal.name.toLowerCase().contains(query.toLowerCase()))
            .toList();
      });
    }
  }
  
}