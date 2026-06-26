import '../models/product.dart';

/// Source of catalogue data.
///
/// For the demo this returns a static list. To go live, swap the bodies for
/// real API calls (e.g. an HTTP client) — callers don't need to change.
class ProductRepository {
  const ProductRepository();

  /// All products in the catalogue.
  List<Product> fetchProducts() => _demoProducts;

  /// Distinct categories, with an 'All' option first.
  List<String> categories() {
    return {'All', for (final p in _demoProducts) p.category}.toList();
  }
}

/// Static demo catalogue. Swap any [Product.imageUrl] for your own image URL.
const List<Product> _demoProducts = [
  Product(
    id: 'p1',
    name: 'Wireless Headphones',
    category: 'Audio',
    price: 129.99,
    rating: 4.6,
    imageUrl:
        'https://images.unsplash.com/photo-1505740420928-5e560c06d30e?w=600&q=80',
    description:
        'Over-ear wireless headphones with active noise cancellation and '
        '30-hour battery life. Crisp highs, deep bass, all-day comfort.',
  ),
  Product(
    id: 'p2',
    name: 'Smart Watch',
    category: 'Wearables',
    price: 199.00,
    rating: 4.4,
    imageUrl:
        'https://images.unsplash.com/photo-1523275335684-37898b6baf30?w=600&q=80',
    description:
        'Track workouts, heart rate and sleep. Always-on AMOLED display with '
        'a slim aluminium body and 7-day battery.',
  ),
  Product(
    id: 'p3',
    name: 'Running Sneakers',
    category: 'Footwear',
    price: 89.50,
    rating: 4.7,
    imageUrl:
        'https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=600&q=80',
    description:
        'Lightweight running shoes with responsive cushioning and a breathable '
        'knit upper. Built for daily miles.',
  ),
  Product(
    id: 'p4',
    name: 'Instant Camera',
    category: 'Photography',
    price: 74.99,
    rating: 4.3,
    imageUrl:
        'https://images.unsplash.com/photo-1496181133206-80ce9b88a853?w=600&q=80',
    description:
        'Point, shoot and print in seconds. Retro design, automatic exposure '
        'and a built-in selfie mirror.',
  ),
  Product(
    id: 'p5',
    name: 'Sunglasses',
    category: 'Accessories',
    price: 45.00,
    rating: 4.2,
    imageUrl:
        'https://images.unsplash.com/photo-1572635196237-14b3f281503f?w=600&q=80',
    description:
        'Polarised UV400 lenses in a classic frame. Scratch-resistant and '
        'feather-light for everyday wear.',
  ),
  Product(
    id: 'p6',
    name: 'Mechanical Keyboard',
    category: 'Computing',
    price: 119.00,
    rating: 4.8,
    imageUrl:
        'https://images.unsplash.com/photo-1587829741301-dc798b83add3?w=600&q=80',
    description:
        'Hot-swappable mechanical keyboard with per-key RGB, tactile switches '
        'and a sturdy aluminium plate.',
  ),
  Product(
    id: 'p7',
    name: 'Leather Backpack',
    category: 'Bags',
    price: 159.99,
    rating: 4.5,
    imageUrl:
        'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=600&q=80',
    description:
        'Full-grain leather backpack with a padded laptop sleeve and brass '
        'hardware. Ages beautifully with use.',
  ),
  Product(
    id: 'p8',
    name: 'Bluetooth Speaker',
    category: 'Audio',
    price: 59.99,
    rating: 4.4,
    imageUrl:
        'https://images.unsplash.com/photo-1608043152269-423dbba4e7e1?w=600&q=80',
    description:
        'Pocket-sized speaker with surprisingly big sound, IPX7 waterproofing '
        'and 12 hours of playback.',
  ),
];
