import 'package:sport_app/models/dropdown_item.dart';
import 'package:sport_app/models/filter_group.dart';
import 'package:sport_app/models/leaderboard_data.dart';
import 'package:sport_app/models/leaderboard_player.dart';
import 'package:sport_app/models/podium_player.dart';
import 'package:sport_app/models/user_profile.dart';
import 'package:sport_app/repository/leaderboard_repositorya_interface.dart';

class LeaderboardRepository extends LeaderboardRepositoryInterface {
  static final LeaderboardRepository _instance = LeaderboardRepository._internal();
  factory LeaderboardRepository() => _instance;
  LeaderboardRepository._internal();

  final List<DropdownItem> _sportsItems = [
    DropdownItem(value: 'badminton', label: 'Badminton'),
    DropdownItem(value: 'squash', label: 'Squash'),
    DropdownItem(value: 'padel', label: 'Padel'),
    DropdownItem(value: 'mini_soccer', label: 'Mini Soccer'),
    DropdownItem(value: 'tennis', label: 'Tenis Meja'),
    DropdownItem(value: 'tennis_regular', label: 'Tenis'),
    DropdownItem(value: 'pickleball', label: 'Pickleball'),
  ];

  final List<DropdownItem> _cityItems = [
    DropdownItem(value: 'bandung', label: 'Bandung'),
    DropdownItem(value: 'surabaya', label: 'Surabaya'),
    DropdownItem(value: 'jakarta', label: 'Jakarta'),
    DropdownItem(value: 'semarang', label: 'Semarang'),
    DropdownItem(value: 'tangerang', label: 'Tangerang'),
    DropdownItem(value: 'bekasi', label: 'Bekasi'),
    DropdownItem(value: 'bogor', label: 'Bogor'),
    DropdownItem(value: 'depok', label: 'Depok'),
  ];

  final List<DropdownItem> _periodItems = [
    DropdownItem(value: 'all_time', label: 'All Time'),
    DropdownItem(
      value: 'jan_mar',
      label: 'Januari - Maret 2024',
      subtitle: 'Current Season',
    ),
    DropdownItem(value: 'oct_dec', label: 'Oktober - Desember 2023'),
    DropdownItem(value: 'jul_aug', label: 'Juli - Agustus 2023'),
  ];

  final List<DropdownItem> _popularCities = [
    DropdownItem(value: 'jakarta', label: 'DKI Jakarta'),
    DropdownItem(value: 'tangerang', label: 'Tangerang'),
    DropdownItem(value: 'bekasi', label: 'Bekasi'),
    DropdownItem(value: 'bogor', label: 'Bogor'),
    DropdownItem(value: 'depok', label: 'Depok'),
    DropdownItem(value: 'bandung', label: 'Bandung'),
    DropdownItem(value: 'yogyakarta', label: 'Yogyakarta'),
    DropdownItem(value: 'surabaya', label: 'Surabaya'),
    DropdownItem(value: 'malang', label: 'Malang'),
  ];

  final List<DropdownItem> _allCities = [
    DropdownItem(value: 'jakarta', label: 'DKI Jakarta'),
    DropdownItem(value: 'bandung', label: 'Bandung'),
    DropdownItem(value: 'badung', label: 'Badung'),
    DropdownItem(value: 'bangkalan', label: 'Bangkalan'),
    DropdownItem(value: 'banda_aceh', label: 'Banda Aceh'),
    DropdownItem(value: 'bandengan', label: 'Bandengan'),
    DropdownItem(value: 'bangka', label: 'Bangka'),
  ];

  final List<FilterGroup> _categoryGroups = [
    FilterGroup(
      title: "Individual",
      items: [
        DropdownItem(value: 'tunggal', label: 'Tunggal'),
        DropdownItem(value: 'ganda', label: 'Ganda'),
      ],
    ),
    FilterGroup(
      title: "Komunitas",
      items: [
        DropdownItem(value: 'komunitas', label: 'Komunitas'),
      ],
    ),
  ];

  @override
  Future<LeaderboardData> getLeaderboardData({
    String? sport,
    String? category,
    String? region,
    String? period,
  }) async {
    try {
      await Future.delayed(const Duration(milliseconds: 500));

      final players = _generateMockPlayers(sport, category, region, period);
      final podiumPlayers = _generateMockPodium(sport, category, region, period);

      return LeaderboardData(
        players: players,
        podiumPlayers: podiumPlayers,
        isLoading: false,
      );
    } catch (e) {
      return LeaderboardData(
        players: const [],
        podiumPlayers: const [],
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  @override
  Future<UserProfile> getCurrentUserProfile() async {
    await Future.delayed(const Duration(milliseconds: 300));
    
    return const UserProfile(
      id: 'user_1',
      name: 'Budiman Tanuwijaya',
      username: '@budimantanu',
      avatarUrl: 'https://placehold.co/40.png',
      points: 50,
      rank: 456,
    );
  }

  @override
  List<DropdownItem> getSportsItems() => List.unmodifiable(_sportsItems);

  @override
  List<DropdownItem> getCityItems() => List.unmodifiable(_cityItems);

  @override
  List<DropdownItem> getPeriodItems() => List.unmodifiable(_periodItems);

  @override
  List<DropdownItem> getPopularCities() => List.unmodifiable(_popularCities);

  @override
  List<DropdownItem> getAllCities() => List.unmodifiable(_allCities);

  @override
  List<FilterGroup> getCategoryGroups() => List.unmodifiable(_categoryGroups);

  List<LeaderboardPlayer> _generateMockPlayers(
    String? sport,
    String? category,
    String? region,
    String? period,
  ) {
    return List.generate(
      30,
      (index) => LeaderboardPlayer(
        id: 'player_${index + 1}',
        name: 'Player ${index + 1}',
        username: '@player${index + 1}',
        avatarUrl: 'https://placehold.co/40.png',
        points: 200 - index * 5,
        rank: index + 4,
        isRankUp: index % 2 == 0,
        city: region,
        sport: sport,
      ),
    );
  }

  List<PodiumPlayer> _generateMockPodium(
    String? sport,
    String? category,
    String? region,
    String? period,
  ) {
    return [
      const PodiumPlayer(
        id: 'podium_1',
        name: 'Gilang Kenca...',
        avatarUrl: 'https://placehold.co/60.png',
        points: 250,
        position: 1,
      ),
      const PodiumPlayer(
        id: 'podium_2',
        name: 'Kevin Halim',
        avatarUrl: 'https://placehold.co/60.png',
        points: 230,
        position: 2,
      ),
      const PodiumPlayer(
        id: 'podium_3',
        name: 'Narpati Lukita',
        avatarUrl: 'https://placehold.co/60.png',
        points: 220,
        position: 3,
      ),
    ];
  }
}
