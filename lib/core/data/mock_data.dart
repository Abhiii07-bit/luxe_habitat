import 'package:flutter/material.dart';
import '../models/models.dart';

class MockData {
  // Using reliable Unsplash direct IDs for consistent loading
  static const _sofaImages = [
    'https://images.unsplash.com/photo-1555041469-a586c61ea9bc?w=800&q=80',
    'https://images.unsplash.com/photo-1550254478-ead40cc54513?w=800&q=80',
    'https://images.unsplash.com/photo-1493663284031-b7e3aefcae8e?w=800&q=80',
    'https://images.unsplash.com/photo-1540574163026-643ea20ade25?w=800&q=80',
  ];

  static const _chairImages = [
    'https://images.unsplash.com/photo-1592078615290-033ee584e267?w=800&q=80',
    'https://images.unsplash.com/photo-1506439773649-6e0eb8cfb237?w=800&q=80',
    'https://images.unsplash.com/photo-1580480055273-228ff5388ef8?w=800&q=80',
    'https://images.unsplash.com/photo-1581539250439-c96689b516dd?w=800&q=80',
  ];

  static const _tableImages = [
    'https://images.unsplash.com/photo-1530018607912-eff2daa1bce4?w=800&q=80',
    'https://images.unsplash.com/photo-1533090481720-856c6e3c1fdc?w=800&q=80',
    'https://images.unsplash.com/photo-1611269154421-4e27233ac5c7?w=800&q=80',
    'https://images.unsplash.com/photo-1598300042247-d088f8ab3a91?w=800&q=80',
  ];

  static const _lampImages = [
    'https://images.unsplash.com/photo-1507473885765-e6ed057ab6fe?w=800&q=80',
    'https://images.unsplash.com/photo-1513506003901-1e6a229e2d15?w=800&q=80',
    'https://images.unsplash.com/photo-1540932239986-30128078f3c5?w=800&q=80',
    'https://images.unsplash.com/photo-1543198126-a8ad8e47fb22?w=800&q=80',
  ];

  static const _decorImages = [
    'https://images.unsplash.com/photo-1586023492125-27b2c045efd7?w=800&q=80',
    'https://images.unsplash.com/photo-1616046229478-9901c5536a45?w=800&q=80',
    'https://images.unsplash.com/photo-1600210492486-724fe5c67fb0?w=800&q=80',
    'https://images.unsplash.com/photo-1583847268964-b28dc8f51f92?w=800&q=80',
  ];

  static const _bedImages = [
    'https://images.unsplash.com/photo-1505693416388-ac5ce068fe85?w=800&q=80',
    'https://images.unsplash.com/photo-1522771739844-6a9f6d5f14af?w=800&q=80',
    'https://images.unsplash.com/photo-1540518614846-7eded433c457?w=800&q=80',
    'https://images.unsplash.com/photo-1617325247661-675ab4b64ae2?w=800&q=80',
  ];

  static final List<ProductCategory> categories = [
    const ProductCategory(
      name: 'All',
      icon: Icons.apps_rounded,
      imageUrl: 'https://images.unsplash.com/photo-1618221195710-dd6b41faaea6?w=400&q=80',
    ),
    const ProductCategory(
      name: 'Sofas',
      icon: Icons.weekend_rounded,
      imageUrl: 'https://images.unsplash.com/photo-1555041469-a586c61ea9bc?w=400&q=80',
    ),
    const ProductCategory(
      name: 'Chairs',
      icon: Icons.chair_rounded,
      imageUrl: 'https://images.unsplash.com/photo-1592078615290-033ee584e267?w=400&q=80',
    ),
    const ProductCategory(
      name: 'Tables',
      icon: Icons.table_restaurant_rounded,
      imageUrl: 'https://images.unsplash.com/photo-1530018607912-eff2daa1bce4?w=400&q=80',
    ),
    const ProductCategory(
      name: 'Lighting',
      icon: Icons.light_rounded,
      imageUrl: 'https://images.unsplash.com/photo-1507473885765-e6ed057ab6fe?w=400&q=80',
    ),
    const ProductCategory(
      name: 'Decor',
      icon: Icons.deck_rounded,
      imageUrl: 'https://images.unsplash.com/photo-1586023492125-27b2c045efd7?w=400&q=80',
    ),
    const ProductCategory(
      name: 'Beds',
      icon: Icons.bed_rounded,
      imageUrl: 'https://images.unsplash.com/photo-1505693416388-ac5ce068fe85?w=400&q=80',
    ),
  ];

  static final List<Product> products = [
    // Sofas
    Product(
      id: 'sofa-1',
      name: 'Velvet Cloud Sofa',
      description:
          'Sink into luxury with our Velvet Cloud Sofa. Handcrafted with premium Italian velvet upholstery and a solid walnut frame, this sofa transforms any living space into an elegant retreat. The deep cushioning provides exceptional comfort while maintaining its sophisticated silhouette. Perfect for modern living rooms, it seats three comfortably and pairs beautifully with minimalist or contemporary decor.',
      price: 189999,
      originalPrice: 259999,
      category: 'Sofas',
      imageUrls: _sofaImages,
      arModelUrl: 'https://modelviewer.dev/shared-assets/models/Astronaut.glb',
      rating: 4.8,
      reviewCount: 342,
      colors: ['Emerald', 'Navy', 'Charcoal', 'Blush'],
      dimensions: '220 × 90 × 85 cm',
      material: 'Italian Velvet, Walnut Wood',
      isFeatured: true,
      isNew: false,
    ),
    Product(
      id: 'sofa-2',
      name: 'Nordic Haven Sectional',
      description:
          'The Nordic Haven Sectional combines Scandinavian minimalism with modern comfort. Its modular design allows you to configure it to suit any room layout. Upholstered in a durable yet soft bouclé fabric, this piece adapts to your lifestyle. The reversible chaise can be placed on either side, while hidden storage compartments keep your throws and remotes organized.',
      price: 319999,
      category: 'Sofas',
      imageUrls: _sofaImages.reversed.toList(),
      arModelUrl: 'https://modelviewer.dev/shared-assets/models/Astronaut.glb',
      rating: 4.9,
      reviewCount: 187,
      colors: ['Cream', 'Stone', 'Sage'],
      dimensions: '310 × 180 × 80 cm',
      material: 'Bouclé Fabric, Oak Wood',
      isFeatured: true,
      isNew: true,
    ),
    Product(
      id: 'sofa-3',
      name: 'Milano Leather Couch',
      description:
          'Crafted from full-grain Italian leather, the Milano is the embodiment of timeless sophistication. Its sleek mid-century lines make it a statement piece in any modern interior. The leather develops a beautiful patina over time, making each couch uniquely yours. Foam and feather cushion blend ensures unmatched comfort for years.',
      price: 349999,
      originalPrice: 419999,
      category: 'Sofas',
      imageUrls: _sofaImages,
      rating: 4.7,
      reviewCount: 214,
      colors: ['Cognac', 'Black', 'Tan'],
      dimensions: '230 × 95 × 82 cm',
      material: 'Full-Grain Italian Leather, Steel',
      isFeatured: false,
    ),

    // Chairs
    Product(
      id: 'chair-1',
      name: 'Eames Replica Lounger',
      description:
          'A faithful homage to the iconic mid-century masterpiece. This lounger features molded plywood with a walnut finish and premium aniline leather cushions. The five-point base swivels 360° for effortless movement. Perfectly angled at 15° for optimal reading posture, this is the ultimate companion for your study or reading nook.',
      price: 104999,
      originalPrice: 129999,
      category: 'Chairs',
      imageUrls: _chairImages,
      arModelUrl: 'https://modelviewer.dev/shared-assets/models/Astronaut.glb',
      rating: 4.9,
      reviewCount: 528,
      colors: ['Walnut/Black', 'Cherry/Cream'],
      dimensions: '84 × 82 × 92 cm',
      material: 'Aniline Leather, Molded Plywood',
      isFeatured: true,
    ),
    Product(
      id: 'chair-2',
      name: 'Zen Accent Chair',
      description:
          'Inspired by Japanese aesthetics, the Zen Accent Chair features a low-profile silhouette with clean lines. The woven rattan back adds natural texture and breathability, while the linen-blend seat cushion offers cloud-like comfort. Ideal for bedrooms, entryways, and minimalist living spaces. Lightweight yet sturdy, it is easy to move around.',
      price: 69999,
      category: 'Chairs',
      imageUrls: _chairImages.reversed.toList(),
      arModelUrl: 'https://modelviewer.dev/shared-assets/models/Astronaut.glb',
      rating: 4.6,
      reviewCount: 163,
      colors: ['Natural', 'Black'],
      dimensions: '72 × 68 × 78 cm',
      material: 'Rattan, Linen',
      isNew: true,
    ),
    Product(
      id: 'chair-3',
      name: 'Artisan Dining Chair',
      description:
          'Our Artisan Dining Chair pairs sculptural beauty with practical comfort. The curved backrest is carved from a single piece of ash wood, making each piece unique. Ergonomically designed for long dinners and conversations. Available in sets of 2 or 4, it complements both rustic farmhouse and modern dining tables.',
      price: 49999,
      category: 'Chairs',
      imageUrls: _chairImages,
      rating: 4.5,
      reviewCount: 95,
      colors: ['Ash', 'Dark Oak'],
      dimensions: '48 × 55 × 85 cm',
      material: 'Solid Ash Wood',
    ),

    // Tables
    Product(
      id: 'table-1',
      name: 'Marble Aria Coffee Table',
      description:
          'The Aria Coffee Table features a stunning Carrara marble top supported by a geometric brushed brass base. A sculptural centerpiece that elevates any living room. Each marble slab is naturally unique with subtle grey veining. The open base design keeps your space feeling airy and spacious, while hidden felt pads protect your floors.',
      price: 154999,
      originalPrice: 189999,
      category: 'Tables',
      imageUrls: _tableImages,
      arModelUrl: 'https://modelviewer.dev/shared-assets/models/Astronaut.glb',
      rating: 4.8,
      reviewCount: 276,
      colors: ['White Marble/Gold', 'Black Marble/Chrome'],
      dimensions: '120 × 60 × 42 cm',
      material: 'Carrara Marble, Brushed Brass',
      isFeatured: true,
    ),
    Product(
      id: 'table-2',
      name: 'Live Edge Dining Table',
      description:
          'Each Live Edge table is one-of-a-kind, preserving the natural contours of the reclaimed walnut slab. Paired with industrial steel legs for a dramatic contrast. Kiln-dried and finished with food-safe natural oils. Seats 6-8 comfortably. A conversation-starting centerpiece for hosted dinners and everyday family meals alike.',
      price: 289999,
      category: 'Tables',
      imageUrls: _tableImages.reversed.toList(),
      rating: 4.9,
      reviewCount: 89,
      colors: ['Natural Walnut'],
      dimensions: '240 × 100 × 76 cm',
      material: 'Reclaimed Walnut, Industrial Steel',
      isNew: true,
    ),

    // Lighting
    Product(
      id: 'lamp-1',
      name: 'Aurora Floor Lamp',
      description:
          'The Aurora casts a warm, diffused glow through its hand-blown glass shade. The slender brass stem adds an Art Deco elegance. Three brightness levels via touch dimmer let you set the perfect mood — from ambient reading light to full room illumination. Compatible with smart home systems for voice control.',
      price: 57999,
      originalPrice: 74999,
      category: 'Lighting',
      imageUrls: _lampImages,
      arModelUrl: 'https://modelviewer.dev/shared-assets/models/Astronaut.glb',
      rating: 4.7,
      reviewCount: 412,
      colors: ['Brass/Amber', 'Black/Smoke'],
      dimensions: '35 × 35 × 165 cm',
      material: 'Hand-Blown Glass, Brass',
      isFeatured: true,
    ),
    Product(
      id: 'lamp-2',
      name: 'Celestial Pendant Light',
      description:
          'A constellation of micro-LEDs suspended within a sculptural mesh sphere. Creates a mesmerizing starry-night effect on surrounding walls when illuminated. Energy-efficient with a lifespan of over 50,000 hours. The adjustable drop cable (60-120 cm) makes it perfect for dining tables, kitchen islands, or bedside installations.',
      price: 37999,
      category: 'Lighting',
      imageUrls: _lampImages.reversed.toList(),
      rating: 4.8,
      reviewCount: 198,
      colors: ['Gold', 'Silver'],
      dimensions: '40 × 40 × 45 cm',
      material: 'Stainless Steel Mesh, LED',
      isNew: true,
    ),

    // Decor
    Product(
      id: 'decor-1',
      name: 'Abstract Terracotta Vase',
      description:
          'Hand-thrown by artisans in Portugal, this abstract vase features organic curves and a matte terracotta finish. Perfect as a standalone sculpture or for dried botanicals like pampas grass and eucalyptus. Each piece bears the subtle fingerprints of its maker, ensuring no two vases are identical. A warm, earthy accent for shelves, mantels, and entryway tables.',
      price: 15999,
      category: 'Decor',
      imageUrls: _decorImages,
      rating: 4.6,
      reviewCount: 156,
      colors: ['Terracotta', 'Sand', 'Charcoal'],
      dimensions: '22 × 22 × 38 cm',
      material: 'Hand-Thrown Terracotta',
    ),
    Product(
      id: 'decor-2',
      name: 'Geometric Mirror Set',
      description:
          'A set of three asymmetric mirrors with brushed gold frames. Arrange them in any configuration to create a stunning gallery wall effect. Each mirror is crafted from distortion-free HD glass for true reflection. Comes with a hanging template for effortless wall mounting. Transforms blank walls into a designer focal point.',
      price: 28999,
      originalPrice: 36999,
      category: 'Decor',
      imageUrls: _decorImages.reversed.toList(),
      arModelUrl: 'https://modelviewer.dev/shared-assets/models/Astronaut.glb',
      rating: 4.7,
      reviewCount: 231,
      colors: ['Gold', 'Rose Gold'],
      dimensions: 'Various (set of 3)',
      material: 'Glass, Brushed Metal',
      isFeatured: true,
    ),

    // Beds
    Product(
      id: 'bed-1',
      name: 'Cumulus Platform Bed',
      description:
          'Float on the Cumulus. This platform bed features an integrated upholstered headboard with ambient LED lighting. The floating base creates an illusion of weightlessness. Built-in USB charging ports on each side. Fits standard king-size mattresses. The slatted base promotes airflow, keeping your mattress fresh and extending its lifespan.',
      price: 239999,
      originalPrice: 289999,
      category: 'Beds',
      imageUrls: _bedImages,
      arModelUrl: 'https://modelviewer.dev/shared-assets/models/Astronaut.glb',
      rating: 4.9,
      reviewCount: 367,
      colors: ['Light Grey', 'Navy', 'Beige'],
      dimensions: '210 × 180 × 110 cm',
      material: 'Engineered Wood, Linen',
      isFeatured: true,
      isNew: true,
    ),
    Product(
      id: 'bed-2',
      name: 'Canopy Dream Bed',
      description:
          'Transform your bedroom into a sanctuary with the Canopy Dream. Slim metal frame supports airy linen drapes for a resort-like atmosphere at home. The canopy drapes are machine-washable and available in seasonal colors. Assembly takes under 30 minutes with the included toolset. A romantic, timeless design loved across generations.',
      price: 274999,
      category: 'Beds',
      imageUrls: _bedImages.reversed.toList(),
      rating: 4.7,
      reviewCount: 142,
      colors: ['Matte Black', 'Champagne Gold'],
      dimensions: '220 × 190 × 220 cm',
      material: 'Powder-Coated Steel, Linen',
    ),
  ];

  static List<Product> get featuredProducts =>
      products.where((p) => p.isFeatured).toList();

  static List<Product> get newArrivals =>
      products.where((p) => p.isNew).toList();

  static List<Product> getByCategory(String category) {
    if (category == 'All') return products;
    return products.where((p) => p.category == category).toList();
  }

  static List<Product> search(String query) {
    final lower = query.toLowerCase();
    return products
        .where((p) =>
            p.name.toLowerCase().contains(lower) ||
            p.description.toLowerCase().contains(lower) ||
            p.category.toLowerCase().contains(lower) ||
            p.material.toLowerCase().contains(lower))
        .toList();
  }
}
