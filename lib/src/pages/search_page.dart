import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/src/model/data.dart';
import 'package:flutter_ecommerce_app/src/model/product.dart';
import 'package:flutter_ecommerce_app/src/themes/light_color.dart';
import 'package:flutter_ecommerce_app/src/themes/theme.dart';
import 'package:flutter_ecommerce_app/src/widgets/product_card.dart';
import 'package:flutter_ecommerce_app/src/widgets/title_text.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({Key? key}) : super(key: key);

  @override
  _SearchPageState createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _searchController = TextEditingController();
  List<Product> _filteredProducts = AppData.productList;

  void _filterProducts(String query) {
    setState(() {
      _filteredProducts = AppData.productList.where((product) {
        return product.name!.toLowerCase().contains(query.toLowerCase()) ||
            product.category!.toLowerCase().contains(query.toLowerCase());
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width > 600;

    return Container(
      padding: AppTheme.padding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const TitleText(text: "Explore", fontSize: 27, fontWeight: FontWeight.w700),
          const SizedBox(height: 20),
          Container(
            height: 50,
            alignment: Alignment.center,
            decoration: BoxDecoration(
                color: LightColor.lightGrey.withAlpha(100),
                borderRadius: const BorderRadius.all(Radius.circular(15))),
            child: TextField(
              controller: _searchController,
              onChanged: _filterProducts,
              autofocus: true,
              decoration: InputDecoration(
                  border: InputBorder.none,
                  hintText: "Search for shoes, jackets, watches...",
                  hintStyle: const TextStyle(fontSize: 14),
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                  prefixIcon: const Icon(Icons.search, color: Colors.black54),
                  suffixIcon: _searchController.text.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: () {
                            _searchController.clear();
                            _filterProducts("");
                          },
                        )
                      : null),
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: _filteredProducts.isEmpty
                ? const Center(child: Text("No products match your search"))
                : GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: isDesktop ? 4 : 2,
                      childAspectRatio: 0.75,
                      mainAxisSpacing: 20,
                      crossAxisSpacing: 20,
                    ),
                    itemCount: _filteredProducts.length,
                    itemBuilder: (context, index) {
                      return ProductCard(
                        product: _filteredProducts[index],
                        onSelected: (model) {
                          // Already handles navigation in ProductCard
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
