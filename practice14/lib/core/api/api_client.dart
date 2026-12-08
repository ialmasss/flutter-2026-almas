import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'api_exception.dart';

class ApiClient {
  ApiClient({
    required http.Client client,
    required this.host,
  }) : _client = client;

  final http.Client _client;
  final String host;

  Future<dynamic> get(String path) async {
    final uri = Uri.https(host, path);
    return _send(() => _client.get(uri));
  }

  Future<dynamic> post(String path, Map<String, dynamic> body) async {
    final uri = Uri.https(host, path);
    return _send(
      () => _client.post(
        uri,
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
        body: jsonEncode(body),
      ),
    );
  }

  Future<dynamic> _send(Future<http.Response> Function() request) async {
    try {
      final response = await request().timeout(const Duration(seconds: 10));
      _check(response);
      return _decode(response.body);
    } on SocketException catch (e, st) {
      log('SocketException during API call',
          error: e, stackTrace: st, name: 'ApiClient');
      throw const NoConnectionException();
    } on TimeoutException catch (e, st) {
      log('TimeoutException during API call',
          error: e, stackTrace: st, name: 'ApiClient');
      throw const TimeoutApiException();
    } on http.ClientException catch (e, st) {
      log('ClientException during API call',
          error: e, stackTrace: st, name: 'ApiClient');
      throw NoConnectionException(e.message);
    }
  }

  void _check(http.Response response) {
    final code = response.statusCode;
    if (code >= 200 && code < 300) return;
    if (code == 401 || code == 403) throw const UnauthorizedException();
    if (code == 404) throw const NotFoundException();
    if (code >= 500) throw ServerException('HTTP $code');
    throw BadResponseException('Unexpected status: $code');
  }

  dynamic _decode(String body) {
    try {
      return jsonDecode(body);
    } on FormatException catch (e) {
      throw BadResponseException('Malformed JSON: ${e.message}');
    }
  }
}
