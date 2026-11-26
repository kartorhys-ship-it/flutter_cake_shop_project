import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:latlong2/latlong.dart';
import 'package:url_launcher/url_launcher.dart';

import 'cake_shops.dart';

class CakeShopDetailUI extends StatelessWidget {
  const CakeShopDetailUI({super.key, required this.shop});

  final CakeShop shop;

  Future<void> _openLink(BuildContext context, Uri uri) async {
    final bool opened;
    try {
      opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
    } on Exception {
      if (context.mounted) _showLaunchError(context);
      return;
    }
    if (!opened && context.mounted) _showLaunchError(context);
  }

  void _showLaunchError(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('ไม่สามารถเปิดลิงก์นี้บนอุปกรณ์ได้')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final images = shop.images;
    final location = LatLng(shop.latitude, shop.longitude);
    return Scaffold(
      appBar: AppBar(title: Text(shop.name)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(26, 26, 26, 24),
        children: [
          Center(
            child: _ShopPhoto(path: images[0], label: 'รูปที่ 1'),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Flexible(
                child: _ShopPhoto(path: images[1], label: 'รูปที่ 2'),
              ),
              const SizedBox(width: 16),
              Flexible(
                child: _ShopPhoto(path: images[2], label: 'รูปที่ 3'),
              ),
            ],
          ),
          const SizedBox(height: 18),
          _DetailText(label: 'ชื่อร้าน 🏪', value: shop.name),
          _DetailText(label: 'เวลาเปิดปิด ⏰', value: shop.hours),
          _DetailText(label: 'รายละเอียดร้าน 📝', value: shop.description),
          _DetailText(label: 'ที่ตั้งของร้าน 🚩', value: shop.address),
          Center(
            child: FilledButton.icon(
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFF43A84F),
                foregroundColor: Colors.white,
                visualDensity: VisualDensity.compact,
              ),
              onPressed: () =>
                  _openLink(context, Uri(scheme: 'tel', path: shop.phone)),
              icon: const Icon(Icons.phone, size: 18),
              label: Text(shop.phone),
            ),
          ),
          const SizedBox(height: 4),
          _LinkRow(
            icon: const Icon(
              Icons.language,
              color: Color(0xFFAB7500),
              size: 23,
            ),
            url: shop.website,
            onTap: () => _openLink(context, Uri.parse(shop.website)),
          ),
          _LinkRow(
            icon: const FaIcon(
              FontAwesomeIcons.facebook,
              color: Color(0xFF1877F2),
              size: 23,
            ),
            url: shop.facebook,
            onTap: () => _openLink(context, Uri.parse(shop.facebook)),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 365,
            child: FlutterMap(
              options: MapOptions(
                initialCenter: location,
                initialZoom: 15.5,
                maxZoom: 19,
                interactionOptions: const InteractionOptions(
                  flags:
                      InteractiveFlag.all &
                      ~InteractiveFlag.rotate &
                      ~InteractiveFlag.scrollWheelZoom,
                ),
              ),
              children: [
                TileLayer(
                  urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName: 'com.sau.flutter_cake_shop_project',
                  maxNativeZoom: 19,
                ),
                MarkerLayer(
                  markers: [
                    Marker(
                      point: location,
                      width: 42,
                      height: 42,
                      alignment: Alignment.topCenter,
                      child: Semantics(
                        label: 'ตำแหน่ง ${shop.name}',
                        child: const Icon(
                          Icons.location_on,
                          size: 40,
                          color: Color(0xFFE52D3D),
                        ),
                      ),
                    ),
                  ],
                ),
                SimpleAttributionWidget(
                  source: const Text('OpenStreetMap contributors'),
                  onTap: () => _openLink(
                    context,
                    Uri.https('www.openstreetmap.org', '/copyright'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ShopPhoto extends StatelessWidget {
  const _ShopPhoto({required this.path, required this.label});

  final String path;
  final String label;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Image.asset(
        path,
        width: 118,
        height: 79,
        fit: BoxFit.cover,
        semanticLabel: label,
      ),
    );
  }
}

class _DetailText extends StatelessWidget {
  const _DetailText({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
          Text(value),
        ],
      ),
    );
  }
}

class _LinkRow extends StatelessWidget {
  const _LinkRow({required this.icon, required this.url, required this.onTap});

  final Widget icon;
  final String url;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: icon,
      trailing: const Icon(Icons.link, size: 21),
      title: Text(url, style: const TextStyle(fontSize: 15)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 10),
      minTileHeight: 48,
      onTap: onTap,
    );
  }
}
