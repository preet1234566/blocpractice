import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

import '../Models/favurite_item_model.dart';
import '../repository /favourite_repository.dart';

part 'favuriote_app_event.dart';
part 'favuriote_app_state.dart';

class FavurioteAppBloc extends Bloc<FavurioteAppEvent, FavurioteAppState> {
 FavouriteRepository _favouriteRepository;
 List<FavouriteItem> _favurioteList = [];


  FavurioteAppBloc(this._favouriteRepository) : super(FavurioteAppState()) {
    on<FetchFavuriote>(_fetchFavuriote);
    on<AddFavuriote>(_addFavuriote);
    on<RemoveFavuriote>(_removeFavuriote);
  }



  Future<void> _fetchFavuriote(FetchFavuriote event, Emitter<FavurioteAppState> emit) async {
   _favurioteList = await _favouriteRepository.fetchFavuriote();
    emit(state.copyWith(favurioteList:List.from(_favurioteList),status: ListStatus.success));
  print(ListStatus.success);

  }

  Future<void> _addFavuriote(AddFavuriote event, Emitter<FavurioteAppState> emit) async{

    _favurioteList[event.index] = _favurioteList[event.index].copyWith(isFavourite: true);
    emit(state.copyWith(favurioteList:List.from(_favurioteList)));

  }

  Future<void> _removeFavuriote(RemoveFavuriote event, Emitter<FavurioteAppState> emit) async{

    _favurioteList[event.index] = _favurioteList[event.index].copyWith(isFavourite: false);
    emit(state.copyWith(favurioteList:List.from(_favurioteList)));
  }

}
