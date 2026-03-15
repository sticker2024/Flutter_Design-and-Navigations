class Destination {
  final int id;
  final String name;
  final String location;
  final String description;
  final String longDescription;
  final int price;
  final double rating;
  final int reviews;
  final String imageUrl;
  final String category;
  final List<String> gallery;

  Destination({
    required this.id,
    required this.name,
    required this.location,
    required this.description,
    required this.longDescription,
    required this.price,
    required this.rating,
    required this.reviews,
    required this.imageUrl,
    required this.category,
    required this.gallery,
  });

  factory Destination.fromMap(Map<String, dynamic> map) {
    return Destination(
      id: map['id'],
      name: map['name'],
      location: map['location'],
      description: map['description'],
      longDescription: map['longDescription'],
      price: map['price'],
      rating: map['rating'],
      reviews: map['reviews'],
      imageUrl: map['imageUrl'],
      category: map['category'],
      gallery: List<String>.from(map['gallery']),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'location': location,
      'description': description,
      'longDescription': longDescription,
      'price': price,
      'rating': rating,
      'reviews': reviews,
      'imageUrl': imageUrl,
      'category': category,
      'gallery': gallery,
    };
  }
}