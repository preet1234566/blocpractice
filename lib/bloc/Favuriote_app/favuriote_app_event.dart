part of 'favuriote_app_bloc.dart';

@immutable
abstract class FavurioteAppEvent extends Equatable {
  const FavurioteAppEvent();
  @override
  List<Object?> get props => [];
}

class FetchFavuriote extends FavurioteAppEvent {}

class AddFavuriote extends FavurioteAppEvent {
  final int index;

  const AddFavuriote(this.index);

  @override
  List<Object?> get props => [index];
}

class RemoveFavuriote extends FavurioteAppEvent {
  final int index;

  const RemoveFavuriote(this.index);

  @override
  List<Object?> get props => [index];
}

