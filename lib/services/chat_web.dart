import 'dart:async';
import 'dart:convert';
import 'package:web_socket_client/web_socket_client.dart';

class ChatWebService {
  static final _instance = ChatWebService._internal();
  WebSocket? _socket;

  factory ChatWebService() => _instance;

  ChatWebService._internal();

 
  final _searchResultController =
      StreamController<Map<String, dynamic>>.broadcast();
  final _contentController =
      StreamController<Map<String, dynamic>>.broadcast();

  Stream<Map<String, dynamic>> get searchResultStream =>
      _searchResultController.stream;

  Stream<Map<String, dynamic>> get contentStream =>
      _contentController.stream;

  void connect() {
    if (_socket != null) return; // Avoid reconnecting

    _socket = WebSocket(Uri.parse("ws://10.135.51.56:8000/ws/chat"));

    _socket!.messages.listen(
      (message) {
        final data = json.decode(message);

        if (data['type'] == 'searc_results') {
          _searchResultController.add(data);
        } else if (data['type'] == 'content') {
          _contentController.add(data);
        }
      },
      onError: (error) {
        print("WebSocket error: $error");
      },
      onDone: () {
        print("WebSocket closed");
        _socket = null;
      },
    );
  }

  void chat(String query) {
    if (_socket == null) {
      connect(); // Reconnect if socket is null
    }
    _socket!.send(json.encode({'query': query}));
  }

  void dispose() {
    _searchResultController.close();
    _contentController.close();
    _socket?.close();
    _socket = null;
  }
}

