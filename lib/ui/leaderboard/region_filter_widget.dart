import 'package:flutter/material.dart';
import 'package:sport_app/models/dropdown_item.dart';
import 'package:sport_app/ui/shared_component/dropdown_widget.dart';
import 'package:sport_app/ui/shared_component/filter_wrapper.dart';

class RegionFilterWidget extends StatefulWidget {
  final String title;
  final List<DropdownItem> popularCities;
  final List<DropdownItem> allCities;
  final String? selectedValue;
  final Function(String) onChanged;
  final String? hint;
  final double? width;
  final EdgeInsetsGeometry? padding;
  
  const RegionFilterWidget({
    super.key,
    required this.title,
    required this.popularCities,
    required this.allCities,
    required this.onChanged,
    this.selectedValue,
    this.hint,
    this.width,
    this.padding,
  });

  @override
  State<RegionFilterWidget> createState() => _RegionFilterWidgetState();
}

class _RegionFilterWidgetState extends State<RegionFilterWidget> {
  String? _selectedValue;
  final TextEditingController _searchController = TextEditingController();
  List<DropdownItem> _filteredCities = [];
  bool _isSearching = false;

  @override
  void initState() {
    super.initState();
    _selectedValue = widget.selectedValue;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  DropdownItem? get selectedItem {
    if (_selectedValue == null) return null;
    
    // Cari di popular cities dulu
    try {
      return widget.popularCities.firstWhere(
        (item) => item.value == _selectedValue,
      );
    } catch (e) {
      // Kalau ga ada, cari di all cities
      try {
        return widget.allCities.firstWhere(
          (item) => item.value == _selectedValue,
        );
      } catch (e) {
        return null;
      }
    }
  }

  void _filterCities(String query) {
    if (query.isEmpty) {
      setState(() {
        _filteredCities = [];
        _isSearching = false;
      });
    } else {
      setState(() {
        _isSearching = true;
        _filteredCities = widget.allCities
            .where((city) => city.label.toLowerCase().contains(query.toLowerCase()))
            .toList();
      });
    }
  }

  void _selectCity(String value) {
    setState(() {
      _selectedValue = value;
    });
    widget.onChanged(value);
    Navigator.of(context).pop();
  }

  void _showRegionDialog() {
    _searchController.clear();
    _filteredCities = [];
    _isSearching = false;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      enableDrag: true,
      isDismissible: true,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(10)),
      ),
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return Padding(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom,
              ),
              child: FilterWrapper(
                title: widget.title,
                useFooterButton: false,
                child: Container(
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.vertical(top: Radius.circular(10)),
                  ),
                  constraints: BoxConstraints(
                    maxHeight: MediaQuery.of(context).size.height * 0.8
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(16),
                        child: TextField(
                          controller: _searchController,
                          decoration: InputDecoration(
                            hintText: widget.hint,
                            prefixIcon: const Icon(Icons.search),
                            suffixIcon: _searchController.text.isNotEmpty
                                ? IconButton(
                                    onPressed: () {
                                      _searchController.clear();
                                      setModalState(() {
                                        _filterCities('');
                                      });
                                    },
                                    icon: const Icon(Icons.clear),
                                  )
                                : null,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: BorderSide(
                                color: Theme.of(context).colorScheme.outline.withOpacity(0.3),
                              ),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: BorderSide(
                                color: Theme.of(context).colorScheme.outline.withOpacity(0.3),
                              ),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8),
                              borderSide: BorderSide(
                                color: Theme.of(context).colorScheme.primary,
                              ),
                            ),
                          ),
                          onChanged: (value) {
                            setModalState(() {
                              _filterCities(value);
                            });
                          },
                        ),
                      ),
                      Flexible(
                        child: _isSearching
                            ? _buildSearchResults()
                            : _buildPopularCities(),
                      ),                      
                      SizedBox(height: MediaQuery.of(context).viewInsets.bottom > 0 ? 16 : 0),
                    ],
                  ),
                )
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildPopularCities() {
    return Padding(
      padding: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
      child: Wrap(
        alignment: WrapAlignment.start,
        runAlignment: WrapAlignment.start,
        spacing: 8,
        runSpacing: 0,
        children: widget.popularCities.map((city) {
          final isSelected = city.value == _selectedValue;
          return ChoiceChip(
            showCheckmark: false,
            label: Text(city.label),
            selected: isSelected,
            onSelected: (_) => _selectCity(city.value),
            selectedColor: Theme.of(context).colorScheme.primary.withOpacity(0.1),
            backgroundColor: Theme.of(context).colorScheme.onPrimary,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
            labelStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: isSelected
                      ? Theme.of(context).colorScheme.primary
                      : Theme.of(context).colorScheme.onSurface,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildSearchResults() {
    if (_filteredCities.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(32),
          child: Text('Tidak ada kota yang ditemukan'),
        ),
      );
    }

    return ListView.separated(
      shrinkWrap: true, // Tambahan untuk optimasi
      itemCount: _filteredCities.length,
      separatorBuilder: (context, index) => const Padding(
        padding: EdgeInsets.symmetric(horizontal: 16),
        child: Divider(height: 1),
      ),
      itemBuilder: (context, index) {
        final city = _filteredCities[index];
        final isSelected = city.value == _selectedValue;

        return ListTile(
          title: Text(
            city.label,
            style: TextStyle(
              color: isSelected 
                  ? Theme.of(context).colorScheme.primary
                  : Theme.of(context).colorScheme.onSurface,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
          trailing: isSelected 
              ? Icon(
                  Icons.check,
                  color: Theme.of(context).colorScheme.primary,
                  size: 20,
                )
              : null,
          onTap: () => _selectCity(city.value),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return DropdownWidget(
      title: widget.title,
      selectedLabel: selectedItem?.label,
      hint: widget.hint,
      width: widget.width,
      padding: widget.padding,
      onTap: _showRegionDialog,
    );
  }
}