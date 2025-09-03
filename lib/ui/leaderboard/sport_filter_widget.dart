// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:sport_app/models/dropdown_item.dart';
import 'package:sport_app/ui/shared_component/dropdown_widget.dart';
import 'package:sport_app/ui/shared_component/filter_wrapper.dart';
import 'package:sport_app/ui/shared_component/selectable_list_tile.dart';

class SportFilterWidget extends StatefulWidget {
  final String title;
  final List<DropdownItem> preferensiItems;
  final List<DropdownItem> semuaItems;
  final String? selectedValue;
  final Function(String) onChanged;
  final String? hint;
  final double? width;
  final EdgeInsetsGeometry? padding;
  
  const SportFilterWidget({
    super.key,
    required this.title,
    required this.preferensiItems,
    required this.semuaItems,
    required this.onChanged,
    this.selectedValue,
    this.hint,
    this.width,
    this.padding
  });

  @override
  State<SportFilterWidget> createState() => _SportFilterWidgetState();
}

class _SportFilterWidgetState extends State<SportFilterWidget> {
  String? _selectedValue;

  @override
  void initState() {
    super.initState();
    _selectedValue = widget.selectedValue;
  }

  DropdownItem? get selectedItem {
    if (_selectedValue == null) return null;
    
    // Cari di preferensi dulu
    try {
      return widget.preferensiItems.firstWhere(
        (item) => item.value == _selectedValue,
      );
    } catch (e) {
      // Kalau ga ada, cari di semua
      try {
        return widget.semuaItems.firstWhere(
          (item) => item.value == _selectedValue,
        );
      } catch (e) {
        return null;
      }
    }
  }

  String _getSportIcon(String sportValue) {
    final iconMap = {
      'badminton': 'assets/icons/badminton.svg',
      'squash': 'assets/icons/squash.svg', 
      'padel': 'assets/icons/squash.svg',
      'mini_soccer': 'assets/icons/futsal.svg',
      'tennis': 'assets/icons/tennis.svg',
      'tennis_regular': 'assets/icons/tennis.svg',
      'pickleball': 'assets/icons/pickleball.svg',
    };
    
    return iconMap[sportValue] ?? 'assets/icons/info.svg';
  }

  Widget _buildGroupHeader(String title) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surfaceVariant,
        borderRadius: BorderRadius.circular(6)
      ),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleSmall?.copyWith(
          fontWeight: FontWeight.w600,
          color: Theme.of(context).colorScheme.onSurface,
        ),
      ),
    );
  }

  Widget _buildSportList(List<DropdownItem> items, String? tempSelectedValue, Function(String?) onSelect) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        final isSelected = item.value == tempSelectedValue;

        return Column(
          children: [
            SelectableListTile(
              item: item,
              leading: SvgPicture.asset(
                _getSportIcon(item.value),
                width: 20,
                height: 20,
                colorFilter: ColorFilter.mode(
                  isSelected 
                      ? Theme.of(context).colorScheme.primary
                      : Theme.of(context).colorScheme.onSurface,
                  BlendMode.srcIn,
                ),
              ),
              isSelected: isSelected,
              onTap: () => onSelect(item.value),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Divider(height: 1),
            )
          ],
        );
      },
    );
  }

  void _showDropdownDialog() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(10)),
      ),
      builder: (BuildContext context) {
        String? tempSelectedValue = _selectedValue;

        return StatefulBuilder(
          builder: (context, setModalState) {
            return FilterWrapper(
              title: widget.title,
              onApply: () {
                if (tempSelectedValue != null) {
                  setState(() {
                    _selectedValue = tempSelectedValue;
                  });
                  widget.onChanged(_selectedValue!);
                }
                Navigator.of(context).pop();
              },
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _buildGroupHeader('Preferensi Olahragamu'),
                    _buildSportList(
                      widget.preferensiItems, 
                      tempSelectedValue,
                      (value) {
                        setModalState(() {
                          tempSelectedValue = value;
                        });
                      },
                    ),
                    
                    const SizedBox(height: 8),
                    
                    _buildGroupHeader('Semua Olahraga'),
                    _buildSportList(
                      widget.semuaItems,
                      tempSelectedValue,
                      (value) {
                        setModalState(() {
                          tempSelectedValue = value;
                        });
                      },
                    ),
                  ],
                ),
              ),
            );
          },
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
      onTap: _showDropdownDialog,
    );
  }
}