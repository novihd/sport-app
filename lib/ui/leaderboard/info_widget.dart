import 'package:dotted_line/dotted_line.dart';
import 'package:flutter/material.dart';
import 'package:sport_app/models/dropdown_item.dart';
import 'package:sport_app/ui/shared_component/filter_wrapper.dart';

class InfoWidget {
  Future<DropdownItem?> show({
    required BuildContext context,
    required String title,
    DropdownItem? selectedValue,
  }) async {
    final result = [
      DropdownItem(value: 'menang', label: 'Menang', subtitle: '+100 Pts', isSelected: false),
      DropdownItem(value: 'draw', label: 'Draw', subtitle: '+50 Pts', isSelected: false),
      DropdownItem(value: 'kalah', label: 'Kalah', subtitle: '-50 Pts', isSelected: true)
    ];
    
    return showModalBottomSheet<DropdownItem>(
      context: context,
      isScrollControlled: true,
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.8,
      ),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(10)),
      ),
      builder: (BuildContext context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            return SingleChildScrollView(
              child: FilterWrapper(
                title: title,
                useFooterButton: false,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Kamu harus menyelesaikan pertandingan untuk dapat mendapatkan point.', 
                        style: Theme.of(context).textTheme.bodyMedium
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Hasil Pertandingan', 
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600)
                      ),
                      const SizedBox(height: 12),
                      
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.1)
                          ),
                          borderRadius: BorderRadius.circular(8)
                        ),
                        child: ListView.separated(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: result.length,
                          separatorBuilder: (context, index) => DottedLine(
                            dashColor: Theme.of(context).colorScheme.outline
                          ),
                          itemBuilder: (context, index) {
                            return Padding(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              child: pointWidget(
                                context: context, 
                                label: result[index].label, 
                                point: result[index].subtitle!, 
                                isLose: result[index].isSelected
                              ),
                            );
                          },
                        ),
                      ),
                      
                      const SizedBox(height: 16),
                      Text(
                        'Bonus Point', 
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w600)
                      ),
                      const SizedBox(height: 12),
                      
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: Theme.of(context).colorScheme.onSurface.withOpacity(0.1)
                          ),
                          borderRadius: BorderRadius.circular(8)
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start, // Tambahkan alignment
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Bonus Kemenangan', 
                                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontWeight: FontWeight.w500)
                                ),
                                pointContainer(context: context, point: 'n x 5 Pts')
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Point (n) didapatkan berdasarkan selisih peringkat dengan lawan di leaderboard. Nilai point maksimum yang dapat ditambahkan adalah 20 Pts',
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.7)
                              )
                            )
                          ],
                        )
                      ),
                      const SizedBox(height: 12),
                      SizedBox(height: MediaQuery.of(context).padding.bottom),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget pointWidget({required BuildContext context, required String label, required String point, bool isLose = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: Theme.of(context).textTheme.bodyMedium),
        pointContainer(context: context, point: point, isLose: isLose)
      ],
    );
  }

  Widget pointContainer({required BuildContext context, required String point, bool isLose = false}) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: isLose 
          ? const Color(0xFFFDE3E1) 
          : const Color(0xFFE3F6F1),
        borderRadius: BorderRadius.circular(6)
      ),
      child: Text(
        point, 
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
          color: isLose ? const Color(0xFFF44335) : const Color(0xFF00C48C)
        )
      ),
    );
  }
}