import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:mis_lab2_223047/models/category.dart';
import 'package:mis_lab2_223047/services/api_service.dart';
import 'package:mis_lab2_223047/widgets/categories_grid.dart';


import '../models/meal.dart';



class CategoriesScreen extends StatefulWidget{
  final String title;

  const CategoriesScreen({super.key, required this.title});

  @override
  State<StatefulWidget> createState()=>_CategoriesScreenState();

}

class _CategoriesScreenState extends State<CategoriesScreen>{

  late List<Category> _categories = [];
  List<Category> _filteredCategories = [];
  ApiService apiService = ApiService();
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    loadCategories();
    _setupFirebaseNotifications();
  }

  Future<void> _setupFirebaseNotifications() async {
    await FirebaseMessaging.instance.requestPermission();

    final token = await FirebaseMessaging.instance.getToken();
    print("🔥 FCM TOKEN: $token");

    FirebaseMessaging.onMessage.listen((message) {
      if (!mounted) return;

      final title = message.notification?.title ?? "New Notification";
      final body = message.notification?.body ?? "";

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("$title\n$body")),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: Colors.red,
        actions: [
          IconButton(onPressed: () async {
              final Meal random_meal = await apiService.fetchRanomMeal();
              Navigator.pushNamed(context, '/mealDetails');
          }, icon: Icon(Icons.set_meal), tooltip: 'Random recipe',),
          //btn to see all our favorite meals
          IconButton(onPressed: (){
            Navigator.pushNamed(context, '/favorites');
          }, icon: Icon(Icons.favorite)),

        ],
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
                hintText: "Search category by name...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: filterCategoriesByName,
            ),
          ),
          // all categories
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: CategoriesGrid(categories: _filteredCategories),
            ),
          ),
        ],
      ),
    );
  }


  void loadCategories() async{
    final List<Category> categories = await apiService.fetchCategories();
    setState(() {
      _categories=categories;
      _filteredCategories=categories;
      isLoading=false;
    });
  }

  void filterCategoriesByName(String query){
    if(query.isEmpty){
      setState(() {
        _filteredCategories=_categories;
      });
    }else{
      setState(() {
        _filteredCategories = _categories.where((category)=>category.name.toLowerCase().contains(query.toLowerCase())).toList();
      });
    }
  }
}
