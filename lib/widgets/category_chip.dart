import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:news_app_trpl_c/utils/app_colors.dart';

class CategoryChip extends StatelessWidget {
  final String category;
  final RxString selectedCategory;

  const CategoryChip({
    super.key,
    required this.category,
    required this.selectedCategory,
  });

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final bool isSelected = selectedCategory.value == category;
      final bool showCheck = category == 'All' && isSelected;

      return GestureDetector(
        onTap: () => selectedCategory.value = category,
        child: Container(
          margin: const EdgeInsets.only(right: 10),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isSelected ? AppColor.primaryColor : Colors.grey[200],
            borderRadius: BorderRadius.circular(20),
            
          ),
        
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (showCheck) ...[
                const Icon(
                  Icons.check,
                  size: 16,
                  color: Colors.white,
                ),
                const SizedBox(width: 6),
              ],
              Text(
                category,
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
