import 'package:flutter_test/flutter_test.dart';
import 'package:superwallkit_flutter/src/generated/superwallhost.g.dart';
import 'package:superwallkit_flutter/src/private/PaywallPresentationHandlerProxy.dart';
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

  group('Stripe checkout and teleport events', () {
    const cases = {
      PEventType.stripeCheckoutStart: EventType.stripeCheckoutStart,
      PEventType.stripeCheckoutSubmit: EventType.stripeCheckoutSubmit,
      PEventType.stripeCheckoutComplete: EventType.stripeCheckoutComplete,
      PEventType.stripeCheckoutFail: EventType.stripeCheckoutFail,
      PEventType.teleportOpen: EventType.teleportOpen,
    };

    cases.forEach((pigeonType, type) {
      test('maps $pigeonType with its paywall info', () {
        final info = SuperwallEventInfo.fromPEventInfo(PSuperwallEventInfo(
          eventType: pigeonType,
          params: {'paywall_id': 'abc'},
          paywallInfo: PPaywallInfo(identifier: 'paywall_1'),
        ));
        expect(info.event.type, type);
        expect(info.event.paywallInfo?.identifier, 'paywall_1');
        expect(info.params, {'paywall_id': 'abc'});
      });
    });
  });

  group('PaywallPresentationHandler.onWillDismiss', () {
    test('is forwarded with the paywall info and result', () {
      PaywallInfo? receivedInfo;
      PaywallResult? receivedResult;
      final handler = PaywallPresentationHandler()
        ..onWillDismiss((info, result) {
          receivedInfo = info;
          receivedResult = result;
        });

      PaywallPresentationHandlerProxy(handler).onWillDismiss(
          PPaywallInfo(identifier: 'paywall_1'),
          PPurchasedPaywallResult(productId: 'pro_yearly'));

      expect(receivedInfo?.identifier, 'paywall_1');
      expect(receivedResult, isA<PurchasedPaywallResult>());
      expect((receivedResult as PurchasedPaywallResult).productId,
          'pro_yearly');
    });

    test('does nothing without a handler', () {
      PaywallPresentationHandlerProxy(PaywallPresentationHandler())
          .onWillDismiss(PPaywallInfo(), PDeclinedPaywallResult());
    });
  });

  group('options', () {
    test('defaults', () {
      final options = SuperwallOptions();
      expect(options.maxConfigRetryCount, 6);
      expect(options.paywalls.shouldShowWebRestorationAlert, isTrue);
    });

    test('maxConfigRetryCount and shouldShowWebRestorationAlert are passed '
        'to configure', () async {
      final calls = mockHost('configure');
      final options = SuperwallOptions()
        ..maxConfigRetryCount = 2
        ..paywalls.shouldShowWebRestorationAlert = false;
      Superwall.configure('pk_test', options: options);
      await pumpEventQueue();
      final sent = calls.last[2] as PSuperwallOptions;
      expect(sent.maxConfigRetryCount, 2);
      expect(sent.paywalls?.shouldShowWebRestorationAlert, isFalse);
    });
  });
}
