import '../models/opportunity.dart';

/// Sample data for demonstration purposes
class SampleData {
  static List<Opportunity> get opportunities => [
        Opportunity(
          id: '1',
          title: 'Agent de culture maraîchère',
          description:
              'Nous recherchons un agent de culture pour notre ferme de production de légumes biologiques. Vous serez responsable de la plantation, de l\'entretien et de la récolte des cultures maraîchères.',
          location: 'Ouagadougou, Kadiogo',
          organization: 'Ferme Bio Wend-Panga',
          type: OpportunityType.emploi,
          salary: '150,000 FCFA/mois',
          requirements: [
            'Expérience en agriculture biologique',
            'Connaissances en irrigation',
            'Disponibilité immédiate',
          ],
          skills: ['Maraîchage', 'Irrigation', 'Agriculture bio'],
          icon: '🌾',
          latitude: 12.3714,
          longitude: -1.5197,
        ),
        Opportunity(
          id: '2',
          title: 'Formation en gestion de ferme',
          description:
              'Formation pratique de 3 mois sur la gestion efficace d\'une exploitation agricole. Apprenez les techniques modernes de gestion, la comptabilité agricole et le marketing des produits.',
          location: 'Bobo-Dioulasso, Houet',
          organization: 'Centre AFIDA',
          type: OpportunityType.formation,
          salary: 'Gratuit',
          requirements: [
            'Âge: 18-35 ans',
            'Intérêt pour l\'agriculture',
            'Niveau primaire minimum',
          ],
          skills: ['Gestion', 'Comptabilité', 'Marketing'],
          icon: '🎓',
          latitude: 11.1773,
          longitude: -4.2894,
        ),
        Opportunity(
          id: '3',
          title: 'Tracteur disponible à la location',
          description:
              'Tracteur John Deere 50CV disponible pour labour et préparation de terrain. Service de location avec chauffeur expérimenté. Tarif dégressif pour grandes surfaces.',
          location: 'Koudougou, Boulkiemdé',
          organization: 'Coopérative Laafi',
          type: OpportunityType.materiel,
          salary: '35,000 FCFA/jour',
          requirements: [
            'Réservation 48h à l\'avance',
            'Carburant à la charge du client',
          ],
          skills: ['Labour', 'Préparation terrain'],
          icon: '🚜',
          latitude: 12.2529,
          longitude: -2.3621,
        ),
        Opportunity(
          id: '4',
          title: 'Technicien agricole',
          description:
              'Projet de développement agricole cherche technicien pour accompagner les producteurs locaux dans l\'adoption de pratiques agro-écologiques durables.',
          location: 'Fada N\'Gourma, Gourma',
          organization: 'ONG Terres Vertes',
          type: OpportunityType.ong,
          salary: '200,000 FCFA/mois',
          requirements: [
            'Diplôme en agronomie',
            'Expérience terrain 2 ans minimum',
            'Permis de conduire B',
          ],
          skills: ['Agro-écologie', 'Formation', 'Suivi-évaluation'],
          icon: '🤝',
          latitude: 12.0614,
          longitude: 0.3556,
        ),
        Opportunity(
          id: '5',
          title: 'Ouvrier agricole permanent',
          description:
              'Grande ferme de production de riz recherche ouvriers agricoles pour travaux de semis, entretien et récolte. Contrat permanent avec avantages sociaux.',
          location: 'Banfora, Comoé',
          organization: 'Rizerie du Sud-Ouest',
          type: OpportunityType.emploi,
          salary: '120,000 FCFA/mois',
          requirements: [
            'Bonne condition physique',
            'Disponibilité pour travail saisonnier intense',
          ],
          skills: ['Riziculture', 'Travail en équipe'],
          icon: '🌾',
          latitude: 10.6333,
          longitude: -4.7500,
        ),
        Opportunity(
          id: '6',
          title: 'Formation en aviculture moderne',
          description:
              'Apprenez les techniques modernes d\'élevage de volailles, la gestion sanitaire, l\'alimentation et la commercialisation. Formation certifiante de 2 mois.',
          location: 'Ouahigouya, Yatenga',
          organization: 'Institut Rural Sahel',
          type: OpportunityType.formation,
          salary: '25,000 FCFA (inscription)',
          requirements: [
            'Motivation pour l\'élevage',
            'Savoir lire et écrire',
          ],
          skills: ['Aviculture', 'Gestion sanitaire', 'Commerce'],
          icon: '🎓',
          latitude: 13.5828,
          longitude: -2.4214,
        ),
        Opportunity(
          id: '7',
          title: 'Pompe d\'irrigation solaire',
          description:
              'Système de pompage solaire complet pour irrigation. Capacité 20m³/h. Idéal pour cultures maraîchères. Installation et formation incluses.',
          location: 'Dori, Séno',
          organization: 'Union des Producteurs',
          type: OpportunityType.materiel,
          salary: '15,000 FCFA/semaine',
          requirements: [
            'Avoir un puits ou forage fonctionnel',
            'Caution de 100,000 FCFA',
          ],
          skills: ['Irrigation', 'Maraîchage'],
          icon: '🚜',
          latitude: 14.0333,
          longitude: -0.0333,
        ),
        Opportunity(
          id: '8',
          title: 'Responsable de production agricole',
          description:
              'Supervision d\'une exploitation de 50 hectares en production de céréales et légumineuses. Gestion d\'équipe de 15 personnes. Planification et suivi des cultures.',
          location: 'Tenkodogo, Boulgou',
          organization: 'SOPRODA Burkina',
          type: OpportunityType.emploi,
          salary: '300,000 FCFA/mois',
          requirements: [
            'Bac+3 minimum en agronomie',
            'Expérience de management 3 ans',
            'Maîtrise des cultures céréalières',
          ],
          skills: ['Management', 'Agronomie', 'Planification'],
          icon: '💼',
          latitude: 11.7833,
          longitude: -0.3667,
        ),
        Opportunity(
          id: '9',
          title: 'Stage en apiculture',
          description:
              'Stage pratique de 6 semaines en apiculture traditionnelle et moderne. Installation de ruches, récolte du miel, conditionnement et commercialisation.',
          location: 'Gaoua, Poni',
          organization: 'Miel du Burkina',
          type: OpportunityType.formation,
          salary: 'Gratuit + hébergement',
          requirements: [
            'Âge 18-30 ans',
            'Pas d\'allergie aux piqûres',
            'Intérêt pour l\'apiculture',
          ],
          skills: ['Apiculture', 'Conditionnement', 'Vente'],
          icon: '🎓',
          latitude: 10.3333,
          longitude: -3.1833,
        ),
        Opportunity(
          id: '10',
          title: 'Décortiqueuse de riz',
          description:
              'Machine décortiqueuse de riz, capacité 500kg/heure. État excellent. Disponible pour location courte et longue durée. Opérateur disponible si besoin.',
          location: 'Ouagadougou, Kadiogo',
          organization: 'Agri-Services SARL',
          type: OpportunityType.materiel,
          salary: '25,000 FCFA/jour',
          requirements: [
            'Électricité triphasée nécessaire',
            'Espace de travail adéquat',
          ],
          skills: ['Transformation', 'Riziculture'],
          icon: '🚜',
          latitude: 12.3714,
          longitude: -1.5197,
        ),
        Opportunity(
          id: '11',
          title: 'Animateur rural',
          description:
              'ONG internationale recherche animateur pour sensibilisation et formation des communautés rurales aux pratiques agro-pastorales durables.',
          location: 'Kaya, Sanmatenga',
          organization: 'Développement Sans Frontières',
          type: OpportunityType.ong,
          salary: '180,000 FCFA/mois',
          requirements: [
            'Expérience en animation communautaire',
            'Langues locales souhaitées (Mooré)',
            'Permis moto',
          ],
          skills: ['Animation', 'Communication', 'Agro-pastoralisme'],
          icon: '🤝',
          latitude: 13.0833,
          longitude: -1.0833,
        ),
        Opportunity(
          id: '12',
          title: 'Vétérinaire assistant',
          description:
              'Centre vétérinaire rural recherche assistant pour soins aux animaux d\'élevage. Formation continue assurée. Possibilité d\'évolution.',
          location: 'Bobo-Dioulasso, Houet',
          organization: 'Clinique Vétérinaire Sahel',
          type: OpportunityType.emploi,
          salary: '140,000 FCFA/mois',
          requirements: [
            'Formation en santé animale',
            'Expérience avec bovins/ovins',
            'Disponibilité pour déplacements',
          ],
          skills: ['Soins vétérinaires', 'Élevage', 'Diagnostic'],
          icon: '💼',
          latitude: 11.1773,
          longitude: -4.2894,
        ),
      ];

  /// Get opportunities filtered by type
  static List<Opportunity> getByType(OpportunityType type) {
    return opportunities.where((o) => o.type == type).toList();
  }

  /// Get opportunities by location
  static List<Opportunity> getByLocation(String location) {
    return opportunities
        .where((o) => o.location.toLowerCase().contains(location.toLowerCase()))
        .toList();
  }
}
