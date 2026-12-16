import 'package:flutter_test/flutter_test.dart';
import 'package:superwallkit_flutter/src/generated/superwallhost.g.dart';
import 'package:superwallkit_flutter/superwallkit_flutter.dart';

const _prefix = 'dev.flutter.pigeon.superwallkit_flutter.PSuperwallHostApi';
const _codec = PSuperwallHostApi.pigeonChannelCodec;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  List<List<Object?>> mockHost(String method, {Object? reply}) {
    final calls = <List<Object?>>[];
    messenger.setMockMessageHandler('$_prefix.$method', (message) async {
      calls.add(_codec.decodeMessage(message) as List<Object?>? ?? []);
      return _codec.encodeMessage(<Object?>[reply]);
    });
    return calls;
  }

  group('unloading paywalls', () {
    test('unloadAllPaywalls calls native', () async {
      final calls = mockHost('unloadAllPaywalls');
      await Superwall.shared.unloadAllPaywalls();
      expect(calls, hasLength(1));
    });

    test('unloadPaywallsForPlacements forwards the placement names', () async {
      final calls = mockHost('unloadPaywallsForPlacements');
      await Superwall.shared
          .unloadPaywallsForPlacements({'campaign_trigger', 'onboarding'});
      expect(calls, hasLength(1));
      expect((calls.single[0] as List).cast<String>(),
          unorderedEquals(['campaign_trigger', 'onboarding']));
    });
  });

  group('SuperwallOptions.enableUserIdSeed', () {
    test('defaults to false', () {
      final options = SuperwallOptions();
      expect(options.enableUserIdSeed, isFalse);
      expect(options.toJson()['enableUserIdSeed'], isFalse);
    });

    test('is passed to configure', () async {
      final calls = mockHost('configure');
      Superwall.configure('pk_test', options: SuperwallOptions());
      await pumpEventQueue();
      expect((calls.single[2] as PSuperwallOptions).enableUserIdSeed, isFalse);

      Superwall.configure('pk_test',
          options: SuperwallOptions()..enableUserIdSeed = true);
      await pumpEventQueue();
      expect((calls.last[2] as PSuperwallOptions).enableUserIdSeed, isTrue);
    });
  });
}
