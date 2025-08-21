part of 'home_screen_bloc_bloc.dart';

@immutable
abstract class HomeScreenEvent extends Equatable {}

class HomeScreenFetchDataEvent extends HomeScreenEvent {
  String endPoint;
  HomeScreenFetchDataEvent(this.endPoint);
  @override
  List<Object?> get props => [];
}
