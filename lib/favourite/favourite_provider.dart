import 'package:flutter/foundation.dart';

class FavouriteProvider with ChangeNotifier{
  final List<int>  _favoriteList = [] ;

  List<int> get favouriteList => _favoriteList ;

  void addItem(int value){
    _favoriteList.add(value) ;
    notifyListeners();
  }

  void removeItem(int value){
    _favoriteList.remove(value) ;
    notifyListeners();
  }

}