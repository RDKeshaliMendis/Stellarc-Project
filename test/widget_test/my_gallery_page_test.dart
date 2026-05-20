import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:stellarc/views/my_gallery_page.dart';


class FakeFavouriteService {
  List<Map<String, dynamic>> data = [
    {
      "url": "https://test.com/image.jpg",
      "title": "Test Image",
      "description": "desc",
      "date": "2024"
    }
  ];

  Future<List<Map<String, dynamic>>> getFavourites() async {
    return data;
  }

  Future<void> removeFavourite(String url) async {
    data.removeWhere((e) => e["url"] == url);
  }

  Future<void> addFavourite(Map<String, dynamic> item) async {
    data.add(item);
  }
}

void main() {
  //prevents image/network crashes in flutter tests
  setUpAll(() {
    TestWidgetsFlutterBinding.ensureInitialized();

    // stop image cache issues
    PaintingBinding.instance.imageCache.clear();
    PaintingBinding.instance.imageCache.clearLiveImages();
  });

  Widget createWidget(FakeFavouriteService service) {
    return MaterialApp(
      home: MyGalleryScreen(favService: service),
    );
  }

  testWidgets('Gallery screen loads correctly', (tester) async {
    await tester.pumpWidget(createWidget(FakeFavouriteService()));
    await tester.pumpAndSettle();

    expect(find.text('My Gallery'), findsOneWidget);
  });

  testWidgets('shows favourite image title', (tester) async {
    await tester.pumpWidget(createWidget(FakeFavouriteService()));
    await tester.pumpAndSettle();

    expect(find.text('Test Image'), findsOneWidget);
  });

  testWidgets('shows empty state when no favourites', (tester) async {
    final fake = FakeFavouriteService();
    fake.data = [];

    await tester.pumpWidget(createWidget(fake));
    await tester.pumpAndSettle();

    expect(find.text('No favourite images yet'), findsOneWidget);
  });

  testWidgets('UI buttons exist', (tester) async {
    await tester.pumpWidget(createWidget(FakeFavouriteService()));
    await tester.pumpAndSettle();

    expect(find.byIcon(Icons.favorite), findsWidgets);
    expect(find.text('Set as Wallpaper'), findsOneWidget);
  });
}