import 'dart:async';

import 'package:feeef/realtime/realtime.dart';
import 'package:test/test.dart';
import 'package:transmit_client/transmit.dart';

/// A subscription the server accepts or refuses on demand.
class _FakeSub implements Subscription {
  _FakeSub(this.t, this.channel);
  final _FakeTransmit t;
  final String channel;
  bool created = false;

  @override
  bool get isCreated => created;

  @override
  Future<void> create() async {
    if (created) return;
    t.subscribeCalls.add(channel);
    if (!t.refuse.contains(channel)) created = true;
  }

  @override
  Future<void> delete() async {
    created = false;
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

class _FakeTransmit implements Transmit {
  final status = StreamController<TransmitStatus>.broadcast(sync: true);
  final subscribeCalls = <String>[];
  final refuse = <String>{};
  int reconnects = 0;
  bool connected = true;

  @override
  Stream<TransmitStatus> get statusStream => status.stream;
  @override
  bool get isConnected => connected;
  @override
  bool get isReconnecting => false;
  @override
  Future<void> reconnect() async => reconnects++;
  @override
  Subscription subscription(String channel) => _FakeSub(this, channel);
  @override
  void removeSubscription(String channel) {}

  @override
  dynamic noSuchMethod(Invocation invocation) => super.noSuchMethod(invocation);
}

void main() {
  const tick = Duration(milliseconds: 20);

  test('retries a refused subscribe until it takes', () async {
    final t = _FakeTransmit()..refuse.add('users/u1');
    final realtime = Realtime(transmit: t, retryDelay: tick);
    final sub = await realtime.subscribe('users/u1');
    expect(sub.isCreated, isFalse);
    t.refuse.clear();
    await Future<void>.delayed(tick * 2);
    expect(sub.isCreated, isTrue);
    expect(t.subscribeCalls, ['users/u1', 'users/u1']);
    await realtime.dispose();
  });

  test('stops retrying a channel that was left', () async {
    final t = _FakeTransmit()..refuse.add('users/u1');
    final realtime = Realtime(transmit: t, retryDelay: tick);
    await realtime.subscribe('users/u1');
    await realtime.unsubscribe('users/u1');
    await Future<void>.delayed(tick * 3);
    expect(t.subscribeCalls, ['users/u1']);
    await realtime.dispose();
  });

  test('starts over after Transmit gave up', () async {
    final t = _FakeTransmit()..connected = false;
    final realtime = Realtime(transmit: t, reviveDelay: tick);
    t.status.add(TransmitStatus.disconnected);
    await Future<void>.delayed(tick * 2);
    expect(t.reconnects, 1);
    await realtime.dispose();
  });

  test('a normal drop (disconnected, then reconnecting) is left to Transmit', () async {
    final t = _FakeTransmit()..connected = false;
    final realtime = Realtime(transmit: t, reviveDelay: tick);
    t.status
      ..add(TransmitStatus.disconnected)
      ..add(TransmitStatus.reconnecting);
    await Future<void>.delayed(tick * 2);
    expect(t.reconnects, 0);
    await realtime.dispose();
  });

  test('ensureConnected reconnects only a stream that is down', () async {
    final t = _FakeTransmit();
    final realtime = Realtime(transmit: t);
    await realtime.ensureConnected();
    expect(t.reconnects, 0);
    t.connected = false;
    await realtime.ensureConnected();
    expect(t.reconnects, 1);
    await realtime.dispose();
  });
}
