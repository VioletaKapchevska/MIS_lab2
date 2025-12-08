import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:mis_lab2_223047/models/meal.dart';
import 'package:mis_lab2_223047/screens/categories_screen.dart';
import 'package:mis_lab2_223047/screens/favorite_meals_screen.dart';
import 'package:mis_lab2_223047/screens/meal_details_screen.dart';
import 'package:mis_lab2_223047/screens/meals_screen.dart';
import 'package:mis_lab2_223047/models/category.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:mis_lab2_223047/services/api_service.dart';
import 'firebase_options.dart';



List<Meal> allFavoriteMeals = [];


Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

}

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Meals App',
      initialRoute: '/',
      onGenerateRoute: (settings) {
        if (settings.name == '/') {
          return MaterialPageRoute(
            builder: (context) => const CategoriesScreen(title: 'Categories'),
          );
        } else if (settings.name == '/meals') {
          final category = settings.arguments as Category;
          return MaterialPageRoute(
            builder: (context) => MealsByCategoryScreen(
              categoryName: category.name,
            ),
          );
        } else if (settings.name == '/mealDetails') {
          final meal = settings.arguments as Meal;
          return MaterialPageRoute(
            builder: (context) => MealDetailsPage(meal: meal),
          );
        } else if (settings.name == '/favorites') {
          return MaterialPageRoute(
            builder: (context) => const FavoriteMealsPage(),
          );
        }
        return null;
      },
    );
  }
}
