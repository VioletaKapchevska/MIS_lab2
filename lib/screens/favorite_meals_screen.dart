import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mis_lab2_223047/main.dart';
import 'package:mis_lab2_223047/models/meal.dart';
import 'package:mis_lab2_223047/widgets/meal_card.dart';

/*class FavoriteMealsPage extends StatelessWidget{
  final List<Meal> allFavMeals;

  const FavoriteMealsPage({super.key, required this.allFavMeals});

  @override
  Widget build(BuildContext context) {
    final favorites = allFavMeals.where((meal)=>meal.isFavorite).toList(); //site favs gi dodavame vo lista
    return Scaffold(
      appBar: AppBar(title: const Text('Favorite meals'),),
      body: favorites.isEmpty ?
      const Center(
        child: Text('List of favorite meals is empty!',
          style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),
      )
          : GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,
          mainAxisSpacing: 4,
          crossAxisSpacing: 4,
          childAspectRatio: 200/250),
          itemCount: favorites.length,
          itemBuilder: (context,index){
            return MealCard(meal: favorites[index]);
          })
    );
  }

}*/
class FavoriteMealsPage extends StatelessWidget{
  const FavoriteMealsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final favorites = allFavoriteMeals.where((meal)=>meal.isFavorite).toList();
    return Scaffold(
        appBar: AppBar(title: const Text('Favorite meals'),),
        body: favorites.isEmpty ?
        const Center(
          child: Text('List of favorite meals is empty!',
            style: TextStyle(fontWeight: FontWeight.bold,fontSize: 20),),
        )
            : GridView.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2,
                mainAxisSpacing: 4,
                crossAxisSpacing: 4,
                childAspectRatio: 200/250),
            itemCount: favorites.length,
            itemBuilder: (context,index){
              return MealCard(meal: favorites[index]);
            })
    );
  }
}
