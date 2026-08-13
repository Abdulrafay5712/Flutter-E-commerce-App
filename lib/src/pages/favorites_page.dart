import 'package:flutter/material.dart';
import 'package:flutter_ecommerce_app/src/model/data.dart';
import 'package:flutter_ecommerce_app/src/themes/light_color.dart';
import 'package:flutter_ecommerce_app/src/themes/theme.dart';
import 'package:flutter_ecommerce_app/src/widgets/title_text.dart';
import 'package:flutter_ecommerce_app/src/widgets/product_card.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final favorites = AppData.productList.where((p) => p.isliked).toList();

    return Container(
      padding: AppTheme.padding,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const TitleText(text: "Favorites", fontSize: 27, fontWeight: FontWeight.w700),
          const SizedBox(height: 20),
          Expanded(
            child: favorites.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.favorite_border, size: 100, color: LightColor.grey.withAlpha(100)),
                        const SizedBox(height: 20),
                        const TitleText(text: "No favorites yet", fontSize: 18, color: LightColor.grey),
                      ],
                    ),
                  )
                : GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: MediaQuery.of(context).size.width > 600 ? 3 : 2,
                      childAspectRatio: 0.7,
                      mainAxisSpacing: 20,
                      crossAxisSpacing: 20,
                    ),
                    itemCount: favorites.length,
                    itemBuilder: (context, index) {
                      return ProductCard(
                        product: favorites[index],
                        onSelected: (model) {
                          // Handle selection if needed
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
