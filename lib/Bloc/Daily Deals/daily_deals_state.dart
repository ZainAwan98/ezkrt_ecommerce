part of 'daily_deals_bloc.dart';

abstract class DailyDealsState extends Equatable {}

abstract class DailyDealsState2 extends Equatable {}

class DailyDealsInitial extends DailyDealsState {
  @override
  List<Object> get props => [];
}

class DailyDealsLoading extends DailyDealsState {
  @override
  List<Object> get props => [];
}

class DailyDealsSuccess extends DailyDealsState {
  DailyDealsResponseModel dailyDealsResponseModel = DailyDealsResponseModel();

  DailyDealsSuccess(this.dailyDealsResponseModel);

  @override
  List<Object> get props => [];
}

class DailyDealsError extends DailyDealsState {
  @override
  List<Object> get props => [];
}
