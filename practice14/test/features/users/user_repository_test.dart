import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:users_api/core/api/api_client.dart';
import 'package:users_api/core/api/api_exception.dart';
import 'package:users_api/features/users/user_repository.dart';

void main() {
  group('HttpUserRepository', () {
    test('getById throws NotFoundException on 404', () async {
      final mockClient =
          MockClient((_) async => http.Response('{"error":"gone"}', 404));
      final repo = HttpUserRepository(
          ApiClient(client: mockClient, host: 'example.com'));

      expect(() => repo.getById(99), throwsA(isA<NotFoundException>()));
    });

    test('getById throws ServerException on 500', () async {
      final mockClient =
          MockClient((_) async => http.Response('Internal Error', 500));
      final repo = HttpUserRepository(
          ApiClient(client: mockClient, host: 'example.com'));

      expect(() => repo.getById(1), throwsA(isA<ServerException>()));
    });

    test('getById throws NoConnectionException on SocketException', () async {
      final mockClient =
          MockClient((_) async => throw const SocketException('down'));
      final repo = HttpUserRepository(
          ApiClient(client: mockClient, host: 'example.com'));

      expect(() => repo.getById(1), throwsA(isA<NoConnectionException>()));
    });

    test('getById maps numeric lat contract violation to BadResponseException',
        () async {
      const brokenPayload = '''
      {
        "id": 1,
        "name": "Leanne Graham",
        "username": "Bret",
        "email": "Sincere@april.biz",
        "address": {
          "street": "Kulas Light",
          "suite": "Apt. 556",
          "city": "Gwenborough",
          "zipcode": "92998-3874",
          "geo": { "lat": -37.3159, "lng": "81.1496" }
        }
      }
      ''';
      final mockClient =
          MockClient((_) async => http.Response(brokenPayload, 200));
      final repo = HttpUserRepository(
          ApiClient(client: mockClient, host: 'example.com'));

      expect(
        () => repo.getById(1),
        throwsA(
          isA<BadResponseException>().having(
            (e) => e.message,
            'message',
            'users: lat is not a String',
          ),
        ),
      );
    });
  });
}
