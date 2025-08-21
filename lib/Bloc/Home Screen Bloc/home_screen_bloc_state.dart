part of 'home_screen_bloc_bloc.dart';

@immutable
abstract class HomeScreenState {}

class HomeScreenBlocInitial extends HomeScreenState {}

class HomeScreenBlocLoading extends HomeScreenState {}

class HomeScreenBlocSuccess extends HomeScreenState {
  DynamicHomePageModel homePageModel = DynamicHomePageModel();
  HomeScreenBlocSuccess(this.homePageModel);

  @override
  List<Object> get props => [];
}

class HomeScreenBlocError extends HomeScreenState {}
