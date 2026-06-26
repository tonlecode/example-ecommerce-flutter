/// A single catalogue item.
///
/// [imageUrl] is just a network URL — it works with any image host
/// (Google `lh3.googleusercontent.com` links, a CDN, Unsplash, etc.).
class Product {
  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.rating,
    required this.imageUrl,
    required this.description,
  });

  final String id;
  final String name;
  final String category;
  final double price;
  final double rating;
  final String imageUrl;
  final String description;
}
