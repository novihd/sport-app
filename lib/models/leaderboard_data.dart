import 'package:equatable/equatable.dart';
import 'package:sport_app/models/leaderboard_player.dart';
import 'package:sport_app/models/podium_player.dart';
import 'package:sport_app/models/user_profile.dart';

class LeaderboardData extends Equatable {
  final List<LeaderboardPlayer> players;
  final List<PodiumPlayer> podiumPlayers;
  final UserProfile? currentUser;
  final bool isLoading;
  final String? error;

  const LeaderboardData({
    required this.players,
    required this.podiumPlayers,
    this.currentUser,
    this.isLoading = false,
    this.error,
  });

  LeaderboardData copyWith({
    List<LeaderboardPlayer>? players,
    List<PodiumPlayer>? podiumPlayers,
    UserProfile? currentUser,
    bool? isLoading,
    String? error,
  }) {
    return LeaderboardData(
      players: players ?? this.players,
      podiumPlayers: podiumPlayers ?? this.podiumPlayers,
      currentUser: currentUser ?? this.currentUser,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }

  @override
  List<Object?> get props => [
        players,
        podiumPlayers,
        currentUser,
        isLoading,
        error,
      ];
}