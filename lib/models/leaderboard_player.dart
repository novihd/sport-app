import 'package:equatable/equatable.dart';

class LeaderboardPlayer extends Equatable {
  final String id;
  final String name;
  final String username;
  final String avatarUrl;
  final int points;
  final int rank;
  final bool isRankUp;
  final String? city;
  final String? sport;

  const LeaderboardPlayer({
    required this.id,
    required this.name,
    required this.username,
    required this.avatarUrl,
    required this.points,
    required this.rank,
    required this.isRankUp,
    this.city,
    this.sport,
  });

  LeaderboardPlayer copyWith({
    String? id,
    String? name,
    String? username,
    String? avatarUrl,
    int? points,
    int? rank,
    bool? isRankUp,
    String? city,
    String? sport,
  }) {
    return LeaderboardPlayer(
      id: id ?? this.id,
      name: name ?? this.name,
      username: username ?? this.username,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      points: points ?? this.points,
      rank: rank ?? this.rank,
      isRankUp: isRankUp ?? this.isRankUp,
      city: city ?? this.city,
      sport: sport ?? this.sport,
    );
  }

  @override
  List<Object?> get props => [
        id,
        name,
        username,
        avatarUrl,
        points,
        rank,
        isRankUp,
        city,
        sport,
      ];
}