import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mis_lab2_223047/main.dart';
import 'package:mis_lab2_223047/services/api_service.dart';
import '../models/meal.dart';

/*class MealCard extends StatelessWidget{
  final Meal meal;

  const MealCard({super.key, required this.meal});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        final detailMeal = await ApiService().fetchMealDetails(meal.id);
        Navigator.pushNamed(context, "/mealDetails", arguments: detailMeal);
      },
      child: Card(
        shape: RoundedRectangleBorder(
          side: BorderSide(color: Colors.red.shade300, width: 2),
          borderRadius: BorderRadius.circular(12),
        ),
        elevation: 4,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              //slika na meal
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    meal.thumbnail,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              //ime na  meal
              Text(
                meal.name,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

}*/
class MealCard extends StatefulWidget {
  final Meal meal;

  const MealCard({super.key, required this.meal});

  @override
  State<MealCard> createState() => _MealCardState();
}

class _MealCardState extends State<MealCard> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        final detailMeal = await ApiService().fetchMealDetails(widget.meal.id);
        Navigator.pushNamed(context, "/mealDetails", arguments: detailMeal);
      },
      child: Card(
        shape: RoundedRectangleBorder(
          side: BorderSide(color: Colors.red.shade300, width: 2),
          borderRadius: BorderRadius.circular(12),
        ),
        elevation: 4,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // slika na meal
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.network(
                    widget.meal.thumbnail,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              // ime na meal
              Text(
                widget.meal.name,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              // favorite button
              Align(
                alignment: Alignment.centerRight,
                child: IconButton(
                  icon: Icon(
                    widget.meal.isFavorite ?
                        Icons.favorite : Icons.favorite_border,
                    color: widget.meal.isFavorite ? Colors.red : Colors.grey,
                  ),
                  onPressed: () {
                    setState(() {
                      widget.meal.isFavorite = !widget.meal.isFavorite;

                      // Додај или отстрани од глобалната листа
                      if (widget.meal.isFavorite) {
                        if (!allFavoriteMeals.any((m) => m.id == widget.meal.id)) {
                          allFavoriteMeals.add(widget.meal);
                        }
                      } else {
                        allFavoriteMeals.removeWhere((m) => m.id == widget.meal.id);
                      }
                    });
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
