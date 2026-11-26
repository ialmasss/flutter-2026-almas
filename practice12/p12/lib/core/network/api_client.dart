import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../storage/secure_store.dart';

class NoConnectionException implements Exception {
  const NoConnectionException();
  @override
  String toString() => 'No connection';
}

class ApiException implements Exception {
  const ApiException(this.statusCode);
  final int statusCode;
  @override
  String toString() => 'Server error $statusCode';
}


class ApiClient {
  ApiClient(this._client, this._store);

  final http.Client _client;
  final SecureStore _store;

  static const _base = 'https://jsonplaceholder.typicode.com';

  Future<Map<String, String>> _headers() async => {
        'Accept': 'application/json',
        if (await _store.readToken() case final t?) 'Authorization': 'Bearer $t',
      };

  Future<List<dynamic>> getList(String path) async {
    try {
      final res = await _client
          .get(Uri.parse('$_base$path'), headers: await _headers())
          .timeout(const Duration(seconds: 10));
      if (res.statusCode != 200) throw ApiException(res.statusCode);
      return jsonDecode(res.body) as List<dynamic>;
    } on SocketException {
      throw const NoConnectionException();
    } on http.ClientException {
      throw const NoConnectionException();
    } on HandshakeException {
      throw const NoConnectionException();
    } on TimeoutException {
      throw const NoConnectionException();
    }
  }
}
