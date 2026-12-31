
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'screens/categories_screen.dart';
import 'screens/meals_screen.dart';
import 'screens/recipe_details_screen.dart';
import 'screens/random_recipe_screen.dart';
import 'screens/favorites_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MealRecipesApp());
}

class MealRecipesApp extends StatelessWidget {
  const MealRecipesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Meal Recipes',
      theme: ThemeData(
        primarySwatch: Colors.orange,
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          foregroundColor: Colors.white,
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const CategoriesScreen(),
        '/meals': (context) {
          final category =
          ModalRoute.of(context)!.settings.arguments as String;
          return MealsScreen(category: category);
        },
        '/details': (context) {
          final mealId =
          ModalRoute.of(context)!.settings.arguments as String;
          return RecipeDetailsScreen(mealId: mealId);
        },
        '/random': (context) => const RandomRecipeScreen(),
        '/favorites': (context) => const FavoritesScreen(),
      },
    );
  }
}
