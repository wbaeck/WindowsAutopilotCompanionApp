import 'dart:io';
import 'dart:math';

import 'package:image/image.dart' as img;

bool inside(double x, double y, List<Point<double>> polygon) {
  var result = false;
  for (int i = 0, j = polygon.length - 1; i < polygon.length; j = i++) {
    final a = polygon[i];
    final b = polygon[j];
    if ((a.y > y) != (b.y > y) &&
        x < (b.x - a.x) * (y - a.y) / (b.y - a.y) + a.x) {
      result = !result;
    }
  }
  return result;
}

void main() {
  final icon = img.Image(width: 1024, height: 1024);
  const arrow = [
    Point(.25, .44),
    Point(.77, .25),
    Point(.58, .77),
    Point(.48, .56),
    Point(.25, .44),
  ];
  for (var y = 0; y < 1024; y++) {
    for (var x = 0; x < 1024; x++) {
      final blend = (x + y) / 2048;
      final white = inside(x / 1024, y / 1024, arrow);
      icon.setPixelRgb(
        x,
        y,
        white ? 255 : (52 + blend * 67).round(),
        white ? 255 : (85 + blend * 33).round(),
        white ? 255 : (219 + blend * 18).round(),
      );
    }
  }
  for (final entry in {
    'mdpi': 48,
    'hdpi': 72,
    'xhdpi': 96,
    'xxhdpi': 144,
    'xxxhdpi': 192,
  }.entries) {
    File(
      'android\\app\\src\\main\\res\\mipmap-${entry.key}\\ic_launcher.png',
    ).writeAsBytesSync(
      img.encodePng(
        img.copyResize(icon, width: entry.value, height: entry.value),
      ),
    );
  }
  final ios = Directory('ios\\Runner\\Assets.xcassets\\AppIcon.appiconset');
  final sizes = {
    '20x20@1x': 20,
    '20x20@2x': 40,
    '20x20@3x': 60,
    '29x29@1x': 29,
    '29x29@2x': 58,
    '29x29@3x': 87,
    '40x40@1x': 40,
    '40x40@2x': 80,
    '40x40@3x': 120,
    '60x60@2x': 120,
    '60x60@3x': 180,
    '76x76@1x': 76,
    '76x76@2x': 152,
    '83.5x83.5@2x': 167,
    '1024x1024@1x': 1024,
  };
  for (final entry in sizes.entries) {
    File('${ios.path}\\Icon-App-${entry.key}.png').writeAsBytesSync(
      img.encodePng(
        img.copyResize(icon, width: entry.value, height: entry.value),
      ),
    );
  }
  File('windows\\runner\\resources\\app_icon.ico').writeAsBytesSync(
    img.encodeIco(img.copyResize(icon, width: 256, height: 256)),
  );
  stdout.writeln('Generated original Carecon brand icons for all platforms.');
}
