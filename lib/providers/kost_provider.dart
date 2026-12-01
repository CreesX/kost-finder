import 'package:flutter/foundation.dart';
import '../data/dummy_kost.dart';
import '../models/kost_room.dart';

class KostProvider extends ChangeNotifier {
  String _query = '';
  String _selectedType = 'Semua';
  final Set<int> _favoriteIds = {};

  final List<String> types = ['Semua', 'Putra', 'Putri', 'Campur'];

  String get selectedType => _selectedType;

  List<KostRoom> get filteredKosts {
    return dummyKosts.where((k) {
      final matchType = _selectedType == 'Semua' || k.type == _selectedType;
      final q = _query.toLowerCase();
      final matchQuery = k.name.toLowerCase().contains(q) ||
          k.location.toLowerCase().contains(q);
      return matchType && matchQuery;
    }).toList();
  }

  bool isFavorite(int id) => _favoriteIds.contains(id);

  void setQuery(String value) {
    _query = value;
    notifyListeners();
  }

  void setType(String type) {
    _selectedType = type;
    notifyListeners();
  }

  void toggleFavorite(int id) {
    if (!_favoriteIds.remove(id)) _favoriteIds.add(id);
    notifyListeners();
  }
}