import 'package:equatable/equatable.dart';

class PodiumPlayer extends Equatable {
  final String id;
  final String name;
  final String avatarUrl;
  final int points;
  final int position;

  const PodiumPlayer({
    required this.id,
    required this.name,
    required this.avatarUrl,
    required this.points,
    required this.position,
  });

  PodiumPlayer copyWith({
    String? id,
    String? name,
    String? avatarUrl,
    int? points,
    int? position,
  }) {
    return PodiumPlayer(
      id: id ?? this.id,
      name: name ?? this.name,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      points: points ?? this.points,
      position: position ?? this.position,
    );
  }

  @override
  List<Object> get props => [id, name, avatarUrl, points, position];
}