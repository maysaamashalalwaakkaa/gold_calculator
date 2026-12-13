part of 'gold_bloc.dart';

@immutable
sealed class GoldState {}

final class GoldInitial extends GoldState {}
class GoldLoadingState extends GoldState{}
class GoldErrorState extends GoldState{
  final String massage;

  GoldErrorState(this.massage);
}
class GoldSuccessState extends GoldState{
 final GoldModel goldModel;

  GoldSuccessState( this.goldModel);
}
