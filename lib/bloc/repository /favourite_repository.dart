import 'package:blocpractice/bloc/Models/favurite_item_model.dart';

class FavouriteRepository{


  Future<List<FavouriteItem>> fetchFavuriote() async {
    await Future.delayed(Duration(seconds: 3));
    return _gernateList() ;
  }
  //


  List<FavouriteItem> _gernateList(){
    return [
      FavouriteItem(id: 1, name: "Apple", isFavourite: true, isDelete: false),
      FavouriteItem(id: 2, name: "Mango", isFavourite: false, isDelete: false),
      FavouriteItem(id: 3, name: "Banana", isFavourite: false, isDelete: false),
      FavouriteItem(id: 4, name: "Orange", isFavourite: false, isDelete: false),
      FavouriteItem(id: 5, name: "Grapes", isFavourite: false, isDelete: false),
      FavouriteItem(id: 6, name: "Pineapple", isFavourite: false, isDelete: false),
      FavouriteItem(id: 7, name: "Watermelon", isFavourite: false, isDelete: false),
      FavouriteItem(id: 8, name: "Strawberry", isFavourite: false, isDelete: false),
      FavouriteItem(id: 9, name: "Blueberry", isFavourite: false, isDelete: false),
];}
  }
