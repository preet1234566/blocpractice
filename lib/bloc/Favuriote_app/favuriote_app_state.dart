part of 'favuriote_app_bloc.dart';

enum ListStatus{
  loading,
  success,
  failure
}

@immutable
class FavurioteAppState extends Equatable{

final List<FavouriteItem> favurioteList;
final ListStatus status;
final String message;


FavurioteAppState({ this.favurioteList = const  [], this.status = ListStatus.loading, this.message = ""});

FavurioteAppState copyWith({
  List<FavouriteItem>? favurioteList,
  ListStatus? status,
  String? message,
}){
  return FavurioteAppState(
    favurioteList: favurioteList ?? this.favurioteList,
    status: status ?? this.status,
    message: message ?? this.message,
  );
}


  @override
  // TODO: implement props
  List<Object?> get props => [favurioteList,status,message];


}


