import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:googleapis_auth/auth_io.dart';
import 'package:http/http.dart' as http;

class DialogflowService {
  static const _scopes = ['https://www.googleapis.com/auth/cloud-platform'];

  late ServiceAccountCredentials _credentials;
  late AutoRefreshingAuthClient _client;

  Future<void> init() async {
    // Load JSON key from assets
    final jsonStr = await rootBundle.loadString(
      'assets/keys/visto-ai-hsdm-bcc26fc80b43.json',
    );

    _credentials = ServiceAccountCredentials.fromJson(jsonDecode(jsonStr));

    _client = await clientViaServiceAccount(_credentials, _scopes);
  }

  Future<String> sendQuery({
    required String query,
    required String sessionId,
  }) async {
    final projectId = _credentials.projectId;
    final url =
        'https://dialogflow.googleapis.com/v2/projects/$projectId/agent/sessions/$sessionId:detectIntent';

    final body = jsonEncode({
      "queryInput": {
        "text": {"text": query, "languageCode": "en"},
      },
    });

    final response = await _client.post(
      Uri.parse(url),
      body: body,
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final fulfillment = data['queryResult']?['fulfillmentText'];
      return fulfillment ?? 'I did not get a valid response.';
    } else {
      return 'Dialogflow error: ${response.statusCode}';
    }
  }
}
