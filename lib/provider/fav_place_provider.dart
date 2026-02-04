
import 'package:fav_places/model/fav_place.dart';
import 'package:flutter_riverpod/legacy.dart';

class FavPlaceProvider extends StateNotifier<List<FavPlace>> {
  FavPlaceProvider() : super([]);

  void addFavPlace(FavPlace favPlace) {
    state = [...state, favPlace];
  }

  void removeFavPlace(FavPlace favPlace) {
    state = state.where((f) => f.id != favPlace.id).toList();
  }
  List<FavPlace> getfavPlace() => List.from(state);

}

final favPlaceProvider = StateNotifierProvider<FavPlaceProvider, List<FavPlace>>(
  (ref) => FavPlaceProvider(),
);