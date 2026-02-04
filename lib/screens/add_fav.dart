import 'dart:io';

import 'package:fav_places/model/fav_place.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:fav_places/provider/fav_place_provider.dart';

class FavScreen extends ConsumerStatefulWidget {
  const FavScreen({super.key});

  @override
  ConsumerState<FavScreen> createState() => _FavScreenState();
}

class _FavScreenState extends ConsumerState<FavScreen> {
  final TextEditingController _textEditingController = TextEditingController();
  final TextEditingController _noteEditingController = TextEditingController();
  final ImagePicker _picker = ImagePicker();
  File? _selectedImage;
  final _formKey = GlobalKey<FormState>();
  Future<void> _pickImage() async {
    // Logic to pick image from camera or gallery
    final XFile? image = await _picker.pickImage(source: ImageSource.camera);
    if (image == null) return;
    setState(() {
        _selectedImage = File(image.path);
      
    });
  }

  void _saveFavPlace() {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedImage == null) {
      // Show error if no image is selected
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please select an image')),
      );
      return;
    }
    // Logic to save the favorite place
    ref.read(favPlaceProvider.notifier).addFavPlace(
      FavPlace(
        id: DateTime.now().toString(),
        name: _textEditingController.text,
        note: _noteEditingController.text,
        image: _selectedImage!,
      ),
    );
    Navigator.of(context).pop();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Add Favorite Place', style: Theme.of(context).textTheme.bodyLarge,),
      ),
      body: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              children: [
                _selectedImage != null ? Image.file(
                  _selectedImage!,
                      height: 200,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    )
                  : ElevatedButton(
                      onPressed: _pickImage,
                      child: const Text('Click Photo'), // Added const for performance
                    ),
                const SizedBox(height: 20,),
                TextFormField(
                  controller: _textEditingController,
                  decoration: InputDecoration(
                    labelText: 'Place Name',
                    labelStyle: Theme.of(context).textTheme.bodyMedium,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter a place name';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20,),
                TextFormField(
                  controller: _noteEditingController,
                  maxLines: 5,
                  decoration: InputDecoration(
                    labelText: 'Notes',
                    labelStyle: Theme.of(context).textTheme.bodyMedium,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter some notes';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 20,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    ElevatedButton(
                      onPressed: () {
                        _saveFavPlace();
                        // Logic to save the favorite place
                      },
                      child: Text('Save', style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: Colors.green),),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.of(context).pop();
                      },
                      child: Text('Cancel', style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: Colors.red),),
                    ),
                  ],
                )
              ],
            ),
          ),
        ))   
    );
  }
}