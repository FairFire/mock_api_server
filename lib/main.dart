import 'dart:convert';
import 'package:shelf/shelf.dart';
import 'package:shelf/shelf_io.dart';
import 'package:shelf_router/shelf_router.dart';

final Map<String, dynamic> mockProducts = {
  '1234567890123': {
    'name': 'Футболка мужская',
    'image': 'https://cdn1.ozone.ru/s3/multimedia-e/c600/6312179702.jpg',
    'sizes': {'S': 5, 'M': 10, 'L': 3, 'XL': 0},
  },
  '1111111111111': {
    'name': 'Кроссовки',
    'image':
        'https://sohoshop.ru/upload/resize_cache/iblock/a3a/450_450_140cd750bba9870f18aada2478b24840a/a3aa71f432fa4fa0f5e385177ba60524.jpg',
    'sizes': {'39': 2, '40': 0, '41': 7, '42': 4},
  },
  '9876543210987': {
    'error': 'Товар не найден',
    'name': 'Неизвестный товар',
    'image': '',
    'sizes': {},
  },
};

Router createRouter() {
  final router = Router();

  router.get('/api/product/<barcode>', (Request req, String barcode) {
    final product = mockProducts[barcode];
    if (product == null) {
      return Response(404, body: jsonEncode({'error': 'Product not found'}));
    }
    final responseJson = jsonEncode({'product': product});

    return Response.ok(
      responseJson,
      headers: {'Content-Type': 'application/json; charset=utf-8'},
    );
  });
  return router;
}

void main(List<String> args) async {
  final handler = Pipeline().addHandler(createRouter());
  final server = await serve(handler, '192.168.0.175', 8080);
  print('Serving at http://${server.address.host}:${server.port}');
}
