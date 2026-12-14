import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_starter_app/core/storage/secure_storage_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';

class MockFlutterSecureStorage extends Mock implements FlutterSecureStorage {}

void main() {
  late SecureStorageService service;
  late MockFlutterSecureStorage mockStorage;

  setUp(() {
    mockStorage = MockFlutterSecureStorage();
    service = SecureStorageService(storage: mockStorage);
  });

  group('SecureStorageService', () {
    group('saveAccessToken', () {
      test('saves token to secure storage', () async {
        when(
          () => mockStorage.write(
            key: any(named: 'key'),
            value: any(named: 'value'),
          ),
        ).thenAnswer((_) async {});

        await service.saveAccessToken('test_token');

        verify(
          () => mockStorage.write(key: 'access_token', value: 'test_token'),
        ).called(1);
      });
    });

    group('readAccessToken', () {
      test('reads token from secure storage', () async {
        when(
          () => mockStorage.read(key: any(named: 'key')),
        ).thenAnswer((_) async => 'test_token');

        final result = await service.readAccessToken();

        expect(result, 'test_token');
        verify(() => mockStorage.read(key: 'access_token')).called(1);
      });

      test('returns null when no token stored', () async {
        when(
          () => mockStorage.read(key: any(named: 'key')),
        ).thenAnswer((_) async => null);

        final result = await service.readAccessToken();

        expect(result, isNull);
      });
    });

    group('hasAccessToken', () {
      test('returns true when token exists', () async {
        when(
          () => mockStorage.read(key: any(named: 'key')),
        ).thenAnswer((_) async => 'test_token');

        final result = await service.hasAccessToken();

        expect(result, true);
      });

      test('returns false when no token', () async {
        when(
          () => mockStorage.read(key: any(named: 'key')),
        ).thenAnswer((_) async => null);

        final result = await service.hasAccessToken();

        expect(result, false);
      });

      test('returns false for empty token', () async {
        when(
          () => mockStorage.read(key: any(named: 'key')),
        ).thenAnswer((_) async => '');

        final result = await service.hasAccessToken();

        expect(result, false);
      });
    });

    group('clearTokens', () {
      test('deletes both tokens', () async {
        when(
          () => mockStorage.delete(key: any(named: 'key')),
        ).thenAnswer((_) async {});

        await service.clearTokens();

        verify(() => mockStorage.delete(key: 'access_token')).called(1);
        verify(() => mockStorage.delete(key: 'refresh_token')).called(1);
      });
    });

    group('clear', () {
      test('deletes all data', () async {
        when(() => mockStorage.deleteAll()).thenAnswer((_) async {});

        await service.clear();

        verify(() => mockStorage.deleteAll()).called(1);
      });
    });
  });
}
