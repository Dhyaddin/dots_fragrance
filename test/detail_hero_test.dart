import 'package:dots_fragrance/data/fragrance_data.dart';
import 'package:dots_fragrance/widgets/detail_hero.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('selected fragrance header stays visible and can go back', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () => Navigator.of(context).push<void>(
                MaterialPageRoute<void>(
                  builder: (_) => Scaffold(
                    body: CustomScrollView(
                      slivers: [
                        DetailHero(
                          title: amberNight.name,
                          image: amberNight.image,
                        ),
                        const SliverToBoxAdapter(child: SizedBox(height: 1200)),
                      ],
                    ),
                  ),
                ),
              ),
              child: const Text('Open fragrance'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Open fragrance'));
    await tester.pumpAndSettle();
    expect(find.text(amberNight.name), findsOneWidget);
    final image = tester.widget<Image>(find.byType(Image));
    expect((image.image as AssetImage).assetName, amberNight.image);

    await tester.drag(find.byType(CustomScrollView), const Offset(0, -350));
    await tester.pumpAndSettle();
    expect(
      tester.state<ScrollableState>(find.byType(Scrollable)).position.pixels,
      greaterThan(300),
    );
    expect(find.text(amberNight.name), findsOneWidget);
    expect(find.byType(BackButton).hitTestable(), findsOneWidget);

    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(find.text('Open fragrance'), findsOneWidget);
  });
}
