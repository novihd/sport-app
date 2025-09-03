class DropdownItem {
  final String value;
  final String label;
  final String? subtitle;
  final bool isSelected;

  DropdownItem({
    required this.value,
    required this.label,
    this.subtitle,
    this.isSelected = false,
  });

  DropdownItem copyWith({
    String? value,
    String? label,
    String? subtitle,
    bool? isSelected,
  }) {
    return DropdownItem(
      value: value ?? this.value,
      label: label ?? this.label,
      subtitle: subtitle ?? this.subtitle,
      isSelected: isSelected ?? this.isSelected,
    );
  }
}
