import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:users_api/features/users/user.dart';

void main() {
  const validUserJsonString = '''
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
      "geo": {
        "lat": "-37.3159",
        "lng": "81.1496"
      }
    }
  }
  ''';

  group('User.fromJson & Geo.fromJson', () {
    test('parses valid user JSON into User with double lat', () {
      final map = jsonDecode(validUserJsonString) as Map<String, dynamic>;
      final user = User.fromJson(map);

      expect(user.name, 'Leanne Graham');
      expect(user.address.city, 'Gwenborough');
      expect(user.address.geo.lat, -37.3159);
    });

    test('throws TypeError when id is a String instead of int', () {
      final map = jsonDecode(validUserJsonString) as Map<String, dynamic>;
      map['id'] = '1';

      expect(() => User.fromJson(map), throwsA(isA<TypeError>()));
    });

    test('Geo.fromJson throws TypeError when lat is double instead of String',
        () {
      final brokenGeo = {'lat': -37.3159, 'lng': '81.1496'};

      expect(() => Geo.fromJson(brokenGeo), throwsA(isA<TypeError>()));
    });
  });
}
