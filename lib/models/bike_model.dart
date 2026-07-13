class Bike {
  final String id;
  final String name;
  final String model;
  final String pricePerDay;
  final String mileage;
  final String imageUrl;
  final String description;

  Bike({
    required this.id,
    required this.name,
    required this.model,
    required this.pricePerDay,
    required this.mileage,
    required this.imageUrl,
    required this.description,
  });
}

final List<Bike> sampleBikes = [
  Bike(
    id: 'yamaha_r15',
    name: 'Yamaha',
    model: 'R15 V4',
    pricePerDay: '1800',
    mileage: '40 kmpl',
    imageUrl: 'https://images.unsplash.com/photo-1558981403-c5f9899a28bc?q=80&w=800&auto=format&fit=crop',
    description: 'A legendary supersport bike with racing DNA and advanced features.',
  ),
  Bike(
    id: '2',
    name: 'Royal Enfield',
    model: 'Hunter 350',
    pricePerDay: '1200',
    mileage: '35 kmpl',
    imageUrl: 'https://images.unsplash.com/photo-1599819811279-d5ad9cccf838?q=80&w=800&auto=format&fit=crop',
    description: 'Modern retro roadster for effortless city riding.',
  ),
  Bike(
    id: '3',
    name: 'TVS',
    model: 'Ronin',
    pricePerDay: '1000',
    mileage: '42 kmpl',
    imageUrl: 'https://images.unsplash.com/photo-1591637333184-19aa84b3e01f?q=80&w=800&auto=format&fit=crop',
    description: 'Versatile scrambler-style bike for all-day comfort.',
  ),
  Bike(
    id: '4',
    name: 'Honda',
    model: 'CBR 650R',
    pricePerDay: '2500',
    mileage: '20 kmpl',
    imageUrl: 'https://images.unsplash.com/photo-1558981403-c5f9899a28bc?q=80&w=800&auto=format&fit=crop',
    description: 'Powerful four-cylinder sports bike with sleek black finish.',
  ),
];
