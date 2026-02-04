import 'dart:io';

class FavPlace {
  final String id;
  final String name;
  final String note;
  final File image;

  FavPlace({
    required this.id,
    required this.name,
    required this.note,
    required this.image,
  });
}