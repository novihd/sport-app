import 'package:equatable/equatable.dart';

class UserProfile extends Equatable {
  final String id;
  final String name;
  final String username;
  final String avatarUrl;
  final int points;
  final int rank;

  const UserProfile({
    required this.id,
    required this.name,
    required this.username,
    required this.avatarUrl,
    required this.points,
    required this.rank,
  });

  UserProfile copyWith({
    String? id,
    String? name,
    String? username,
    String? avatarUrl,
    int? points,
    int? rank,
  }) {
    return UserProfile(
      id: id ?? this.id,
      name: name ?? this.name,
      username: username ?? this.username,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      points: points ?? this.points,
      rank: rank ?? this.rank,
    );
  }

  @override
  List<Object> get props => [id, name, username, avatarUrl, points, rank];
}
