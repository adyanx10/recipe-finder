import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'favorites.dart';
import 'recipe.dart';
import 'api.dart';
import 'details.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final searchController = TextEditingController();

  List<Recipe> recipes = [];
  String message = 'Searching...';
  String selectedFood = 'All';

  @override
  void initState() {
    super.initState();
    searchRecipes('');
  }

  Future<void> searchRecipes(String name) async {
    setState(() {
      recipes = [];
      message = 'Searching...';
      selectedFood = name.isEmpty ? 'All' : name;
    });

    try {
      List<Recipe> result = [];

      if (name.isEmpty) {
        for (String food in ['Chicken', 'Pasta', 'Beef', 'Fish']) {
          List<Recipe> meals = await getData(food);

          for (int i = 0; i < meals.length && i < 3; i++) {
            result.add(meals[i]);
          }
        }
      } else {
        result = await getData(name);
      }

      if (!mounted) return;

      setState(() {
        recipes = result;
        message = 'No recipes found';
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        message = 'Search failed';
      });
    }
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF8EE),
      appBar: AppBar(
        backgroundColor: const Color(0xFFC36332),
        foregroundColor: Colors.white,
        title: const Text('Recipe Finder'),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const Favorites(),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: const Color(0xFFFFE8D6),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Column(
                children: [
                  Icon(
                    Icons.restaurant_menu,
                    size: 40,
                    color: Color(0xFFC36332),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'What would you like to cook?',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF713B25),
                    ),
                  ),
                  SizedBox(height: 5),
                  Text('Find your next favorite meal'),
                ],
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: searchController,
              decoration: InputDecoration(
                hintText: 'Search recipes...',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.arrow_forward),
                  onPressed: message == 'Searching...'
                      ? null
                      : () {
                    searchRecipes(searchController.text);
                  },
                ),
              ),
              onSubmitted: (value) {
                if (message != 'Searching...') {
                  searchRecipes(value);
                }
              },
            ),

            const SizedBox(height: 15),

            Wrap(
              spacing: 6,
              children: [
                for (String food in [
                  'All',
                  'Chicken',
                  'Pasta',
                  'Beef',
                  'Fish'
                ])
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: selectedFood == food
                          ? const Color(0xFFC36332)
                          : Colors.white,
                      foregroundColor: selectedFood == food
                          ? Colors.white
                          : const Color(0xFFC36332),
                    ),
                    onPressed: message == 'Searching...'
                        ? null
                        : () {
                      searchController.clear();

                      if (food == 'All') {
                        searchRecipes('');
                      } else {
                        searchRecipes(food);
                      }
                    },
                    child: Text(food),
                  ),
              ],
            ),

            const SizedBox(height: 15),

            const Text(
              'Discover Recipes',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF713B25),
              ),
            ),

            const SizedBox(height: 10),

            Expanded(
              child: message == 'Searching...'
                  ? const Center(
                child: CircularProgressIndicator(),
              )
                  : recipes.isEmpty
                  ? Center(child: Text(message))
                  : GridView.builder(
                gridDelegate:
                const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.9,
                ),
                itemCount: recipes.length,
                itemBuilder: (context, i) {
                  return Card(
                    clipBehavior: Clip.antiAlias,
                    color: Colors.white,
                    elevation: 2,
                    child: InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                Details(recipe: recipes[i]),
                          ),
                        );
                      },
                      child: Column(
                        children: [
                          Expanded(
                            child: Image.network(
                              recipes[i].image,
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(10),
                            child: Text(
                              recipes[i].name,
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}