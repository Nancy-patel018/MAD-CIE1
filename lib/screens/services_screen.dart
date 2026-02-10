import 'package:flutter/material.dart';
import '../models/sample_data.dart';
import '../widgets/service_card.dart';

class ServicesScreen extends StatefulWidget {
  const ServicesScreen({Key? key}) : super(key: key);

  @override
  State<ServicesScreen> createState() => _ServicesScreenState();
}

class _ServicesScreenState extends State<ServicesScreen> {
  String selectedFilter = 'All';

  final List<String> serviceFilters = [
    'All',
    'Grooming',
    'Care',
    'Health',
  ];

  final List<Map<String, dynamic>> serviceCategories = [
    {
      'name': 'Grooming',
      'icon': Icons.cut,
      'color': const Color(0xFF6C5CE7),
    },
    {
      'name': 'Teeth Grooming',
      'icon': Icons.brush,
      'color': const Color(0xFF00B894),
    },
    {
      'name': 'Flea Treatment',
      'icon': Icons.healing,
      'color': const Color(0xFFFF6B6B),
    },
    {
      'name': 'Paw Treatment',
      'icon': Icons.pets,
      'color': const Color(0xFF4ECDC4),
    },
    {
      'name': 'Medical Care',
      'icon': Icons.medical_services,
      'color': const Color(0xFFFFA502),
    },
    {
      'name': 'Spa Services',
      'icon': Icons.spa,
      'color': const Color(0xFFB33771),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Services'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Service Categories Grid
            Padding(
              padding: const EdgeInsets.all(16),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  childAspectRatio: 0.85,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemCount: serviceCategories.length,
                itemBuilder: (context, index) {
                  final category = serviceCategories[index];
                  return _buildServiceCategoryCard(
                    category['name'],
                    category['icon'],
                    category['color'],
                  );
                },
              ),
            ),

            const SizedBox(height: 8),

            // Filter Chips
            SizedBox(
              height: 45,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: serviceFilters.length,
                itemBuilder: (context, index) {
                  final filter = serviceFilters[index];
                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedFilter = filter;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 10,
                      ),
                      margin: const EdgeInsets.only(right: 8),
                      decoration: BoxDecoration(
                        color: selectedFilter == filter
                            ? const Color(0xFFFF8C42)
                            : Colors.grey[200],
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Center(
                        child: Text(
                          filter,
                          style: TextStyle(
                            color: selectedFilter == filter
                                ? Colors.white
                                : Colors.black87,
                            fontWeight: selectedFilter == filter
                                ? FontWeight.bold
                                : FontWeight.normal,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 16),

            // Services List
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: SampleData.services
                    .where((service) =>
                        selectedFilter == 'All' ||
                        service.category == selectedFilter)
                    .map((service) => Padding(
                          padding: const EdgeInsets.only(bottom: 16),
                          child: Container(
                            height: 180,
                            child: ServiceCard(service: service),
                          ),
                        ))
                    .toList(),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildServiceCategoryCard(
    String name,
    IconData icon,
    Color color,
  ) {
    return GestureDetector(
      onTap: () {
        setState(() {
          if (serviceFilters.contains(name)) {
            selectedFilter = name;
          }
        });
      },
      child: Container(
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: color.withOpacity(0.3),
            width: 1,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: 28,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              name,
              style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
            ),
          ],
        ),
      ),
    );
  }
}
