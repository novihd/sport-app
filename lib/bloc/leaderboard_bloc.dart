import 'package:sport_app/bloc/leaderboard_event.dart';
import 'package:sport_app/bloc/leaderboard_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sport_app/models/leaderboard_data.dart';
import 'package:sport_app/repository/leaderboard_repositorya_interface.dart';

class LeaderboardBloc extends Bloc<LeaderboardEvent, LeaderboardState> {
  final LeaderboardRepositoryInterface _repository;

  LeaderboardBloc({
    required LeaderboardRepositoryInterface repository,
  }) : _repository = repository,
        super(LeaderboardState(
          leaderboardData: const LeaderboardData(
            players: [],
            podiumPlayers: [],
            isLoading: true,
          ),
          sportsItems: repository.getSportsItems(),
          cityItems: repository.getCityItems(),
          periodItems: repository.getPeriodItems(),
          popularCities: repository.getPopularCities(),
          allCities: repository.getAllCities(),
          categoryGroups: repository.getCategoryGroups(),
          isLoading: true,
        )) {
    on<LoadLeaderboard>(_onLoadLeaderboard);
    on<LoadCurrentUser>(_onLoadCurrentUser);
    on<FilterChanged>(_onFilterChanged);
    on<RefreshLeaderboard>(_onRefreshLeaderboard);
  }

  Future<void> _onLoadLeaderboard(
    LoadLeaderboard event,
    Emitter<LeaderboardState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, error: null));

    try {
      final leaderboardData = await _repository.getLeaderboardData(
        sport: state.selectedSport,
        category: state.selectedCategory,
        region: state.selectedRegion,
        period: state.selectedPeriod?.value,
      );

      emit(state.copyWith(
        leaderboardData: leaderboardData,
        isLoading: false,
      ));
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        error: e.toString(),
      ));
    }
  }

  Future<void> _onLoadCurrentUser(
    LoadCurrentUser event,
    Emitter<LeaderboardState> emit,
  ) async {
    try {
      final currentUser = await _repository.getCurrentUserProfile();
      emit(state.copyWith(currentUser: currentUser));
    } catch (e) {
      emit(state.copyWith(error: e.toString()));
    }
  }

  Future<void> _onFilterChanged(
    FilterChanged event,
    Emitter<LeaderboardState> emit,
  ) async {
    emit(state.copyWith(
      selectedSport: event.sport,
      selectedCategory: event.category,
      selectedRegion: event.region,
      selectedPeriod: event.period,
      isLoading: true,
    ));

    try {
      final leaderboardData = await _repository.getLeaderboardData(
        sport: event.sport,
        category: event.category,
        region: event.region,
        period: event.period?.value,
      );

      emit(state.copyWith(
        leaderboardData: leaderboardData,
        isLoading: false,
      ));
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        error: e.toString(),
      ));
    }
  }

  Future<void> _onRefreshLeaderboard(
    RefreshLeaderboard event,
    Emitter<LeaderboardState> emit,
  ) async {
    try {
      final leaderboardData = await _repository.getLeaderboardData(
        sport: state.selectedSport,
        category: state.selectedCategory,
        region: state.selectedRegion,
        period: state.selectedPeriod?.value,
      );

      final currentUser = await _repository.getCurrentUserProfile();

      emit(state.copyWith(
        leaderboardData: leaderboardData,
        currentUser: currentUser,
        isLoading: false,
      ));
    } catch (e) {
      emit(state.copyWith(error: e.toString()));
    }
  }
}
