import 'package:flutter_test/flutter_test.dart';
import 'package:superwallkit_flutter/src/generated/superwallhost.g.dart';
import 'package:superwallkit_flutter/superwallkit_flutter.dart';

const _prefix = 'dev.flutter.pigeon.superwallkit_flutter.PSuperwallHostApi';
const _codec = PSuperwallHostApi.pigeonChannelCodec;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  List<List<Object?>> mockHost(String method) {
    final calls = <List<Object?>>[];
    messenger.setMockMessageHandler('$_prefix.$method', (message) async {
      calls.add(_codec.decodeMessage(message) as List<Object?>? ?? []);
      return _codec.encodeMessage(<Object?>[null]);
    });
    return calls;
  }

  test('maps the experimentAssignments event with its params', () {
    const assignments =
        '[{"experiment_id":"1","variant_id":"2","variant_type":"TREATMENT",'
        '"is_sent_to_server":false}]';
    final info = SuperwallEventInfo.fromPEventInfo(PSuperwallEventInfo(
      eventType: PEventType.experimentAssignments,
      params: {
        'assignments': assignments,
        'assignment_count': 1,
        'app_transaction_id': 'txn',
        'first_seen_date': '2026-12-01T00:00:00.000Z',
      },
    ));

    expect(info.event.type, EventType.experimentAssignments);
    expect(info.params!['assignments'], assignments);
    expect(info.params!['assignment_count'], 1);
    expect(info.params!['app_transaction_id'], 'txn');
    expect(info.params!['first_seen_date'], '2026-12-01T00:00:00.000Z');
  });

  test('setPushToken forwards an APNs hex token unchanged', () async {
    final calls = mockHost('setPushToken');
    const apnsToken =
        '4f2c9a1b0d3e5f6a7b8c9d0e1f2a3b4c5d6e7f8091a2b3c4d5e6f708192a3b4c';
    await Superwall.shared.setPushToken(apnsToken);
    expect(calls.single, [apnsToken]);
  });

  test('opting out of and back in to notifications calls native', () async {
    final optOut = mockHost('optOutOfNotifications');
    final optIn = mockHost('optInToNotifications');
    await Superwall.shared.optOutOfNotifications();
    await Superwall.shared.optInToNotifications();
    expect(optOut, hasLength(1));
    expect(optIn, hasLength(1));
  });
}
