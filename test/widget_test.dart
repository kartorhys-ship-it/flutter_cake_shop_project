import 'package:flutter/material.dart';
import 'package:flutter_cake_shop_project/cake_shop_detail_ui.dart';
import 'package:flutter_cake_shop_project/cake_shop_list_ui.dart';
import 'package:flutter_cake_shop_project/cake_shops.dart';
import 'package:flutter_cake_shop_project/main.dart';
import 'package:flutter_cake_shop_project/splash_screen_ui.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('launches and opens the correct shop at 440 × 956', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(440, 956);
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const CakeShopApp());
    expect(find.byType(SplashScreenUI), findsOneWidget);
    expect(find.text('CAKE CALL FAST'), findsOneWidget);
    final credit = find.text(
      'Created by Chadil Bumrungpong\nStudent ID: 6819110013',
    );
    expect(credit, findsOneWidget);

    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    expect(find.byType(SplashScreenUI), findsNothing);
    expect(find.byType(CakeShopListUI), findsOneWidget);
    expect(credit, findsNothing);
    expect(
      find.image(const AssetImage('assets/images/ck06.png')),
      findsWidgets,
    );

    await tester.tap(find.text('Larna House'));
    await tester.pumpAndSettle();
    expect(find.byType(CakeShopDetailUI), findsOneWidget);
    expect(find.text('พัฒนาการ 61'), findsOneWidget);
    expect(find.text('023215995'), findsOneWidget);
    expect(find.text('https://larnahouse.com/'), findsOneWidget);
    expect(find.text('https://www.facebook.com/%20larnahouse'), findsOneWidget);
    final map = tester.widget<FlutterMap>(find.byType(FlutterMap));
    expect(map.options.initialCenter.latitude, cakeShops[3].latitude);
    expect(map.options.initialCenter.longitude, cakeShops[3].longitude);

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.byType(CakeShopListUI), findsOneWidget);
  });

  testWidgets('the final shop is reachable on a compact viewport', (
    tester,
  ) async {
    tester.view.devicePixelRatio = 1;
    tester.view.physicalSize = const Size(320, 600);
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const CakeShopApp());
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('Bake Ministry'),
      230,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(find.text('Bake Ministry'));
    await tester.pumpAndSettle();
    expect(find.text('สุขุมวิท 26'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
