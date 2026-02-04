import 'package:fav_places/model/fav_place.dart';
import 'package:flutter/material.dart';

class FavDetailScreen extends StatelessWidget {
  final FavPlace favPlace;
  const FavDetailScreen({super.key, required this.favPlace});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(favPlace.name, style: Theme.of(context).textTheme.bodyLarge,),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Image.file(
              favPlace.image,
              height: 250,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 20,),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Text(
                favPlace.note,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ),
          ],
        ),
      ),
    );
  }
}