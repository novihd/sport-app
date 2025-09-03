import 'package:flutter/material.dart';
import 'package:sport_app/models/dropdown_item.dart';
import 'package:sport_app/ui/shared_component/filter_wrapper.dart';
import 'package:sport_app/ui/shared_component/selectable_list_tile.dart';

class PeriodFilterWidget {
  static Future<DropdownItem?> show({
    required BuildContext context,
    required String title,
    required List<DropdownItem> items,
    DropdownItem? selectedValue,
  }) async {
    return showModalBottomSheet<DropdownItem>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(10)),
      ),
      builder: (BuildContext context) {
        DropdownItem? tempSelectedValue = selectedValue;

        return StatefulBuilder(
          builder: (context, setModalState) {
            return FilterWrapper(
              title: title,
              onApply: () {
                Navigator.of(context).pop(tempSelectedValue);
              },
              child: ListView.separated(
                shrinkWrap: true,
                itemCount: items.length,
                separatorBuilder: (_, __) => const Divider(height: 1),
                itemBuilder: (context, index) {
                  final item = items[index];
                  final isSelected = item.value == tempSelectedValue?.value;

                  return SelectableListTile(
                    item: item,
                    isSelected: isSelected,
                    onTap: () {
                      setModalState(() {
                        tempSelectedValue = item;
                      });
                    },
                  );
                },
              ),
            );
          },
        );
      },
    );
  }
}