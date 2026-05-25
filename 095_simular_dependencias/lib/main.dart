// Recipe: Mock dependencies in tests (concepto)
// https://docs.flutter.dev/cookbook/testing/unit/mocking
//
// Idea: en vez de llamar al servicio real, inyectamos un mock que devuelve
// data predecible. Con mockito:
//   class MockClient extends Mock implements http.Client {}
//   when(client.get(...)).thenAnswer((_) async => http.Response('{...}', 200));
import 'package:flutter/material.dart';

abstract class AlbumService {
  Future<String> fetchTitle();
}

class RealAlbumService implements AlbumService {
  @override
  Future<String> fetchTitle() async {
    await Future.delayed(const Duration(seconds: 1));
    return 'Álbum real del servidor';
  }
}

class FakeAlbumService implements AlbumService {
  @override
  Future<String> fetchTitle() async => 'Álbum mockeado para test';
}

void main() => runApp(const MaterialApp(home: MockDemo()));
class MockDemo extends StatelessWidget {
  const MockDemo({super.key});
  // En producción: const MockDemo({super.key, this.svc = const RealAlbumService()});
  AlbumService get svc => RealAlbumService();
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Mock dependencies')),
    body: Center(child: FutureBuilder<String>(
      future: svc.fetchTitle(),
      builder: (c, s) => s.hasData ? Text(s.data!) : const CircularProgressIndicator(),
    )),
  );
}
