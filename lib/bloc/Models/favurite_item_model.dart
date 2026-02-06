 import 'package:equatable/equatable.dart';

class FavouriteItem extends Equatable{

  const FavouriteItem({
    required this.id,
    required this.name,
    required this.isFavourite,
    required this.isDelete,
});

  final int id;
  final String name;
  final bool isFavourite;
  final bool isDelete;

FavouriteItem copyWith({
  int? id,
  String? name,
  bool? isFavourite,
  bool? isDelete,
}){
  return FavouriteItem(
    id: id ?? this.id,
    name: name ?? this.name,
    isFavourite: isFavourite ?? this.isFavourite,
    isDelete: isDelete ?? this.isDelete,
  );

}

  // FavouriteItem();

  @override
  // TODO: implement props
  List<Object?> get props => [id,name,isFavourite,isDelete];

}