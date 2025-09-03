import 'package:equatable/equatable.dart';
import 'package:sport_app/models/dropdown_item.dart';

abstract class LeaderboardEvent extends Equatable {
  const LeaderboardEvent();

  @override
  List<Object?> get props => [];
}

class LoadLeaderboard extends LeaderboardEvent {
  const LoadLeaderboard();
}

class LoadCurrentUser extends LeaderboardEvent {
  const LoadCurrentUser();
}

class FilterChanged extends LeaderboardEvent {
  final String? sport;
  final String? category;
  final String? region;
  final DropdownItem? period;

  const FilterChanged({
    this.sport,
    this.category,
    this.region,
    this.period,
  });

  @override
  List<Object?> get props => [sport, category, region, period];
}

class RefreshLeaderboard extends LeaderboardEvent {
  const RefreshLeaderboard();
}