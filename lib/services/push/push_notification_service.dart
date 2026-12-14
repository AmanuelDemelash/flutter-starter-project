/// Push Notification Service
///
/// Handles Firebase Cloud Messaging (FCM) for push notifications.
/// Manages permission requests, token handling, and message display.
///
/// ## Usage:
/// ```dart
/// final pushService = getIt<PushNotificationService>();
///
/// // Initialize (call once at app startup)
/// await pushService.initialize();
///
/// // Get FCM token (for server registration)
/// final token = await pushService.getToken();
/// await api.registerDevice(token);
///
/// // Listen to messages
/// pushService.onMessage.listen((message) {
///   print('Received: ${message.notification?.title}');
/// });
///
/// // Listen to notification taps
/// pushService.onMessageOpenedApp.listen((message) {
///   navigateToScreen(message.data['screen']);
/// });
/// ```
///
/// ## To Remove This Module:
/// 1. Delete this file and services/push folder
/// 2. Remove `firebase_messaging` and `flutter_local_notifications` from pubspec.yaml
/// 3. Remove PushNotificationService registration from injection.dart
/// 4. Remove push initialization from main.dart
library;

import 'dart:async';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

import 'package:flutter_starter_app/core/logging/app_logger.dart';
import 'package:flutter_starter_app/core/permissions/permission_service.dart';

/// Service for handling push notifications.
class PushNotificationService {
  PushNotificationService({
    FirebaseMessaging? messaging,
    FlutterLocalNotificationsPlugin? localNotifications,
    PermissionService? permissionService,
    AppLogger? logger,
  }) : _messaging = messaging ?? FirebaseMessaging.instance,
       _localNotifications =
           localNotifications ?? FlutterLocalNotificationsPlugin(),
       _permissionService = permissionService ?? PermissionService(),
       _logger = logger ?? AppLogger();

  final FirebaseMessaging _messaging;
  final FlutterLocalNotificationsPlugin _localNotifications;
  final PermissionService _permissionService;
  final AppLogger _logger;

  final _messageController = StreamController<RemoteMessage>.broadcast();
  final _tokenController = StreamController<String>.broadcast();

  /// Stream of incoming messages (foreground)
  Stream<RemoteMessage> get onMessage => _messageController.stream;

  /// Stream of messages that opened the app (from background/terminated)
  Stream<RemoteMessage> get onMessageOpenedApp =>
      FirebaseMessaging.onMessageOpenedApp;

  /// Stream of token refreshes
  Stream<String> get onTokenRefresh => _tokenController.stream;

  // ─────────────────────────────────────────────────────────────────────────
  // Initialization
  // ─────────────────────────────────────────────────────────────────────────

  /// Initialize push notifications.
  /// Call this once at app startup after Firebase.initializeApp().
  Future<void> initialize() async {
    // Request permission
    final granted = await _permissionService.requestNotification();
    if (!granted) {
      _logger.warn('Push notification permission denied');
      return;
    }

    // Initialize local notifications (for foreground display)
    await _initLocalNotifications();

    // Listen to foreground messages
    FirebaseMessaging.onMessage.listen(_handleForegroundMessage);

    // Listen to token refresh
    _messaging.onTokenRefresh.listen((token) {
      _tokenController.add(token);
      _logger.info('FCM token refreshed');
    });

    // Handle app opened from terminated state
    final initialMessage = await _messaging.getInitialMessage();
    if (initialMessage != null) {
      _messageController.add(initialMessage);
    }

    _logger.info('PushNotificationService initialized');
  }

  Future<void> _initLocalNotifications() async {
    const androidSettings = AndroidInitializationSettings(
      '@mipmap/ic_launcher',
    );
    const iosSettings = DarwinInitializationSettings(
      requestAlertPermission: false,
      requestBadgePermission: false,
      requestSoundPermission: false,
    );
    const initSettings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );

    await _localNotifications.initialize(
      initSettings,
      onDidReceiveNotificationResponse: _onNotificationTap,
    );

    // Create notification channel for Android
    await _createAndroidChannel();
  }

  Future<void> _createAndroidChannel() async {
    const channel = AndroidNotificationChannel(
      'high_importance_channel',
      'High Importance Notifications',
      description: 'This channel is used for important notifications.',
      importance: Importance.high,
    );

    await _localNotifications
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(channel);
  }

  // ─────────────────────────────────────────────────────────────────────────
  // Message Handling
  // ─────────────────────────────────────────────────────────────────────────

  void _handleForegroundMessage(RemoteMessage message) {
    _messageController.add(message);
    _showLocalNotification(message);
  }

  Future<void> _showLocalNotification(RemoteMessage message) async {
    final notification = message.notification;
    if (notification == null) return;

    const androidDetails = AndroidNotificationDetails(
      'high_importance_channel',
      'High Importance Notifications',
      importance: Importance.high,
      priority: Priority.high,
    );
    const iosDetails = DarwinNotificationDetails();
    const details = NotificationDetails(
      android: androidDetails,
      iOS: iosDetails,
    );

    await _localNotifications.show(
      notification.hashCode,
      notification.title,
      notification.body,
      details,
      payload: message.data.toString(),
    );
  }

  void _onNotificationTap(NotificationResponse response) {
    _logger.debug('Notification tapped: ${response.payload}');
    // Handle notification tap - navigate to screen, etc.
  }

  // ─────────────────────────────────────────────────────────────────────────
  // Token Management
  // ─────────────────────────────────────────────────────────────────────────

  /// Get the FCM token for this device
  Future<String?> getToken() async {
    try {
      return await _messaging.getToken();
    } catch (e) {
      _logger.error('Failed to get FCM token', e);
      return null;
    }
  }

  /// Delete the FCM token (e.g., on logout)
  Future<void> deleteToken() async {
    try {
      await _messaging.deleteToken();
      _logger.info('FCM token deleted');
    } catch (e) {
      _logger.error('Failed to delete FCM token', e);
    }
  }

  // ─────────────────────────────────────────────────────────────────────────
  // Topic Subscription
  // ─────────────────────────────────────────────────────────────────────────

  /// Subscribe to a topic
  Future<void> subscribeToTopic(String topic) async {
    await _messaging.subscribeToTopic(topic);
    _logger.info('Subscribed to topic: $topic');
  }

  /// Unsubscribe from a topic
  Future<void> unsubscribeFromTopic(String topic) async {
    await _messaging.unsubscribeFromTopic(topic);
    _logger.info('Unsubscribed from topic: $topic');
  }

  // ─────────────────────────────────────────────────────────────────────────
  // Cleanup
  // ─────────────────────────────────────────────────────────────────────────

  /// Dispose resources
  void dispose() {
    _messageController.close();
    _tokenController.close();
  }
}

/// Background message handler (must be top-level function).
/// Register this in main.dart: FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);
@pragma('vm:entry-point')
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  // Handle background message
  // Note: This runs in a separate isolate, so getIt and other services are not available
}
