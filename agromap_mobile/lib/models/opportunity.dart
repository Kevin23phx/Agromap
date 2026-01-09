/// Model representing a job opportunity or agricultural listing
class Opportunity {
  final String id;
  final String title;
  final String description;
  final String location;
  final String organization;
  final OpportunityType type;
  final String? salary;
  final List<String> requirements;
  final List<String> skills;
  final String icon;
  final double? latitude;
  final double? longitude;

  Opportunity({
    required this.id,
    required this.title,
    required this.description,
    required this.location,
    required this.organization,
    required this.type,
    this.salary,
    required this.requirements,
    required this.skills,
    required this.icon,
    this.latitude,
    this.longitude,
  });
}

enum OpportunityType {
  emploi,    // Job
  formation, // Training
  materiel,  // Equipment
  ferme,     // Farm
  ong,       // NGO Project
}

extension OpportunityTypeExtension on OpportunityType {
  String get displayName {
    switch (this) {
      case OpportunityType.emploi:
        return 'Emploi';
      case OpportunityType.formation:
        return 'Formation';
      case OpportunityType.materiel:
        return 'Matériel';
      case OpportunityType.ferme:
        return 'Ferme';
      case OpportunityType.ong:
        return 'Projet ONG';
    }
  }

  String get emoji {
    switch (this) {
      case OpportunityType.emploi:
        return '💼';
      case OpportunityType.formation:
        return '🎓';
      case OpportunityType.materiel:
        return '🚜';
      case OpportunityType.ferme:
        return '🌾';
      case OpportunityType.ong:
        return '🤝';
    }
  }
}
