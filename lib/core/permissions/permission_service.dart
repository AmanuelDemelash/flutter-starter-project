/// Permission Service
///
/// Handles runtime permission requests in a centralized, modern way.
/// Supports notification, location, camera, and other permissions.
///
/// ## Usage:
/// ```dart
/// final permissionService = PermissionService();
///
/// // Request notification permission
/// final granted = await permissionService.requestNotification();
/// if (!granted) {
///   // User denied, offer to open settings
///   await permissionService.openAppSettings();
/// }
///
/// // Request location permission
/// final locationGranted = await permissionService.requestLocation();
///
/// // Request camera permission
/// final cameraGranted = await permissionService.requestCamera();
///
/// // Check permission status without requesting
/// final status = await permissionService.checkNotificationStatus();
/// if (status == PermissionState.permanentlyDenied) {
///   showSettingsDialog();
/// }
///
/// // Request multiple permissions at once
/// final results = await permissionService.requestMultiple([
///   ph.Permission.camera,
///   ph.Permission.microphone,
/// ]);
/// ```
library;

// Using prefix to avoid naming conflict with openAppSettings method
import 'package:permission_handler/permission_handler.dart' as ph;

/// Permission state enum for cleaner API
enum PermissionState {
  granted,
  denied,
  permanentlyDenied,
  restricted,
  limited,
  provisional,
}

/// Service for handling runtime permissions.
class PermissionService {
  // ─────────────────────────────────────────────────────────────────────────
  // Notification Permission
  // ─────────────────────────────────────────────────────────────────────────

  /// Request notification permission
  Future<bool> requestNotification() => _request(ph.Permission.notification);

  /// Check notification permission status
  Future<PermissionState> checkNotificationStatus() =>
      _checkStatus(ph.Permission.notification);

  // ─────────────────────────────────────────────────────────────────────────
  // Location Permissions
  // ─────────────────────────────────────────────────────────────────────────

  /// Request location permission (when in use)
  Future<bool> requestLocation() => _request(ph.Permission.location);

  /// Request always-on location permission
  Future<bool> requestLocationAlways() =>
      _request(ph.Permission.locationAlways);

  /// Check location permission status
  Future<PermissionState> checkLocationStatus() =>
      _checkStatus(ph.Permission.location);

  // ─────────────────────────────────────────────────────────────────────────
  // Camera Permission
  // ─────────────────────────────────────────────────────────────────────────

  /// Request camera permission
  Future<bool> requestCamera() => _request(ph.Permission.camera);

  /// Check camera permission status
  Future<PermissionState> checkCameraStatus() =>
      _checkStatus(ph.Permission.camera);

  // ─────────────────────────────────────────────────────────────────────────
  // Microphone Permission
  // ─────────────────────────────────────────────────────────────────────────

  /// Request microphone permission
  Future<bool> requestMicrophone() => _request(ph.Permission.microphone);

  /// Check microphone permission status
  Future<PermissionState> checkMicrophoneStatus() =>
      _checkStatus(ph.Permission.microphone);

  // ─────────────────────────────────────────────────────────────────────────
  // Storage / Photos Permission
  // ─────────────────────────────────────────────────────────────────────────

  /// Request photos permission (for image picker)
  Future<bool> requestPhotos() => _request(ph.Permission.photos);

  /// Check photos permission status
  Future<PermissionState> checkPhotosStatus() =>
      _checkStatus(ph.Permission.photos);

  // ─────────────────────────────────────────────────────────────────────────
  // Contacts Permission
  // ─────────────────────────────────────────────────────────────────────────

  /// Request contacts permission
  Future<bool> requestContacts() => _request(ph.Permission.contacts);

  /// Check contacts permission status
  Future<PermissionState> checkContactsStatus() =>
      _checkStatus(ph.Permission.contacts);

  // ─────────────────────────────────────────────────────────────────────────
  // Multiple Permissions
  // ─────────────────────────────────────────────────────────────────────────

  /// Request multiple permissions at once
  Future<Map<ph.Permission, bool>> requestMultiple(
    List<ph.Permission> permissions,
  ) async {
    final statuses = await permissions.request();
    return statuses.map(
      (permission, status) => MapEntry(permission, _isGranted(status)),
    );
  }

  // ─────────────────────────────────────────────────────────────────────────
  // App Settings
  // ─────────────────────────────────────────────────────────────────────────

  /// Open app settings (for users to manually grant permissions)
  Future<bool> openAppSettings() => ph.openAppSettings();

  // ─────────────────────────────────────────────────────────────────────────
  // Internal Helpers
  // ─────────────────────────────────────────────────────────────────────────

  /// Generic permission request
  Future<bool> _request(ph.Permission permission) async {
    var status = await permission.status;

    // Already granted
    if (_isGranted(status)) return true;

    // Request if not permanently denied
    if (status.isDenied) {
      status = await permission.request();
      return _isGranted(status);
    }

    return false;
  }

  /// Check permission status
  Future<PermissionState> _checkStatus(ph.Permission permission) async {
    final status = await permission.status;
    return _mapStatus(status);
  }

  /// Check if status represents granted permission
  bool _isGranted(ph.PermissionStatus status) {
    return status.isGranted || status.isLimited || status.isProvisional;
  }

  /// Map permission_handler status to our enum
  PermissionState _mapStatus(ph.PermissionStatus status) {
    if (status.isGranted) return PermissionState.granted;
    if (status.isDenied) return PermissionState.denied;
    if (status.isPermanentlyDenied) return PermissionState.permanentlyDenied;
    if (status.isRestricted) return PermissionState.restricted;
    if (status.isLimited) return PermissionState.limited;
    if (status.isProvisional) return PermissionState.provisional;
    return PermissionState.denied;
  }
}
