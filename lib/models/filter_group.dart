import 'package:sport_app/models/dropdown_item.dart';

class FilterGroup {
  final String title;
  final List<DropdownItem> items;
  
  FilterGroup({
    required this.title,
    required this.items,
  });
}