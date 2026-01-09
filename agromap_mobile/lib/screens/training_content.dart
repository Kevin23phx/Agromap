import 'package:flutter/material.dart';
import '../constants/colors.dart';
import '../constants/text_styles.dart';
import '../data/sample_data.dart';
import '../models/opportunity.dart';
import '../widgets/opportunity_card.dart';
import 'detail_screen.dart';

class TrainingScreenContent extends StatefulWidget {
  const TrainingScreenContent({super.key});

  @override
  State<TrainingScreenContent> createState() => _TrainingScreenContentState();
}

class _TrainingScreenContentState extends State<TrainingScreenContent> {
  final _searchController = TextEditingController();
  List<Opportunity> _trainings = [];
  List<Opportunity> _filteredTrainings = [];

  @override
  void initState() {
    super.initState();
    _trainings = SampleData.getByType(OpportunityType.formation);
    _filteredTrainings = _trainings;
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
        _filteredTrainings = _trainings;
      } else {
        _filteredTrainings = _trainings.where((t) {
          return t.title.toLowerCase().contains(query) ||
              t.description.toLowerCase().contains(query);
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
                    const Text('🎓', style: TextStyle(fontSize: 32)),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Mini-formations', style: AppTextStyles.h2),
                          Text('Développez vos compétences', style: AppTextStyles.caption),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    hintText: 'Rechercher une formation...',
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
                colors: [AppColors.accentOrange, Color(0xFFD35400)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _StatItem(icon: Icons.school, value: '${_trainings.length}', label: 'Sessions'),
                _StatItem(icon: Icons.people, value: '500+', label: 'Inscrits'),
                _StatItem(icon: Icons.verified, value: '100%', label: 'Certifiée'),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Programmes disponibles', style: AppTextStyles.h3),
                Text('${_filteredTrainings.length}', style: AppTextStyles.h3.copyWith(color: AppColors.accentOrange)),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.only(bottom: 20),
              itemCount: _filteredTrainings.length,
              itemBuilder: (context, index) {
                return OpportunityCard(
                  opportunity: _filteredTrainings[index],
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetailScreen(opportunity: _filteredTrainings[index]),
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
