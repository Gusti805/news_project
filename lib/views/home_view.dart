import 'package:flutter/material.dart';
import 'package:get/get.dart';
// ignore: unused_import
import 'package:news_app_trpl_c/utils/app_colors.dart';
import '../widgets/category_chip.dart';

class HomeView extends StatelessWidget {
  HomeView({super.key});

  final RxString selectedCategory = 'All'.obs;

  final List<String> categories = [
    'All',
    'Politics',
    'Sports',
    'Health',
    'Tech',
    'Business',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('News App'),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 4, 131, 234),
  
      ),
      body: Column(
        children: [
          SizedBox(
            height: 60,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding:
                  const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                return CategoryChip(
                  category: categories[index],
                  selectedCategory: selectedCategory,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
