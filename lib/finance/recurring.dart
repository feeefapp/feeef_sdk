import 'package:dio/dio.dart';

/// Recurring expenses (feeef.all docs/team-pay/PLAN.md D15): `ff.finance.recurring`.
///
/// Rent, internet, a salary… [RecurringItem.amount] every [RecurringItem.every] ×
/// [RecurringItem.frequency] (daily, weekly, monthly, yearly) from [RecurringItem.startsOn] (the first due date). Each due date
/// adds to what is owed; payments from a wallet bring it down (below zero is paid ahead). A
/// salary ([RecurringItem.teamStaffId]) is set and paid from Team; its dues post to the
/// person's Team balance, so it lists here with [RecurringItem.owed] 0.
class RecurringRepository {
  RecurringRepository({required this.client});

  final Dio client;

  static Map<String, dynamic> _data(Response<dynamic> res) {
    final map = res.data is Map
        ? Map<String, dynamic>.from(res.data as Map)
        : <String, dynamic>{};
    return map['data'] is Map
        ? Map<String, dynamic>.from(map['data'] as Map)
        : map;
  }

  /// Live items (and ended ones with [archived]) with what each is owed, plus the totals.
  Future<RecurringList> list(String projectId, {bool archived = false}) async {
    final res = await client.get(
      '/finance/recurring',
      queryParameters: {'projectId': projectId, if (archived) 'archived': '1'},
    );
    return RecurringList.fromJson(Map<String, dynamic>.from(res.data as Map));
  }

  /// One item with its dues and payments, newest first.
  Future<RecurringItem> get(String projectId, String id) async =>
      RecurringItem.fromJson(
        _data(
          await client.get(
            '/finance/recurring/$id',
            queryParameters: {'projectId': projectId},
          ),
        ),
      );

  Future<RecurringItem> create(
    String projectId, {
    required String name,
    required num amount,
    required RecurringFrequency frequency,
    required String startsOn,
    int every = 1,
    String? endsOn,
    String? category,
    String? financialAccountId,
    String? note,
  }) async => RecurringItem.fromJson(
    _data(
      await client.post(
        '/finance/recurring',
        data: {
          'projectId': projectId,
          'name': name,
          'amount': amount,
          'frequency': frequency.name,
          'every': every,
          'startsOn': startsOn,
          'endsOn': ?endsOn,
          'category': ?category,
          'financialAccountId': ?financialAccountId,
          'note': ?note,
        },
      ),
    ),
  );

  /// Name, category, amount (from the next due date), wallet, note and end date change any
  /// time; the schedule only before its first due date.
  Future<RecurringItem> update(
    String projectId,
    String id, {
    String? name,
    String? category,
    num? amount,
    RecurringFrequency? frequency,
    int? every,
    String? startsOn,
    String? endsOn,
    bool clearEnd = false,
    String? financialAccountId,
    String? note,
  }) async => RecurringItem.fromJson(
    _data(
      await client.put(
        '/finance/recurring/$id',
        data: {
          'projectId': projectId,
          'name': ?name,
          'category': ?category,
          'amount': ?amount,
          'frequency': ?frequency?.name,
          'every': ?every,
          'startsOn': ?startsOn,
          if (clearEnd) 'endsOn': null else 'endsOn': ?endsOn,
          'financialAccountId': ?financialAccountId,
          'note': ?note,
        },
      ),
    ),
  );

  /// Stops it today: no more dues; what is owed stays owed.
  Future<RecurringItem> end(String projectId, String id) async =>
      RecurringItem.fromJson(
        _data(
          await client.post(
            '/finance/recurring/$id/end',
            data: {'projectId': projectId},
          ),
        ),
      );

  /// Deletes an item that never came due and was never paid.
  Future<void> delete(String projectId, String id) async {
    await client.delete(
      '/finance/recurring/$id',
      data: {'projectId': projectId},
    );
  }

  /// Pays toward [id] from [financialAccountId]; [key] makes a retry post once.
  Future<RecurringItem> pay(
    String projectId,
    String id, {
    required num amount,
    required String key,
    String? financialAccountId,
    String? note,
  }) async => RecurringItem.fromJson(
    _data(
      await client.post(
        '/finance/recurring/$id/payments',
        data: {
          'projectId': projectId,
          'amount': amount,
          'key': key,
          'financialAccountId': ?financialAccountId,
          'note': ?note,
        },
      ),
    ),
  );

  /// Undoes a payment (its wallet transfer is voided).
  Future<RecurringItem> undoPayment(String projectId, String paymentId) async =>
      RecurringItem.fromJson(
        _data(
          await client.delete(
            '/finance/recurring/payments/$paymentId',
            data: {'projectId': projectId},
          ),
        ),
      );

  /// What the store has to pay now: supplier bills, recurring expenses and the team.
  Future<ToPay> toPay(String projectId) async => ToPay.fromJson(
    _data(
      await client.get(
        '/finance/reports/to-pay',
        queryParameters: {'projectId': projectId},
      ),
    ),
  );
}

enum RecurringFrequency {
  daily,
  weekly,
  monthly,
  yearly;

  static RecurringFrequency parse(Object? v) => RecurringFrequency.values
      .firstWhere((f) => f.name == v, orElse: () => RecurringFrequency.monthly);
}

num _n(Object? v) => v is num ? v : num.tryParse('$v') ?? 0;

class RecurringList {
  const RecurringList({
    required this.items,
    required this.owed,
    required this.ahead,
  });

  factory RecurringList.fromJson(Map<String, dynamic> j) {
    final totals = j['totals'] is Map
        ? Map<String, dynamic>.from(j['totals'] as Map)
        : const <String, dynamic>{};
    return RecurringList(
      items: [
        for (final e in (j['data'] as List? ?? const []))
          RecurringItem.fromJson(Map<String, dynamic>.from(e as Map)),
      ],
      owed: _n(totals['owed']),
      ahead: _n(totals['ahead']),
    );
  }

  final List<RecurringItem> items;

  /// Owed on every item (salaries excluded: they are in Team).
  final num owed;

  /// Paid ahead on every item.
  final num ahead;
}

class RecurringItem {
  const RecurringItem({
    required this.id,
    required this.name,
    required this.amount,
    required this.frequency,
    required this.startsOn,
    this.every = 1,
    this.category,
    this.endsOn,
    this.nextDueOn,
    this.lastDueOn,
    this.teamStaffId,
    this.financialAccountId,
    this.note,
    this.archived = false,
    this.dueTotal = 0,
    this.paidTotal = 0,
    this.owed = 0,
    this.unpaidSince,
    this.unpaidCount = 0,
    this.dues = const [],
    this.payments = const [],
  });

  factory RecurringItem.fromJson(Map<String, dynamic> j) => RecurringItem(
    id: '${j['id']}',
    name: '${j['name'] ?? ''}',
    amount: _n(j['amount']),
    frequency: RecurringFrequency.parse(j['frequency']),
    every: (j['every'] as num?)?.toInt() ?? 1,
    startsOn: '${j['startsOn'] ?? ''}',
    category: j['category'] as String?,
    endsOn: j['endsOn'] as String?,
    nextDueOn: j['nextDueOn'] as String?,
    lastDueOn: j['lastDueOn'] as String?,
    teamStaffId: j['teamStaffId'] as String?,
    financialAccountId: j['financialAccountId'] as String?,
    note: j['note'] as String?,
    archived: j['archived'] == true,
    dueTotal: _n(j['dueTotal']),
    paidTotal: _n(j['paidTotal']),
    owed: _n(j['owed']),
    unpaidSince: j['unpaidSince'] as String?,
    unpaidCount: _n(j['unpaidCount']).toInt(),
    dues: [
      for (final d in (j['dues'] as List? ?? const []))
        RecurringDue.fromJson(Map<String, dynamic>.from(d as Map)),
    ],
    payments: [
      for (final p in (j['payments'] as List? ?? const []))
        RecurringPayment.fromJson(Map<String, dynamic>.from(p as Map)),
    ],
  );

  final String id;
  final String name;
  final num amount;
  final RecurringFrequency frequency;
  final int every;
  final String startsOn;
  final String? category;
  final String? endsOn;

  /// Next due date not reached yet (null once it has ended).
  final String? nextDueOn;
  final String? lastDueOn;

  /// Set for a salary: managed and paid from Team.
  final String? teamStaffId;
  final String? financialAccountId;
  final String? note;
  final bool archived;
  final num dueTotal;
  final num paidTotal;

  /// Owed now; negative = paid ahead. 0 for a salary (see the person's Team balance).
  final num owed;

  /// Oldest due not paid yet (payments cover the oldest first), and how many are unpaid.
  final String? unpaidSince;
  final int unpaidCount;

  /// Detail call only.
  final List<RecurringDue> dues;
  final List<RecurringPayment> payments;

  bool get isSalary => teamStaffId != null;
}

class RecurringDue {
  const RecurringDue({
    required this.id,
    required this.dueOn,
    required this.amount,
    this.paid,
  });

  factory RecurringDue.fromJson(Map<String, dynamic> j) => RecurringDue(
    id: '${j['id']}',
    dueOn: '${j['dueOn']}',
    amount: _n(j['amount']),
    paid: j['paid'] as bool?,
  );

  final String id;
  final String dueOn;
  final num amount;

  /// Covered by payments (oldest first); null for a salary (paid from Team).
  final bool? paid;
}

class RecurringPayment {
  const RecurringPayment({
    required this.id,
    required this.amount,
    required this.paidAt,
    this.financialAccountId,
    this.note,
    this.voided = false,
  });

  factory RecurringPayment.fromJson(Map<String, dynamic> j) => RecurringPayment(
    id: '${j['id']}',
    amount: _n(j['amount']),
    paidAt: DateTime.tryParse('${j['paidAt']}') ?? DateTime.now(),
    financialAccountId: j['financialAccountId'] as String?,
    note: j['note'] as String?,
    voided: j['voided'] == true,
  );

  final String id;
  final num amount;
  final DateTime paidAt;
  final String? financialAccountId;
  final String? note;
  final bool voided;
}

/// Everything to pay now (`GET /finance/reports/to-pay`).
class ToPay {
  const ToPay({
    required this.total,
    required this.suppliers,
    required this.recurring,
    required this.team,
    this.recurringItems = 0,
    this.recurringAhead = 0,
    this.teamPeople = 0,
    this.teamAhead = 0,
  });

  factory ToPay.fromJson(Map<String, dynamic> j) => ToPay(
    total: _n(j['total']),
    suppliers: _n(j['suppliers']),
    recurring: _n(j['recurring']),
    team: _n(j['team']),
    recurringItems: _n(j['recurringItems']).toInt(),
    recurringAhead: _n(j['recurringAhead']),
    teamPeople: _n(j['teamPeople']).toInt(),
    teamAhead: _n(j['teamAhead']),
  );

  final num total;

  /// Open supplier bills.
  final num suppliers;

  /// Recurring expenses reached and not paid (salaries are in [team]).
  final num recurring;

  /// What the team is owed (salaries, commissions, bonuses…).
  final num team;
  final int recurringItems;
  final num recurringAhead;
  final int teamPeople;
  final num teamAhead;
}
