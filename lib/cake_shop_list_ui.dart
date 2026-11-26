import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

import 'app_theme.dart';
import 'cake_shop_detail_ui.dart';
import 'cake_shops.dart';

class CakeShopListUI extends StatelessWidget {
  const CakeShopListUI({super.key});

  @override
  Widget build(BuildContext context) {
    final bannerHeight = (MediaQuery.sizeOf(context).width * .5)
        .clamp(150.0, 280.0)
        .toDouble();
    return Scaffold(
      appBar: AppBar(title: const Text(appName)),
      body: ListView.separated(
        itemCount: cakeShops.length + 1,
        separatorBuilder: (context, index) =>
            const Divider(height: 1, color: Color(0xFFEADFEA)),
        itemBuilder: (context, index) {
          if (index == 0) {
            return CarouselSlider.builder(
              itemCount: 7,
              options: CarouselOptions(
                height: bannerHeight,
                initialPage: 5,
                viewportFraction: .82,
                enlargeCenterPage: true,
                enlargeFactor: .08,
                autoPlay: true,
                autoPlayInterval: const Duration(seconds: 4),
              ),
              itemBuilder: (context, banner, realIndex) => Image.asset(
                'assets/images/ck0${banner + 1}.png',
                width: double.infinity,
                height: double.infinity,
                fit: BoxFit.cover,
              ),
            );
          }

          final shop = cakeShops[index - 1];
          return ListTile(
            minTileHeight: 90,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16),
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(7),
              child: Image.asset(
                shop.images.first,
                width: 84,
                height: 57,
                fit: BoxFit.cover,
              ),
            ),
            title: Text(shop.name, style: const TextStyle(fontSize: 17)),
            subtitle: Text(shop.phone),
            trailing: const Icon(Icons.info, color: Color(0xFFC81427)),
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => CakeShopDetailUI(shop: shop),
              ),
            ),
          );
        },
      ),
    );
  }
}
