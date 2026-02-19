import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../core/theme/app_theme.dart';
import '../../core/data/mock_data.dart';
import '../../core/providers/providers.dart';
import '../../widgets/product_card.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _searchController = TextEditingController();
  final _focusNode = FocusNode();
  final _recentSearches = ['Velvet Sofa', 'Marble Table', 'Floor Lamp'];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _focusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final shop = context.watch<ShopProvider>();
    final results = shop.searchQuery.isNotEmpty
        ? MockData.search(shop.searchQuery)
        : <dynamic>[];

    return Scaffold(
      backgroundColor: AppColors.surface,
      appBar: AppBar(
        titleSpacing: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
          onPressed: () {
            shop.setSearchQuery('');
            Navigator.pop(context);
          },
        ),
        title: Container(
          height: 44,
          decoration: BoxDecoration(
            color: AppColors.surfaceWhite,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: AppColors.divider),
          ),
          child: TextField(
            controller: _searchController,
            focusNode: _focusNode,
            onChanged: shop.setSearchQuery,
            style: GoogleFonts.montserrat(fontSize: 15),
            decoration: InputDecoration(
              hintText: 'Search furniture, decor...',
              hintStyle:
                  GoogleFonts.montserrat(color: AppColors.textLight, fontSize: 14),
              prefixIcon: const Icon(Icons.search_rounded,
                  color: AppColors.textLight, size: 20),
              suffixIcon: _searchController.text.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.close_rounded, size: 18),
                      onPressed: () {
                        _searchController.clear();
                        shop.setSearchQuery('');
                      },
                    )
                  : null,
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(vertical: 12),
            ),
          ),
        ),
        actions: const [SizedBox(width: 14)],
      ),
      body: shop.searchQuery.isEmpty
          ? _buildRecent()
          : results.isEmpty
              ? _buildNoResults()
              : _buildResults(results),
    );
  }

  Widget _buildRecent() {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Recent Searches',
              style: GoogleFonts.montserrat(
                fontWeight: FontWeight.w600,
                color: AppColors.textSecondary,
              )),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: _recentSearches.map((term) {
              return ActionChip(
                label: Text(term),
                labelStyle: GoogleFonts.montserrat(
                  fontSize: 13,
                  color: AppColors.textSecondary,
                ),
                backgroundColor: AppColors.card,
                side: const BorderSide(color: AppColors.divider),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                onPressed: () {
                  _searchController.text = term;
                  context.read<ShopProvider>().setSearchQuery(term);
                },
              );
            }).toList(),
          ),
          const SizedBox(height: 32),
          Text('Popular Categories',
              style: GoogleFonts.montserrat(
                fontWeight: FontWeight.w600,
                color: AppColors.textSecondary,
              )),
          const SizedBox(height: 12),
          ...MockData.categories.skip(1).map((cat) {
            return ListTile(
              leading: Icon(cat.icon, color: AppColors.accent),
              title: Text(cat.name,
                  style: GoogleFonts.montserrat(fontWeight: FontWeight.w500)),
              trailing: const Icon(Icons.chevron_right_rounded,
                  color: AppColors.textLight, size: 20),
              contentPadding: EdgeInsets.zero,
              onTap: () {
                context.read<ShopProvider>().setCategory(cat.name);
                context.read<ShopProvider>().setSearchQuery('');
                Navigator.pop(context);
              },
            );
          }),
        ],
      ),
    );
  }

  Widget _buildNoResults() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.search_off_rounded,
              size: 56, color: AppColors.textLight.withValues(alpha: 0.5)),
          const SizedBox(height: 16),
          Text('No results found',
              style: GoogleFonts.playfairDisplay(
                fontSize: 20,
                fontWeight: FontWeight.w600,
              )),
          const SizedBox(height: 4),
          Text('Try a different search term',
              style: GoogleFonts.montserrat(
                color: AppColors.textSecondary,
                fontSize: 14,
              )),
        ],
      ),
    );
  }

  Widget _buildResults(List results) {
    return GridView.builder(
      padding: const EdgeInsets.all(20),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 0.62,
      ),
      itemCount: results.length,
      itemBuilder: (_, i) => ProductCard(product: results[i]),
    );
  }
}
