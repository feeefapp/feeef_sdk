import 'dart:async';
import 'dart:developer' as developer;

import 'package:transmit_client/transmit.dart';

/// Thin wrapper around the Transmit (SSE) client.
///
/// Transmit has no message history: events broadcast while the stream is down
/// are lost. [onResync] tells listeners when that may have happened so they
/// can refetch from the API, which stays the source of truth.
/// See `docs/REALTIME.md` in the feeef backend repo.
class Realtime {
  final Transmit transmit;

  /// Wait after the stream comes back before [onResync] fires. Transmit marks
  /// the stream connected *before* it re-registers channels, and may report
  /// `connected` twice (ready + open); this delay covers both.
  static const resyncDelay = Duration(milliseconds: 800);

  /// Transmit stops retrying after its last attempt and stays down until
  /// someone calls [Transmit.reconnect]; this is how long it waits before
  /// starting over on its own.
  final Duration reviveDelay;

  /// First retry delay of a subscribe that did not take; doubles up to 30x.
  final Duration retryDelay;

  Realtime({
    required this.transmit,
    this.reviveDelay = const Duration(seconds: 15),
    this.retryDelay = const Duration(seconds: 1),
  }) {
    _statusSub = transmit.statusStream.listen(_onStatus);
  }

  Map<String, Subscription> subscriptions = {};

  final _resync = StreamController<void>.broadcast();
  StreamSubscription<TransmitStatus>? _statusSub;
  Timer? _resyncTimer;
  Timer? _reviveTimer;
  final _retryTimers = <String, Timer>{};
  bool _wasConnected = false;
  bool _missedEvents = false;

  /// Mirrors [Transmit.statusStream] (connected / reconnecting / disconnected).
  Stream<TransmitStatus> get statusStream => transmit.statusStream;

  /// Fires once each time the stream is back after a drop (automatic
  /// reconnect or manual [Transmit.reconnect]), after channels re-register.
  /// Listeners should refetch whatever they show live. Never fires on the
  /// first connect.
  Stream<void> get onResync => _resync.stream;

  bool get isConnected => transmit.isConnected;
  bool get isReconnecting => transmit.isReconnecting;

  /// Reconnects now when the stream is down (the app came back to the
  /// foreground, the network returned) instead of waiting for the backoff.
  Future<void> ensureConnected() async {
    if (transmit.isConnected) return;
    _reviveTimer?.cancel();
    await transmit.reconnect();
  }

  void _onStatus(TransmitStatus status) {
    // `disconnected` that is not followed by `reconnecting` means Transmit
    // gave up: start over after a pause rather than stay dead until a reload.
    _reviveTimer?.cancel();
    if (status == TransmitStatus.disconnected) {
      _reviveTimer = Timer(reviveDelay, () {
        if (!transmit.isConnected && !transmit.isReconnecting) {
          developer.log('Reviving realtime', name: 'feeef.realtime');
          unawaited(transmit.reconnect());
        }
      });
    }
    switch (status) {
      case TransmitStatus.connected:
        if (_wasConnected && _missedEvents) {
          _resyncTimer?.cancel();
          _resyncTimer = Timer(resyncDelay, () {
            _missedEvents = false;
            developer.log('Resync after reconnect', name: 'feeef.realtime');
            if (!_resync.isClosed) _resync.add(null);
          });
        }
        _wasConnected = true;
      case TransmitStatus.disconnected:
      case TransmitStatus.reconnecting:
        _resyncTimer?.cancel();
        if (_wasConnected) _missedEvents = true;
      default:
        break;
    }
  }

  Future<Subscription> subscribe(String channel) async {
    if (subscriptions.containsKey(channel)) {
      await unsubscribe(channel);
    }
    final subscription = transmit.subscription(channel);
    subscriptions[channel] = subscription;
    await subscription.create();
    if (subscription.isCreated) {
      developer.log('Subscription created: $channel', name: 'feeef.realtime');
    } else {
      _retry(channel, subscription, 0);
    }
    return subscription;
  }

  /// A refused or failed subscribe (expired token, a deploy) is never retried
  /// by Transmit, and only created channels come back after a reconnect: try
  /// again, slower each time, while the channel is still wanted.
  void _retry(String channel, Subscription subscription, int attempt) {
    _retryTimers.remove(channel)?.cancel();
    final factor = attempt >= 5 ? 30 : 1 << attempt;
    _retryTimers[channel] = Timer(retryDelay * factor, () async {
      _retryTimers.remove(channel);
      if (subscriptions[channel] != subscription || subscription.isCreated) {
        return;
      }
      await subscription.create();
      if (subscriptions[channel] == subscription && !subscription.isCreated) {
        _retry(channel, subscription, attempt + 1);
      }
    });
  }

  Future<void> unsubscribe(String channel) async {
    _retryTimers.remove(channel)?.cancel();
    if (!subscriptions.containsKey(channel)) {
      return;
    }
    await subscriptions[channel]!.delete();
    subscriptions.remove(channel);
    // Also remove from transmit's internal map to prevent re-registration on reconnect
    transmit.removeSubscription(channel);
    developer.log('Subscription deleted: $channel', name: 'feeef.realtime');
  }

  Future<void> init() async {
    transmit.on('connected', () {
      developer.log('Connected to realtime', name: 'feeef.realtime');
    });
    transmit.on('disconnected', () {
      developer.log('Disconnected from realtime', name: 'feeef.realtime');
    });
    transmit.on('reconnecting', () {
      developer.log('Reconnecting to realtime', name: 'feeef.realtime');
    });
  }

  Future<void> dispose() async {
    _resyncTimer?.cancel();
    _reviveTimer?.cancel();
    for (final timer in _retryTimers.values) {
      timer.cancel();
    }
    _retryTimers.clear();
    await _statusSub?.cancel();
    await _resync.close();
  }
}
