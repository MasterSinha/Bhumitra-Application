import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';

class FarmerMarketView extends StatefulWidget {
  const FarmerMarketView({super.key});

  @override
  State<FarmerMarketView> createState() => _FarmerMarketViewState();
}

class _FarmerMarketViewState extends State<FarmerMarketView> {
  String? _selectedCategory;
  String _selectedSubFilter = 'All';

  final List<Map<String, dynamic>> _categories = const [
    {
      'title': 'Fertilizers',
      'desc': 'High-yield nutrients & soil amendments',
      'type': 'fertilizer',
      'count': '5 Products',
      'gradient': [Color(0xFF15803D), Color(0xFF16A34A)],
      'icon': LucideIcons.flaskConical,
    },
    {
      'title': 'Pesticides',
      'desc': 'Insecticides, fungicides & weed control',
      'type': 'pesticide',
      'count': '4 Products',
      'gradient': [Color(0xFF1D4ED8), Color(0xFF2563EB)],
      'icon': LucideIcons.bug,
    },
    {
      'title': 'Seeds',
      'desc': 'Certified high-germination seeds',
      'type': 'seeds',
      'count': '3 Varieties',
      'gradient': [Color(0xFFB45309), Color(0xFFD97706)],
      'icon': LucideIcons.sprout,
    },
    {
      'title': 'Farm Tools',
      'desc': 'Spray pumps & drip irrigation rolls',
      'type': 'tools',
      'count': '2 Implements',
      'gradient': [Color(0xFF6B21A8), Color(0xFF7C3AED)],
      'icon': LucideIcons.wrench,
    },
    {
      'title': 'Organic & Compost',
      'desc': 'Vermicompost & bio-fertilizer cultures',
      'type': 'organic',
      'count': '2 Bio-Inputs',
      'gradient': [Color(0xFF0F766E), Color(0xFF0D9488)],
      'icon': LucideIcons.leaf,
    },
    {
      'title': 'PGR (Growth Regulators)',
      'desc': 'Plant growth tonics & root boosters',
      'type': 'pGR',
      'count': '2 Tonics',
      'gradient': [Color(0xFFBE185D), Color(0xFFDB2777)],
      'icon': LucideIcons.flower2,
    },
  ];

  @override
  Widget build(BuildContext context) {
    if (_selectedCategory != null) {
      return _buildCategoryDetailMarketplace();
    }
    return _buildCategoriesOverview();
  }

  // --- 1. MODERN CATEGORIES OVERVIEW VIEW ---
  Widget _buildCategoriesOverview() {
    return Column(
      children: [
        _buildSearchHeader(title: 'Agri Marketplace', hint: 'Search fertilizers, seeds, pesticides...'),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 1. Promotional Subsidized Banner Card
                _buildPromoBannerCard(),
                const SizedBox(height: 24),

                // 2. Featured Best-Sellers Carousel
                const Text(
                  'FEATURED BEST-SELLERS',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: Colors.grey,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 12),
                _buildBestSellersCarousel(),
                const SizedBox(height: 28),

                // 3. Category Grid Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'Marketplace Categories',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF001F3F),
                      ),
                    ),
                    Text(
                      '6 Categories',
                      style: TextStyle(fontSize: 12, color: Colors.grey[600], fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
                const SizedBox(height: 14),

                // 4. Modern 2-Column Grid for Categories
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 14,
                    mainAxisSpacing: 14,
                    childAspectRatio: 0.95,
                  ),
                  itemCount: _categories.length,
                  itemBuilder: (context, index) {
                    final cat = _categories[index];
                    return _buildModernCategoryGridCard(cat);
                  },
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPromoBannerCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF001F3F), Color(0xFF0A3663)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1A001F3F),
            blurRadius: 15,
            offset: Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: Colors.greenAccent,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: const Text(
                    'GOVT SUBSIDIZED',
                    style: TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: Color(0xFF001F3F)),
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Up to 35% Off on Certified Seeds & Fertilisers',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white, height: 1.3),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Direct farmgate delivery in < 2 hours via APMC hubs.',
                  style: TextStyle(fontSize: 11, color: Colors.white70),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white.withAlpha(25),
              shape: BoxShape.circle,
            ),
            child: const Icon(LucideIcons.percent, color: Colors.greenAccent, size: 28),
          ),
        ],
      ),
    );
  }

  Widget _buildBestSellersCarousel() {
    final bestSellers = [
      {'title': 'Urea (46% N)', 'price': '₹266', 'brand': 'IFFCO 50kg', 'icon': LucideIcons.flaskConical, 'color': const Color(0xFF15803D)},
      {'title': 'DAP 18:46:0', 'price': '₹1,350', 'brand': 'KRIBHCO 50kg', 'icon': LucideIcons.box, 'color': const Color(0xFFB45309)},
      {'title': 'Chlorpyrifos EC', 'price': '₹450', 'brand': 'CropShield 1L', 'icon': LucideIcons.bug, 'color': const Color(0xFF1D4ED8)},
      {'title': 'HD-2967 Seeds', 'price': '₹1,250', 'brand': 'Mahyco 40kg', 'icon': LucideIcons.sprout, 'color': const Color(0xFF0F766E)},
    ];

    return SizedBox(
      height: 110,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: bestSellers.length,
        itemBuilder: (context, index) {
          final item = bestSellers[index];
          final color = item['color'] as Color;
          return Container(
            width: 170,
            margin: const EdgeInsets.only(right: 12),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFFE2E8F0)),
              boxShadow: const [
                BoxShadow(color: Color(0x06000000), blurRadius: 8, offset: Offset(0, 3)),
              ],
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: color.withAlpha(20),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(item['icon'] as IconData, color: color, size: 22),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(item['title'] as String, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Color(0xFF001F3F)), maxLines: 1, overflow: TextOverflow.ellipsis),
                      Text(item['brand'] as String, style: const TextStyle(fontSize: 10, color: Colors.grey)),
                      const SizedBox(height: 4),
                      Text(item['price'] as String, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, color: Color(0xFF15803D))),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildModernCategoryGridCard(Map<String, dynamic> cat) {
    final List<Color> gradients = cat['gradient'] as List<Color>;
    final IconData icon = cat['icon'] as IconData;

    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedCategory = cat['title'] as String;
          _selectedSubFilter = 'All';
        });
      },
      behavior: HitTestBehavior.opaque,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0xFFE2E8F0)),
          boxShadow: const [
            BoxShadow(
              color: Color(0x08000000),
              blurRadius: 10,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Gradient Header with Glassmorphism Icon
            Container(
              height: 80,
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: gradients,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: const BorderRadius.vertical(top: Radius.circular(18)),
              ),
              child: Stack(
                children: [
                  Positioned(
                    top: 10,
                    right: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: Colors.black.withAlpha(50),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        cat['count'] as String,
                        style: const TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: Colors.white),
                      ),
                    ),
                  ),
                  Center(
                    child: Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white.withAlpha(40),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(icon, size: 28, color: Colors.white),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Text(
                          cat['title'] as String,
                          style: const TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF001F3F),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const Icon(LucideIcons.arrowRight, size: 14, color: Color(0xFF001F3F)),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    cat['desc'] as String,
                    style: TextStyle(
                      fontSize: 10.5,
                      color: Colors.grey[600],
                      height: 1.3,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- 2. CATEGORY DETAIL MARKETPLACE VIEW ---
  Widget _buildCategoryDetailMarketplace() {
    final List<String> subFilters = _getSubFiltersForCategory(_selectedCategory!);
    final List<Map<String, String>> filteredProducts = _getFilteredProducts(_selectedCategory!, _selectedSubFilter);

    return Column(
      children: [
        // Sub-Header with Back Button
        Container(
          color: Colors.white,
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          child: Row(
            children: [
              IconButton(
                icon: const Icon(LucideIcons.arrowLeft, color: Color(0xFF001F3F)),
                onPressed: () {
                  setState(() {
                    _selectedCategory = null;
                  });
                },
              ),
              Expanded(
                child: Text(
                  '${_selectedCategory!} Marketplace',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF001F3F),
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              IconButton(
                icon: const Icon(LucideIcons.shoppingCart, color: Color(0xFF001F3F)),
                onPressed: () {},
              ),
            ],
          ),
        ),

        // Filter Pills Row
        Container(
          color: Colors.white,
          height: 50,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: subFilters.length,
            itemBuilder: (context, index) {
              final filter = subFilters[index];
              final isSelected = _selectedSubFilter == filter;
              return GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedSubFilter = filter;
                  });
                },
                behavior: HitTestBehavior.opaque,
                child: Container(
                  margin: const EdgeInsets.only(right: 8, bottom: 10),
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: isSelected ? const Color(0xFF001F3F) : const Color(0xFFF8F9FA),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: isSelected ? const Color(0xFF001F3F) : const Color(0xFFEEEEEE),
                    ),
                  ),
                  child: Text(
                    filter,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: isSelected ? Colors.white : Colors.grey[700],
                    ),
                  ),
                ),
              );
            },
          ),
        ),

        // Product Listings
        Expanded(
          child: filteredProducts.isEmpty
              ? _buildEmptyFilterState()
              : ListView.builder(
                  padding: const EdgeInsets.all(20),
                  itemCount: filteredProducts.length,
                  itemBuilder: (context, index) {
                    final product = filteredProducts[index];
                    return _buildProductDetailCard(product);
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildEmptyFilterState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(LucideIcons.filterX, size: 48, color: Colors.grey[400]),
          const SizedBox(height: 12),
          Text(
            'No items match "$_selectedSubFilter"',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF001F3F)),
          ),
          const SizedBox(height: 4),
          Text('Try selecting "All" to view all available products.', style: TextStyle(fontSize: 12, color: Colors.grey[600])),
        ],
      ),
    );
  }

  Widget _buildProductDetailCard(Map<String, String> product) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x05000000),
            blurRadius: 6,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTailoredProductVisual(product),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      product['brand'] ?? 'Bhumitra Certified',
                      style: const TextStyle(fontSize: 10, color: Color(0xFF15803D), fontWeight: FontWeight.bold),
                    ),
                    if (product['subFilter'] != null)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF1F5F9),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          product['subFilter']!,
                          style: const TextStyle(fontSize: 9, color: Color(0xFF001F3F), fontWeight: FontWeight.w600),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  product['title']!,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF001F3F),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  product['sub']!,
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      product['price']!,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    OutlinedButton(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('${product['title']} added to cart / recommended!'),
                            duration: const Duration(seconds: 2),
                          ),
                        );
                      },
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Color(0xFF001F3F)),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                      ),
                      child: const Text(
                        'ADD TO CART',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF001F3F),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTailoredProductVisual(Map<String, String> product) {
    final title = product['title'] ?? '';
    final packTag = product['packTag'] ?? 'ITEM';
    final bgColor = Color(int.parse(product['color'] ?? '0xFFF0F4F8'));
    final iconData = _getProductIconData(title);

    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Container(
        width: 90,
        height: 90,
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: const Color(0xFFE2E8F0)),
        ),
        child: Stack(
          children: [
            if (product['imageUrl'] != null)
              Image.network(
                product['imageUrl']!,
                width: 90,
                height: 90,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => _buildProductBadgeFallback(title, packTag, iconData),
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return _buildProductBadgeFallback(title, packTag, iconData);
                },
              )
            else
              _buildProductBadgeFallback(title, packTag, iconData),

            Positioned(
              bottom: 4,
              left: 4,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
                decoration: BoxDecoration(
                  color: const Color(0xFF001F3F).withAlpha(210),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  packTag,
                  style: const TextStyle(fontSize: 8, fontWeight: FontWeight.bold, color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductBadgeFallback(String title, String packTag, IconData iconData) {
    return Container(
      width: 90,
      height: 90,
      padding: const EdgeInsets.all(8),
      color: const Color(0xFFF0F4F8),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(iconData, size: 32, color: const Color(0xFF001F3F)),
          const SizedBox(height: 4),
          Text(
            title.split(' ').first,
            style: const TextStyle(fontSize: 9, fontWeight: FontWeight.bold, color: Color(0xFF001F3F)),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  IconData _getProductIconData(String title) {
    final lower = title.toLowerCase();
    if (lower.contains('urea') || lower.contains('nitrogen')) {
      return LucideIcons.flaskConical;
    } else if (lower.contains('dap') || lower.contains('phosphate')) {
      return LucideIcons.box;
    } else if (lower.contains('potash') || lower.contains('mop')) {
      return LucideIcons.package;
    } else if (lower.contains('pesticide') || lower.contains('chlorpyrifos') || lower.contains('insecticide')) {
      return LucideIcons.bug;
    } else if (lower.contains('fungicide') || lower.contains('mancozeb') || lower.contains('copper')) {
      return LucideIcons.shieldAlert;
    } else if (lower.contains('herbicide') || lower.contains('glyphosate')) {
      return LucideIcons.scissors;
    } else if (lower.contains('seed') || lower.contains('wheat') || lower.contains('soybean')) {
      return LucideIcons.sprout;
    } else if (lower.contains('pump') || lower.contains('tool') || lower.contains('drip')) {
      return LucideIcons.wrench;
    } else if (lower.contains('vermicompost') || lower.contains('organic')) {
      return LucideIcons.leaf;
    } else {
      return LucideIcons.flower2;
    }
  }

  // --- HELPERS & DATA ---
  Widget _buildSearchHeader({required String title, required String hint}) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF001F3F),
                ),
              ),
              IconButton(
                icon: const Icon(LucideIcons.shoppingCart, color: Color(0xFF001F3F)),
                onPressed: () {},
              ),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            decoration: BoxDecoration(
              color: const Color(0xFFF8F9FA),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: const Color(0xFFEEEEEE)),
            ),
            child: TextField(
              decoration: InputDecoration(
                hintText: hint,
                hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
                prefixIcon: const Icon(LucideIcons.search, color: Colors.grey),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<String> _getSubFiltersForCategory(String category) {
    if (category.contains('Fertilizers')) {
      return ['All', 'Nitrogen', 'Phosphate', 'Potash', 'Micronutrients'];
    } else if (category.contains('Pesticides')) {
      return ['All', 'Insecticides', 'Fungicides', 'Herbicides'];
    } else if (category.contains('Seeds')) {
      return ['All', 'Cereals', 'Pulses', 'Oilseeds', 'Vegetables'];
    } else if (category.contains('Tools')) {
      return ['All', 'Spray Pumps', 'Irrigation', 'Implements'];
    } else if (category.contains('Organic')) {
      return ['All', 'Organic Compost', 'Bio-Nutrients'];
    } else {
      return ['All', 'Growth Tonics', 'Yield Boosters', 'Soil Health'];
    }
  }

  List<Map<String, String>> _getFilteredProducts(String category, String subFilter) {
    final allProducts = _getAllProductsForCategory(category);
    if (subFilter == 'All') {
      return allProducts;
    }
    return allProducts.where((p) => p['subFilter'] == subFilter).toList();
  }

  List<Map<String, String>> _getAllProductsForCategory(String category) {
    if (category.contains('Fertilizers')) {
      return [
        {
          'title': 'Urea (46% Nitrogen)',
          'sub': 'Subsidized • 50kg Bag',
          'price': '₹266',
          'brand': 'IFFCO Premium',
          'subFilter': 'Nitrogen',
          'packTag': '50kg BAG',
          'color': '0xFFF0FDF4',
          'imageUrl': 'https://images.unsplash.com/photo-1595974482597-4b8da8879bc5?w=300',
        },
        {
          'title': 'DAP (Di-Ammonium Phosphate 18:46:0)',
          'sub': 'Subsidized • 50kg Bag',
          'price': '₹1,350',
          'brand': 'KRIBHCO Quality',
          'subFilter': 'Phosphate',
          'packTag': '50kg BAG',
          'color': '0xFFFFFBEB',
          'imageUrl': 'https://images.unsplash.com/photo-1585314062340-f1a5a7c9328d?w=300',
        },
        {
          'title': 'MOP (Muriate of Potash 60%)',
          'sub': 'Subsidized • 50kg Bag',
          'price': '₹1,700',
          'brand': 'IPL Potash',
          'subFilter': 'Potash',
          'packTag': '50kg BAG',
          'color': '0xFFEFF6FF',
          'imageUrl': 'https://images.unsplash.com/photo-1628352081506-83c43123ed6d?w=300',
        },
        {
          'title': 'NPK 19:19:19 Water Soluble',
          'sub': 'Water Soluble • 1kg Pack',
          'price': '₹180',
          'brand': 'Bhumitra Pure',
          'subFilter': 'Nitrogen',
          'packTag': '1kg PACK',
          'color': '0xFFF3E8FF',
          'imageUrl': 'https://images.unsplash.com/photo-1605000797499-95a51c5269ae?w=300',
        },
        {
          'title': 'Zinc Sulphate (21% Agriculture Grade)',
          'sub': 'Micronutrient • 5kg Bag',
          'price': '₹320',
          'brand': 'SoilCare Regular',
          'subFilter': 'Micronutrients',
          'packTag': '5kg BAG',
          'color': '0xFFF0F4F8',
          'imageUrl': 'https://images.unsplash.com/photo-1530507629858-e4977d30e9e0?w=300',
        },
      ];
    } else if (category.contains('Pesticides')) {
      return [
        {
          'title': 'Chlorpyrifos 20% EC',
          'sub': 'Broad Spectrum Insecticide • 1 Litre Bottle',
          'price': '₹450',
          'brand': 'CropShield Tech',
          'subFilter': 'Insecticides',
          'packTag': '1L BOTTLE',
          'color': '0xFFEFF6FF',
          'imageUrl': 'https://images.unsplash.com/photo-1584308666744-24d5c474f2ae?w=300',
        },
        {
          'title': 'Mancozeb 75% WP',
          'sub': 'Contact Fungicide • 500g Pack',
          'price': '₹280',
          'brand': 'SafeCrop Labs',
          'subFilter': 'Fungicides',
          'packTag': '500g PACK',
          'color': '0xFFF0FDF4',
          'imageUrl': 'https://images.unsplash.com/photo-1615485290382-441e4d049cb5?w=300',
        },
        {
          'title': 'Glyphosate 41% SL',
          'sub': 'Systemic Herbicide • 1 Litre Bottle',
          'price': '₹550',
          'brand': 'WeedClear Pro',
          'subFilter': 'Herbicides',
          'packTag': '1L BOTTLE',
          'color': '0xFFFFFBEB',
          'imageUrl': 'https://images.unsplash.com/photo-1587854692152-cbe660dbde88?w=300',
        },
        {
          'title': 'Copper Oxychloride 50% WP',
          'sub': 'Fungicide • 500g Pack',
          'price': '₹340',
          'brand': 'Bhumitra Shield',
          'subFilter': 'Fungicides',
          'packTag': '500g PACK',
          'color': '0xFFF0FDF4',
          'imageUrl': 'https://images.unsplash.com/photo-1584308666744-24d5c474f2ae?w=300',
        },
      ];
    } else if (category.contains('Seeds')) {
      return [
        {
          'title': 'HD-2967 High Yield Wheat Seeds',
          'sub': 'Certified Cereal Seeds • 40kg Bag',
          'price': '₹1,250',
          'brand': 'Mahyco Gold',
          'subFilter': 'Cereals',
          'packTag': '40kg BAG',
          'color': '0xFFFFFBEB',
          'imageUrl': 'https://images.unsplash.com/photo-1574323347407-f5e1ad6d020b?w=300',
        },
        {
          'title': 'JS-335 Certified Soybean Seeds',
          'sub': 'High Germination Oilseed • 30kg Bag',
          'price': '₹2,400',
          'brand': 'MahaSeed Apex',
          'subFilter': 'Oilseeds',
          'packTag': '30kg BAG',
          'color': '0xFFF0FDF4',
          'imageUrl': 'https://images.unsplash.com/photo-1509316975850-ff9c5deb0cd9?w=300',
        },
        {
          'title': 'BDN-711 Pigeon Pea (Tur) Seeds',
          'sub': 'Wilt Resistant Pulses • 10kg Bag',
          'price': '₹1,100',
          'brand': 'Ankur Seeds',
          'subFilter': 'Pulses',
          'packTag': '10kg BAG',
          'color': '0xFFEFF6FF',
          'imageUrl': 'https://images.unsplash.com/photo-1515543237350-b3eea1ec8082?w=300',
        },
      ];
    } else if (category.contains('Tools')) {
      return [
        {
          'title': 'Battery Operated Spray Pump 16L',
          'sub': 'Heavy Duty Motor • Dual Nozzle',
          'price': '₹2,200',
          'brand': 'ToolMaster Tech',
          'subFilter': 'Spray Pumps',
          'packTag': '16L UNIT',
          'color': '0xFFF0F4F8',
          'imageUrl': 'https://images.unsplash.com/photo-1589939705384-5185137a7f0f?w=300',
        },
        {
          'title': 'Drip Irrigation Inline Pipe 16mm',
          'sub': '200 Metre Roll • 40cm Spacing',
          'price': '₹1,850',
          'brand': 'Jain Drip Pure',
          'subFilter': 'Irrigation',
          'packTag': '200m ROLL',
          'color': '0xFFEFF6FF',
          'imageUrl': 'https://images.unsplash.com/photo-1563514227147-6d2ff665a6a0?w=300',
        },
      ];
    } else if (category.contains('Organic')) {
      return [
        {
          'title': 'Organic Vermicompost Soil Enrichment',
          'sub': 'Earthworm Enriched • 50kg Bag',
          'price': '₹350',
          'brand': 'BioEarth Organics',
          'subFilter': 'Organic Compost',
          'packTag': '50kg BAG',
          'color': '0xFFF0FDF4',
          'imageUrl': 'https://images.unsplash.com/photo-1585314062340-f1a5a7c9328d?w=300',
        },
        {
          'title': 'Azotobacter Bio-Fertilizer Culture',
          'sub': 'Nitrogen Fixing Bio-Culture • 1 Litre',
          'price': '₹220',
          'brand': 'BioNutrient Pure',
          'subFilter': 'Bio-Nutrients',
          'packTag': '1L BOTTLE',
          'color': '0xFFF3E8FF',
          'imageUrl': 'https://images.unsplash.com/photo-1530507629858-e4977d30e9e0?w=300',
        },
      ];
    } else {
      return [
        {
          'title': 'Gibberellic Acid 0.001% L (Growth Tonic)',
          'sub': 'Plant Growth Promoter • 1 Litre Bottle',
          'price': '₹420',
          'brand': 'GrowthMax Apex',
          'subFilter': 'Growth Tonics',
          'packTag': '1L BOTTLE',
          'color': '0xFFF0FDF4',
          'imageUrl': 'https://images.unsplash.com/photo-1605000797499-95a51c5269ae?w=300',
        },
        {
          'title': 'Seaweed Extract Granules (Root Booster)',
          'sub': 'Bio-Nutrient Stimulant • 10kg Bag',
          'price': '₹780',
          'brand': 'OceanAgri Bio',
          'subFilter': 'Yield Boosters',
          'packTag': '10kg BAG',
          'color': '0xFFFFFBEB',
          'imageUrl': 'https://images.unsplash.com/photo-1592417817098-8f3d6eb1626d?w=300',
        },
      ];
    }
  }
}
