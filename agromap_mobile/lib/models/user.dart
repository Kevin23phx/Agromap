/// Model representing a user of the application
class User {
  final String id;
  final String name;
  final String email;
  final String? phone;
  final String? location;

  User({
    required this.id,
    required this.name,
    required this.email,
    this.phone,
    this.location,
  });

  // Mock user for demonstration
  static User get mock => User(
        id: '1',
        name: 'Amadou Diallo',
        email: 'amadou.diallo@example.com',
        phone: '+226 70 12 34 56',
        location: 'Ouagadougou',
      );
}
