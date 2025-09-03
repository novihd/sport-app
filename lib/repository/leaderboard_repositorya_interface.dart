import 'package:sport_app/models/dropdown_item.dart';
import 'package:sport_app/models/filter_group.dart';
import 'package:sport_app/models/leaderboard_data.dart';
import 'package:sport_app/models/user_profile.dart';

abstract class LeaderboardRepositoryInterface {
  Future<LeaderboardData> getLeaderboardData({
    String? sport,
    String? category,
    String? region,
    String? period,
  });
  
  Future<UserProfile> getCurrentUserProfile();
  List<DropdownItem> getSportsItems();
  List<DropdownItem> getCityItems();
  List<DropdownItem> getPeriodItems();
  List<DropdownItem> getPopularCities();
  List<DropdownItem> getAllCities();
  List<FilterGroup> getCategoryGroups();
}