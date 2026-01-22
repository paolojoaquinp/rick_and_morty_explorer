/// Model representing a user profile for the swipe cards
class ProfileModel {
  final String id;
  final String name;
  final int age;
  final String location;
  final String distance;
  final String imageUrl;
  final List<String> tags;
  final bool isVerified;

  const ProfileModel({
    required this.id,
    required this.name,
    required this.age,
    required this.location,
    required this.distance,
    required this.imageUrl,
    required this.tags,
    this.isVerified = false,
  });
}

/// Mock data for profile cards
class MockProfiles {
  static const List<ProfileModel> profiles = [
    ProfileModel(
      id: '1',
      name: 'Ethan H.',
      age: 23,
      location: 'Florence, Italy',
      distance: '8 km away',
      imageUrl: 'assets/images/profile_ethan.png',
      tags: ['#nature', '#books', '#travel', '#movies', '#filmmaking'],
      isVerified: true,
    ),
    ProfileModel(
      id: '2',
      name: 'Sophia M.',
      age: 25,
      location: 'Milan, Italy',
      distance: '12 km away',
      imageUrl: 'assets/images/profile_ethan.png', // Using same placeholder
      tags: ['#photography', '#coffee', '#art', '#music'],
      isVerified: true,
    ),
    ProfileModel(
      id: '3',
      name: 'Lucas R.',
      age: 28,
      location: 'Rome, Italy',
      distance: '5 km away',
      imageUrl: 'assets/images/profile_ethan.png', // Using same placeholder
      tags: ['#fitness', '#cooking', '#travel', '#tech'],
      isVerified: false,
    ),
    ProfileModel(
      id: '4',
      name: 'Emma L.',
      age: 22,
      location: 'Venice, Italy',
      distance: '20 km away',
      imageUrl: 'assets/images/profile_ethan.png', // Using same placeholder
      tags: ['#design', '#fashion', '#yoga', '#dogs'],
      isVerified: true,
    ),
    ProfileModel(
      id: '5',
      name: 'Marco T.',
      age: 26,
      location: 'Naples, Italy',
      distance: '15 km away',
      imageUrl: 'assets/images/profile_ethan.png', // Using same placeholder
      tags: ['#sports', '#beach', '#nightlife', '#cars'],
      isVerified: false,
    ),
  ];
}
