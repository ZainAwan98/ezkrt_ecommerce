part of 'daily_deals_bloc.dart';

abstract class DailyDealsEvent extends Equatable {}

class DailyDealsFetchEvent extends DailyDealsEvent {
  final String apiUrlSlug;
  DailyDealsFetchEvent(this.apiUrlSlug);
  @override
  List<Object> get props => [];
}
