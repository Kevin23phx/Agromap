import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../constants/text_styles.dart';
import '../data/sample_data.dart';
import '../models/opportunity.dart';
import '../widgets/opportunity_card.dart';
import 'detail_screen.dart';

class EquipmentScreenContent extends StatefulWidget {
  const EquipmentScreenContent({super.key});

  @override
  State<EquipmentScreenContent> createState() => _EquipmentScreenContentState();
}

class _EquipmentScreenContentState extends State<EquipmentScreenContent> {
  final _searchController = TextEditingController();
  List<Opportunity> _equipment = [];
  List<Opportunity> _filteredEquipment = [];

  @override
  void initState() {
    super.initState();
    _equipment = SampleData.getByType(OpportunityType.materiel);
    _filteredEquipment = _equipment;
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      if (query.isEmpty) {
        _filteredEquipment = _equipment;
      } else {
        _filteredEquipment = _equipment.where((e) {
          return e.title.toLowerCase().contains(query) ||
              e.description.toLowerCase().contains(query);
        }).toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          // Header
          Container(
            color: AppColors.white,
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Text('🚜', style: TextStyle(fontSize: 32)),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Matériel partagé', style: AppTextStyles.h2),
                          Text('Équipement disponible', style: AppTextStyles.caption),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Rechercher du matériel...',
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(24),
                      borderSide: const BorderSide(color: AppColors.grayLight),
                    ),
                    filled: true,
                    fillColor: AppColors.grayLightest,
                    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  ),
                ),
              ],
            ),
          ),
          // Stats Banner
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [AppColors.info, Color(0xFF2980B9)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _StatItem(icon: Icons.agriculture, value: '${_equipment.length}', label: 'Outils'),
                _StatItem(icon: Icons.location_on, value: '8', label: 'Zones'),
                _StatItem(icon: Icons.trending_down, value: '-30%', label: 'Coût'),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Matériel disponible', style: AppTextStyles.h3),
                Text('${_filteredEquipment.length}', style: AppTextStyles.h3.copyWith(color: AppColors.info)),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.only(bottom: 20),
              itemCount: _filteredEquipment.length,
              itemBuilder: (context, index) {
                return OpportunityCard(
                  opportunity: _filteredEquipment[index],
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetailScreen(opportunity: _filteredEquipment[index]),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  const _StatItem({required this.icon, required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: AppColors.white, size: 24),
        const SizedBox(height: 4),
        Text(value, style: AppTextStyles.bodyBold.copyWith(color: AppColors.white)),
        Text(label, style: AppTextStyles.small.copyWith(color: AppColors.white)),
      ],
    );
  }
}
