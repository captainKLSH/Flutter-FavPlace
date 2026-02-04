import 'package:fav_places/provider/fav_place_provider.dart';
import 'package:fav_places/screens/add_fav.dart';
import 'package:fav_places/screens/fav_detailscreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';


class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  @override
  void initState() {
    super.initState();
    _checkfirsttime();
  }

  Future<void> _checkfirsttime() async {
    final prefs = await SharedPreferences.getInstance();
    bool isFirstTime = await prefs.getBool('isFirstTime') ?? true; // Simulated check for first time launch

    if (isFirstTime) {
      // First time launch logic here
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _showWelcomeDialogue();
      });
      prefs.setBool('isFirstTime', false); // Update the flag
  
    }
  }
  void _showWelcomeDialogue() {
    showDialog(context: context, builder: (context){
      return AlertDialog(
        title: Text('Welcome to Fav Places!', style: Theme.of(context).textTheme.bodyLarge,),
        content: Text('Start adding your favorite places by clicking the + button.', style: Theme.of(context).textTheme.bodyMedium,),
        actions: [
          TextButton(
            onPressed: (){
              Navigator.of(context).pop();
            }, 
            child: Text('Get Started', style: Theme.of(context).textTheme.bodyMedium,))
        ],
      );
    });
  }


  @override
  Widget build(BuildContext context) {
    final favPlaces = ref.watch(favPlaceProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text('Favorite Places', style: Theme.of(context).textTheme.bodyLarge,),
      ),
      body: favPlaces.isEmpty ? Center(
        child: Text('No favorite places added yet. Click the + button to add one!', style: Theme.of(context).textTheme.bodyMedium,),
      ) :
      ListView.builder(
        itemCount: favPlaces.length,
        itemBuilder: (context, index) {
          final favPlace = favPlaces[index];
        return InkWell(
          onTap: () {
            Navigator.of(context).push(MaterialPageRoute(builder: (context) => FavDetailScreen(favPlace: favPlace)));
            // Navigate to detail screen if needed
          },
          child: Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              tileColor: Colors.white,
              leading: Image.file(
                favPlace.image,
                width: 50,
                height: 50,
                fit: BoxFit.cover,
              ),
              title: Text(favPlace.name),
              subtitle: Text(favPlace.note),
              trailing: IconButton(
                icon: const Icon(Icons.delete, color: Colors.red,),
                onPressed: () {
                  ref.read(favPlaceProvider.notifier).removeFavPlace(favPlace);
                },
            ),  
          ),
        ),
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (context) => FavScreen())),
        child: const Icon(Icons.add),
      ),
    );
  }
}