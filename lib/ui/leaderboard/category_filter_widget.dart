import 'package:flutter/material.dart';
import 'package:sport_app/models/dropdown_item.dart';
import 'package:sport_app/models/filter_group.dart';
import 'package:sport_app/ui/shared_component/dropdown_widget.dart';
import 'package:sport_app/ui/shared_component/filter_wrapper.dart';
import 'package:sport_app/ui/shared_component/selectable_list_tile.dart';

class CategoryFilterWidget extends StatefulWidget {
  final String title;
  final List<FilterGroup>? groups;
  final List<DropdownItem>? simpleItems;
  final String? selectedValue;
  final Function(String) onChanged;
  final String? hint;
  final double? width;
  final EdgeInsetsGeometry? padding;
  final bool useRadioButtons;
  
  const CategoryFilterWidget({
    super.key,
    required this.title,
    required this.onChanged,
    this.groups,
    this.simpleItems,
    this.selectedValue,
    this.hint,
    this.width,
    this.padding,
    this.useRadioButtons = false,
  });

  @override
  State<CategoryFilterWidget> createState() => _CategoryFilterWidgetState();
}


class _CategoryFilterWidgetState extends State<CategoryFilterWidget> {
  String? _selectedValue;

  @override
  void initState() {
    super.initState();
    _selectedValue = widget.selectedValue;
  }

  DropdownItem? get selectedItem {
    if (_selectedValue == null) return null;
    
    if (widget.groups != null) {
      // Cari di semua groups
      for (var group in widget.groups!) {
        try {
          return group.items.firstWhere(
            (item) => item.value == _selectedValue,
          );
        } catch (e) {
          continue;
        }
      }
    } else if (widget.simpleItems != null) {
      // Cari di simple items
      try {
        return widget.simpleItems!.firstWhere(
          (item) => item.value == _selectedValue,
        );
      } catch (e) {
        return null;
      }
    }
    
    return null;
  }

  Widget _buildGroupHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Text(
        title,
        style: Theme.of(context).textTheme.titleSmall?.copyWith(
          fontWeight: FontWeight.w600,
          color: Theme.of(context).colorScheme.onSurface,
        ),
      ),
    );
  }

  Widget _buildItemList(List<DropdownItem> items, String? tempSelectedValue, Function(String?) onSelect) {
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

  void _showFilterDialog() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      isScrollControlled: true,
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
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (widget.groups != null) ...[
                      for (var group in widget.groups!) ...[
                        const SizedBox(height: 16),
                        _buildGroupHeader(group.title),
                        _buildItemList(
                          group.items,
                          tempSelectedValue,
                          (value) {
                            setModalState(() {
                              tempSelectedValue = value;
                            });
                          },
                        ),
                      ],
                    ],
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
      onTap: _showFilterDialog,
    );
  }
}