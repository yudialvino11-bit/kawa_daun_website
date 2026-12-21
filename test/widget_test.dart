import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kawa_daun_website/main.dart';

void main() {
  Future<void> expectProductGrid(
    WidgetTester tester,
    Size size,
    int columns,
  ) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const KawaDaunApp());
    await tester.pumpAndSettle();

    final grid = tester.widget<GridView>(find.byType(GridView));
    final delegate =
        grid.gridDelegate as SliverGridDelegateWithFixedCrossAxisCount;
    expect(delegate.crossAxisCount, columns);

    final images = tester.widgetList<Image>(find.byType(Image)).toList();
    expect(images, hasLength(4));
    expect(find.text('Foto produk 1080 × 1080 px'), findsNothing);
    for (final image in images) {
      final imageSize = tester.getSize(find.byWidget(image));
      expect(imageSize.width, closeTo(imageSize.height, 0.1));
    }
  }

  testWidgets('shows four square product images in four desktop columns', (
    tester,
  ) async {
    await expectProductGrid(tester, const Size(1440, 1000), 4);
  });

  testWidgets('shows products in two tablet columns', (tester) async {
    await expectProductGrid(tester, const Size(800, 1000), 2);
  });

  testWidgets('shows products in one mobile column', (tester) async {
    await expectProductGrid(tester, const Size(390, 844), 1);
  });
}
