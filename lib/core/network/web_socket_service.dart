/// WebSocket Service
///
/// Manages WebSocket connections for real-time updates.
/// Supports authentication, reconnection, and message handling.
///
/// ## Usage:
/// ```dart
/// final webSocket = WebSocketService();
///
/// // Connect with auth token
/// webSocket.connect('your_auth_token');
///
/// // Listen to messages
/// webSocket.messages.listen((message) {
///   print('Received: $message');
///   final data = jsonDecode(message);
///   handleMessage(data);
/// });
///
/// // Send a message
/// webSocket.send(jsonEncode({'type': 'ping'}));
///
/// // Disconnect
/// webSocket.disconnect();
/// ```
///
/// ## To Remove This Module:
/// 1. Delete this file
/// 2. Remove `web_socket_channel` from pubspec.yaml
/// 3. Remove WebSocketService registration from injection.dart
library;

import 'dart:async';

import 'package:twof_starter_flutter/core/config/flavor_config.dart';
import 'package:twof_starter_flutter/core/logging/app_logger.dart';
import 'package:web_socket_channel/io.dart';
import 'package:web_socket_channel/web_socket_channel.dart';

/// Service for managing WebSocket connections.
class WebSocketService {
  WebSocketService({AppLogger? logger}) : _logger = logger ?? AppLogger();

  final AppLogger _logger;

  WebSocketChannel? _channel;
  StreamSubscription<dynamic>? _subscription;
  final _messageController = StreamController<String>.broadcast();

  bool _isConnected = false;
  String? _lastToken;
  int _reconnectAttempts = 0;
  static const int _maxReconnectAttempts = 5;
  static const Duration _reconnectDelay = Duration(seconds: 3);

  /// Whether the WebSocket is currently connected
  bool get isConnected => _isConnected;

  /// Stream of incoming messages
  Stream<String> get messages => _messageController.stream;

  /// Connect to WebSocket server
  void connect([String? token]) {
    if (_isConnected) {
      _logger.warn('WebSocket already connected');
      return;
    }

    _lastToken = token;
    _reconnectAttempts = 0;
    _doConnect(token);
  }

  void _doConnect(String? token) {
    try {
      final wsUrl = FlavorConfig.values.webSocketUrl;
      if (wsUrl.isEmpty) {
        _logger.error('WebSocket URL not configured');
        return;
      }

      // Build headers with auth if token provided
      final headers = <String, String>{};
      if (token != null && token.isNotEmpty) {
        headers['Authorization'] = 'Bearer $token';
      }

      _channel = IOWebSocketChannel.connect(
        wsUrl,
        headers: headers,
      );

      _subscription = _channel!.stream.listen(
        _onMessage,
        onError: _onError,
        onDone: _onDone,
      );

      _isConnected = true;
      _reconnectAttempts = 0;
      _logger.info('WebSocket connected to $wsUrl');
    } catch (e) {
      _logger.error('WebSocket connection failed', e);
      _scheduleReconnect();
    }
  }

  void _onMessage(dynamic message) {
    if (message is String) {
      _messageController.add(message);
    } else {
      _messageController.add(message.toString());
    }
  }

  void _onError(Object error) {
    _logger.error('WebSocket error', error);
    _isConnected = false;
    _scheduleReconnect();
  }

  void _onDone() {
    _logger.info('WebSocket connection closed');
    _isConnected = false;
    _scheduleReconnect();
  }

  void _scheduleReconnect() {
    if (_reconnectAttempts >= _maxReconnectAttempts) {
      _logger.warn('Max reconnection attempts reached');
      return;
    }

    _reconnectAttempts++;
    _logger.info(
      'Scheduling reconnect attempt $_reconnectAttempts/$_maxReconnectAttempts',
    );

    Future.delayed(_reconnectDelay * _reconnectAttempts, () {
      if (!_isConnected && _lastToken != null) {
        _doConnect(_lastToken);
      }
    });
  }

  /// Send a message through the WebSocket
  void send(String message) {
    if (!_isConnected || _channel == null) {
      _logger.warn('Cannot send message: WebSocket not connected');
      return;
    }

    _channel!.sink.add(message);
  }

  /// Disconnect from WebSocket server
  Future<void> disconnect() async {
    _isConnected = false;
    _reconnectAttempts = _maxReconnectAttempts; // Prevent auto-reconnect

    await _subscription?.cancel();
    _subscription = null;

    await _channel?.sink.close();
    _channel = null;

    _logger.info('WebSocket disconnected');
  }

  /// Dispose resources
  Future<void> dispose() async {
    await disconnect();
    await _messageController.close();
  }
}
