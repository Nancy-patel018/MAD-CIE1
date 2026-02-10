import 'package:flutter/material.dart';
import '../models/sample_data.dart';
import '../widgets/category_chip.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({Key? key}) : super(key: key);

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  String selectedCategory = 'Dog';

  final List<Map<String, dynamic>> dogCategories = [
    {
      'name': 'Dog Food',
      'icon': Icons.restaurant,
      'color': const Color(0xFFE8F5E9),
    },
    {
      'name': 'Dog Treats',
      'icon': Icons.cookie,
      'color': const Color(0xFFFFF3E0),
    },
    {
      'name': 'Dog Treatment',
      'icon': Icons.medical_services,
      'color': const Color(0xFFFCE4EC),
    },
    {
      'name': 'Dog Grooming',
      'icon': Icons.cleaning_services,
      'color': const Color(0xFFF3E5F5),
    },
    {
      'name': 'Dog Toys',
      'icon': Icons.sports_basketball,
      'color': const Color(0xFFE3F2FD),
    },
    {
      'name': 'Dog Accessories',
      'icon': Icons.shopping_bag,
      'color': const Color(0xFFFFF9C4),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Explore Categories'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // Search Bar
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search Product or Brand',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.grey[100],
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
            ),
          ),

          // Category Tabs
          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: SampleData.categories.length,
              itemBuilder: (context, index) {
                final category = SampleData.categories[index];
                if (category == 'All') return const SizedBox.shrink();
                return CategoryChip(
                  label: category,
                  isSelected: selectedCategory == category,
                  onTap: () {
                    setState(() {
                      selectedCategory = category;
                    });
                  },
                );
              },
            ),
          ),

          const SizedBox(height: 16),

          // Category Grid
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 1.1,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              itemCount: dogCategories.length,
              itemBuilder: (context, index) {
                final category = dogCategories[index];
                return _buildCategoryCard(
                  category['name'],
                  category['icon'],
                  category['color'],
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryCard(String name, IconData icon, Color backgroundColor) {
    return GestureDetector(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Opening $name'),
            duration: const Duration(seconds: 1),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withOpacity(0.1),
              spreadRadius: 1,
              blurRadius: 5,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: 48,
                color: const Color(0xFFFF8C42),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              name,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
