import 'package:equatable/equatable.dart';
import 'package:sport_app/models/dropdown_item.dart';
import 'package:sport_app/models/filter_group.dart';
import 'package:sport_app/models/leaderboard_data.dart';
import 'package:sport_app/models/user_profile.dart';

class LeaderboardState extends Equatable {
  final LeaderboardData leaderboardData;
  final UserProfile? currentUser;
  
  final String? selectedSport;
  final String? selectedCategory;
  final String? selectedRegion;
  final DropdownItem? selectedPeriod;
  
  final List<DropdownItem> sportsItems;
  final List<DropdownItem> cityItems;
  final List<DropdownItem> periodItems;
  final List<DropdownItem> popularCities;
  final List<DropdownItem> allCities;
  final List<FilterGroup> categoryGroups;
  
  final bool isLoading;
  final String? error;

  const LeaderboardState({
    required this.leaderboardData,
    this.currentUser,
    this.selectedSport,
    this.selectedCategory,
    this.selectedRegion,
    this.selectedPeriod,
    required this.sportsItems,
    required this.cityItems,
    required this.periodItems,
    required this.popularCities,
    required this.allCities,
    required this.categoryGroups,
    this.isLoading = false,
    this.error,
  });

  LeaderboardState copyWith({
    LeaderboardData? leaderboardData,
    UserProfile? currentUser,
    String? selectedSport,
    String? selectedCategory,
    String? selectedRegion,
    DropdownItem? selectedPeriod,
    List<DropdownItem>? sportsItems,
    List<DropdownItem>? cityItems,
    List<DropdownItem>? periodItems,
    List<DropdownItem>? popularCities,
    List<DropdownItem>? allCities,
    List<FilterGroup>? categoryGroups,
    bool? isLoading,
    String? error,
  }) {
    return LeaderboardState(
      leaderboardData: leaderboardData ?? this.leaderboardData,
      currentUser: currentUser ?? this.currentUser,
      selectedSport: selectedSport ?? this.selectedSport,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      selectedRegion: selectedRegion ?? this.selectedRegion,
      selectedPeriod: selectedPeriod ?? this.selectedPeriod,
      sportsItems: sportsItems ?? this.sportsItems,
      cityItems: cityItems ?? this.cityItems,
      periodItems: periodItems ?? this.periodItems,
      popularCities: popularCities ?? this.popularCities,
      allCities: allCities ?? this.allCities,
      categoryGroups: categoryGroups ?? this.categoryGroups,
      isLoading: isLoading ?? this.isLoading,
      error: error ?? this.error,
    );
  }

  @override
  List<Object?> get props => [
        leaderboardData,
        currentUser,
        selectedSport,
        selectedCategory,
        selectedRegion,
        selectedPeriod,
        sportsItems,
        cityItems,
        periodItems,
        popularCities,
        allCities,
        categoryGroups,
        isLoading,
        error,
      ];
}