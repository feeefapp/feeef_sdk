import 'package:dio/dio.dart';
import 'package:feeef/finance/recurring.dart';

/// Team pay (feeef.all docs/team-pay/PLAN.md): `ff.team`.
///
/// Staff, pay plans and rules, the money owed to each person (an append-only ledger), bonuses,
/// deductions, payouts and monthly statements. Amounts are in the store currency's major unit
/// (DA). `team.read` sees everyone; [me] is each person's own record.
class TeamRepository {
  TeamRepository({required this.client});

  final Dio client;

  String _base(String storeId) =>
      '/stores/${Uri.encodeComponent(storeId)}/team';

  Map<String, dynamic> _m(Response res) =>
      Map<String, dynamic>.from(res.data as Map);

  /// Everyone paid by the store, with balances and this month's earnings. Store members get a
  /// staff record automatically.
  Future<TeamList> list(String storeId, {bool archived = false}) async {
    final res = await client.get(
      _base(storeId),
      queryParameters: {if (archived) 'archived': '1'},
    );
    return TeamList.fromJson(_m(res));
  }

  Future<TeamStaff> staff(String storeId, String staffId) async =>
      TeamStaff.fromJson(
        _m(await client.get('${_base(storeId)}/staff/$staffId')),
      );

  /// Adds a person; [userId] links a store member (or the owner), null for no account.
  Future<TeamStaff> createStaff(
    String storeId, {
    required String name,
    String? phone,
    TeamJob job = TeamJob.confirmer,
    String? userId,
    String? planId,
    String? startedOn,
  }) async => TeamStaff.fromJson(
    _m(
      await client.post(
        '${_base(storeId)}/staff',
        data: {
          'name': name,
          'phone': ?phone,
          'job': job.name,
          'userId': ?userId,
          'planId': ?planId,
          'startedOn': ?startedOn,
        },
      ),
    ),
  );

  Future<TeamStaff> updateStaff(
    String storeId,
    String staffId, {
    String? name,
    String? phone,
    TeamJob? job,
    String? startedOn,
    String? endedOn,
    bool? archived,
    String? userId,
  }) async => TeamStaff.fromJson(
    _m(
      await client.put(
        '${_base(storeId)}/staff/$staffId',
        data: {
          'name': ?name,
          'phone': ?phone,
          'job': ?job?.name,
          'startedOn': ?startedOn,
          'endedOn': ?endedOn,
          if (archived != null) 'status': archived ? 'archived' : 'active',
          'userId': ?userId,
        },
      ),
    ),
  );

  /// Sets [staffId]'s salary: a recurring item in Finance whose dues post to their balance
  /// on each pay day ([startsOn] is the first). A new schedule ends the current one the day
  /// before; the same schedule changes the amount or end date.
  Future<TeamStaff> setSalary(
    String storeId,
    String staffId, {
    required num amount,
    required RecurringFrequency frequency,
    required String startsOn,
    int every = 1,
    String? endsOn,
  }) async => TeamStaff.fromJson(
    _m(
      await client.put(
        '${_base(storeId)}/staff/$staffId/salary',
        data: {
          'amount': amount,
          'frequency': frequency.name,
          'every': every,
          'startsOn': startsOn,
          'endsOn': ?endsOn,
        },
      ),
    ),
  );

  /// Ends [staffId]'s salary today; what was due stays owed.
  Future<TeamStaff> endSalary(String storeId, String staffId) async =>
      TeamStaff.fromJson(
        _m(await client.delete('${_base(storeId)}/staff/$staffId/salary')),
      );

  /// Puts [staffId] on [planId] from now (null = no plan).
  Future<TeamStaff> assignPlan(
    String storeId,
    String staffId,
    String? planId,
  ) async => TeamStaff.fromJson(
    _m(
      await client.post(
        '${_base(storeId)}/staff/$staffId/plan',
        data: {'planId': planId},
      ),
    ),
  );

  Future<List<TeamPlan>> plans(String storeId) async {
    final res = await client.get('${_base(storeId)}/plans');
    return [
      for (final p in (_m(res)['plans'] as List? ?? const []))
        TeamPlan.fromJson(Map<String, dynamic>.from(p as Map)),
    ];
  }

  Future<TeamPlan> createPlan(
    String storeId, {
    required String name,
    List<TeamRuleInput> rules = const [],
  }) async => TeamPlan.fromJson(
    _m(
      await client.post(
        '${_base(storeId)}/plans',
        data: {
          'name': name,
          'rules': [for (final r in rules) r.toJson()],
        },
      ),
    ),
  );

  Future<TeamPlan> renamePlan(
    String storeId,
    String planId,
    String name,
  ) async => TeamPlan.fromJson(
    _m(
      await client.put('${_base(storeId)}/plans/$planId', data: {'name': name}),
    ),
  );

  /// Archives a plan: its rules end now and people on it move to no plan.
  Future<void> archivePlan(String storeId, String planId) =>
      client.delete('${_base(storeId)}/plans/$planId');

  /// Adds a rule to a plan ([planId]) or to one person ([staffId]).
  Future<TeamRule> addRule(
    String storeId,
    TeamRuleInput rule, {
    String? planId,
    String? staffId,
  }) async {
    assert((planId == null) != (staffId == null));
    final path = planId != null
        ? '${_base(storeId)}/plans/$planId/rules'
        : '${_base(storeId)}/staff/$staffId/rules';
    return TeamRule.fromJson(_m(await client.post(path, data: rule.toJson())));
  }

  /// Rules are never edited: end one and add the new one. Past earnings never change.
  Future<void> endRule(String storeId, String ruleId) =>
      client.post('${_base(storeId)}/rules/$ruleId/end');

  /// Newest first; pass the previous page's `next` as [before].
  Future<TeamLedgerPage> ledger(
    String storeId,
    String staffId, {
    String? before,
    int limit = 30,
    String? type,
  }) async => TeamLedgerPage.fromJson(
    _m(
      await client.get(
        '${_base(storeId)}/staff/$staffId/ledger',
        queryParameters: {'before': ?before, 'limit': limit, 'type': ?type},
      ),
    ),
  );

  /// [month] is `YYYY-MM` (default: this month).
  Future<TeamStatement> statement(
    String storeId,
    String staffId, {
    String? month,
  }) async => TeamStatement.fromJson(
    _m(
      await client.get(
        '${_base(storeId)}/staff/$staffId/statement',
        queryParameters: {'month': ?month},
      ),
    ),
  );

  /// Bonus (+), deduction (−) or signed adjustment. [key] makes a retry or double tap post
  /// once: generate it when the form opens.
  Future<TeamEntry> addEntry(
    String storeId,
    String staffId, {
    required TeamEntryKind type,
    required num amount,
    required String note,
    required String key,
  }) async => TeamEntry.fromJson(
    _m(
      await client.post(
        '${_base(storeId)}/staff/$staffId/entries',
        data: {'type': type.name, 'amount': amount, 'note': note, 'key': key},
      ),
    ),
  );

  /// Pays [amount]; with [financialAccountId] the store's wallet is debited too.
  Future<TeamEntry> pay(
    String storeId,
    String staffId, {
    required num amount,
    required String key,
    String? financialAccountId,
    String? note,
  }) async => TeamEntry.fromJson(
    _m(
      await client.post(
        '${_base(storeId)}/staff/$staffId/payouts',
        data: {
          'amount': amount,
          'key': key,
          'financialAccountId': ?financialAccountId,
          'note': ?note,
        },
      ),
    ),
  );

  Future<TeamEntry> reverse(
    String storeId,
    String entryId, {
    String? note,
  }) async => TeamEntry.fromJson(
    _m(
      await client.post(
        '${_base(storeId)}/entries/$entryId/reverse',
        data: {'note': ?note},
      ),
    ),
  );

  /// The signed-in person's own record and month statement ([TeamMe.staff] null when the
  /// store does not pay them).
  Future<TeamMe> me(String storeId, {String? month}) async => TeamMe.fromJson(
    _m(
      await client.get(
        '${_base(storeId)}/me',
        queryParameters: {'month': ?month},
      ),
    ),
  );
}

// ─── Models ──────────────────────────────────────────────────────────────

num _n(Object? v) => v is num ? v : num.tryParse('$v') ?? 0;
Map<String, dynamic> _map(Object? v) =>
    v is Map ? Map<String, dynamic>.from(v) : const <String, dynamic>{};
List<Object?> _list(Object? v) => v is List ? v : const [];

enum TeamJob { confirmer, shipping, packer, marketer, manager, other }

TeamJob _job(Object? v) =>
    TeamJob.values.firstWhere((j) => j.name == v, orElse: () => TeamJob.other);

/// What a rule pays on.
enum TeamTrigger {
  orderConfirmed,
  orderDelivered,
  orderReturned;

  String get wire => switch (this) {
    orderConfirmed => 'order_confirmed',
    orderDelivered => 'order_delivered',
    orderReturned => 'order_returned',
  };

  static TeamTrigger parse(Object? v) => TeamTrigger.values.firstWhere(
    (t) => t.wire == v,
    orElse: () => TeamTrigger.orderDelivered,
  );
}

enum TeamEntryKind { bonus, deduction, adjustment }

class TeamRuleInput {
  const TeamRuleInput.fixed(this.trigger, num this.amount)
    : percent = null,
      percentBase = null,
      productIds = null;

  const TeamRuleInput.percent(
    this.trigger,
    num this.percent, {
    this.percentBase = 'products',
    this.productIds,
  }) : amount = null;

  final TeamTrigger trigger;
  final num? amount;
  final num? percent;
  final String? percentBase;
  final List<String>? productIds;

  Map<String, dynamic> toJson() => {
    'trigger': trigger.wire,
    'amountType': amount != null ? 'fixed' : 'percent',
    'amount': ?amount,
    'percent': ?percent,
    'percentBase': ?percentBase,
    if (productIds != null && productIds!.isNotEmpty) 'productIds': productIds,
  };
}

class TeamRule {
  const TeamRule({
    required this.id,
    required this.trigger,
    required this.fixed,
    required this.amount,
    required this.percent,
    required this.percentBase,
    this.planId,
    this.staffId,
    this.productIds,
    this.effectiveFrom,
    this.effectiveTo,
  });

  factory TeamRule.fromJson(Map<String, dynamic> j) => TeamRule(
    id: '${j['id']}',
    planId: j['planId'] as String?,
    staffId: j['staffId'] as String?,
    trigger: TeamTrigger.parse(j['trigger']),
    fixed: j['amountType'] != 'percent',
    amount: _n(j['amount']),
    percent: _n(j['percent']),
    percentBase: j['percentBase'] as String? ?? 'products',
    productIds: [for (final p in _list(j['productIds'])) '$p'],
    effectiveFrom: DateTime.tryParse('${j['effectiveFrom']}'),
    effectiveTo: j['effectiveTo'] == null
        ? null
        : DateTime.tryParse('${j['effectiveTo']}'),
  );

  final String id;
  final String? planId;
  final String? staffId;
  final TeamTrigger trigger;
  final bool fixed;
  final num amount;
  final num percent;
  final String percentBase;
  final List<String>? productIds;
  final DateTime? effectiveFrom;
  final DateTime? effectiveTo;
}

class TeamPlan {
  const TeamPlan({
    required this.id,
    required this.name,
    required this.rules,
    this.staffCount = 0,
  });

  factory TeamPlan.fromJson(Map<String, dynamic> j) => TeamPlan(
    id: '${j['id']}',
    name: '${j['name'] ?? ''}',
    staffCount: _n(j['staffCount']).toInt(),
    rules: [for (final r in _list(j['rules'])) TeamRule.fromJson(_map(r))],
  );

  final String id;
  final String name;
  final int staffCount;
  final List<TeamRule> rules;
}

class TeamStaff {
  const TeamStaff({
    required this.id,
    required this.name,
    required this.job,
    required this.balance,
    required this.earned,
    required this.paid,
    this.userId,
    this.phone,
    this.planId,
    this.planName,
    this.archived = false,
    this.startedOn,
    this.endedOn,
    this.currency = 'DZD',
    this.owner = false,
    this.member = false,
    this.monthEarned = 0,
    this.monthByType = const {},
    this.rules = const [],
    this.salary,
  });

  factory TeamStaff.fromJson(Map<String, dynamic> j) {
    final month = _map(j['month']);
    final plan = _map(j['plan']);
    return TeamStaff(
      id: '${j['id']}',
      userId: j['userId'] as String?,
      name: '${j['name'] ?? ''}',
      phone: j['phone'] as String?,
      job: _job(j['job']),
      planId: j['planId'] as String?,
      planName: plan['name'] as String?,
      archived: j['status'] == 'archived',
      startedOn: j['startedOn'] as String?,
      endedOn: j['endedOn'] as String?,
      currency: j['currency'] as String? ?? 'DZD',
      owner: j['owner'] == true,
      member: j['member'] == true,
      balance: _n(j['balance']),
      earned: _n(j['earned']),
      paid: _n(j['paid']),
      monthEarned: _n(month['earned']),
      monthByType: {
        for (final e in _map(month['byType']).entries) e.key: _n(e.value),
      },
      rules: [for (final r in _list(j['rules'])) TeamRule.fromJson(_map(r))],
      salary: j['salary'] is Map
          ? TeamSalary.fromJson(_map(j['salary']))
          : null,
    );
  }

  final String id;
  final String? userId;
  final String name;
  final String? phone;
  final TeamJob job;
  final String? planId;
  final String? planName;
  final bool archived;
  final String? startedOn;
  final String? endedOn;
  final String currency;
  final bool owner;
  final bool member;

  /// Owed to the person now (earned − paid).
  final num balance;
  final num earned;
  final num paid;

  /// Earned this month (all types but payouts) and the month's totals by ledger type.
  final num monthEarned;
  final Map<String, num> monthByType;

  /// Rules in force: the plan's and the person's own (detail call only).
  final List<TeamRule> rules;

  /// Their salary schedule, if any (a recurring item in Finance).
  final TeamSalary? salary;
}

/// A salary: [amount] every [every] × [frequency] from [startsOn] (the first pay day).
class TeamSalary {
  const TeamSalary({
    required this.recurringId,
    required this.amount,
    required this.frequency,
    required this.startsOn,
    this.every = 1,
    this.endsOn,
    this.nextDueOn,
  });

  factory TeamSalary.fromJson(Map<String, dynamic> j) => TeamSalary(
    recurringId: '${j['recurringId']}',
    amount: _n(j['amount']),
    frequency: RecurringFrequency.parse(j['frequency']),
    every: (j['every'] as num?)?.toInt() ?? 1,
    startsOn: '${j['startsOn'] ?? ''}',
    endsOn: j['endsOn'] as String?,
    nextDueOn: j['nextDueOn'] as String?,
  );

  final String recurringId;
  final num amount;
  final RecurringFrequency frequency;
  final int every;
  final String startsOn;
  final String? endsOn;

  /// Next pay day not reached yet (null once it has ended).
  final String? nextDueOn;
}

class TeamList {
  const TeamList({required this.period, required this.staff});

  factory TeamList.fromJson(Map<String, dynamic> j) => TeamList(
    period: '${j['period'] ?? ''}',
    staff: [for (final s in _list(j['staff'])) TeamStaff.fromJson(_map(s))],
  );

  /// `YYYY-MM` of the month figures.
  final String period;
  final List<TeamStaff> staff;

  num get totalOwed => staff.fold<num>(0, (a, s) => a + s.balance);
}

/// One ledger line.
class TeamEntry {
  const TeamEntry({
    required this.id,
    required this.type,
    required this.amount,
    required this.at,
    required this.period,
    this.orderId,
    this.ruleId,
    this.trigger,
    this.payoutId,
    this.reversesId,
    this.note,
    this.createdBy,
  });

  factory TeamEntry.fromJson(Map<String, dynamic> j) => TeamEntry(
    id: '${j['id']}',
    type: '${j['type']}',
    amount: _n(j['amount']),
    at: DateTime.tryParse('${j['at']}') ?? DateTime.now(),
    period: '${j['period'] ?? ''}',
    orderId: j['orderId'] as String?,
    ruleId: j['ruleId'] as String?,
    trigger: j['trigger'] as String?,
    payoutId: j['payoutId'] as String?,
    reversesId: j['reversesId'] as String?,
    note: j['note'] as String?,
    createdBy: j['createdBy'] as String?,
  );

  final String id;

  /// salary · commission · clawback · bonus · deduction · payout · adjustment · opening
  final String type;

  /// Signed: + owed to the person, − paid or taken back.
  final num amount;
  final DateTime at;
  final String period;
  final String? orderId;
  final String? ruleId;
  final String? trigger;
  final String? payoutId;
  final String? reversesId;
  final String? note;
  final String? createdBy;
}

class TeamLedgerPage {
  const TeamLedgerPage({required this.entries, this.next});

  factory TeamLedgerPage.fromJson(Map<String, dynamic> j) => TeamLedgerPage(
    entries: [for (final e in _list(j['entries'])) TeamEntry.fromJson(_map(e))],
    next: j['next'] as String?,
  );

  final List<TeamEntry> entries;
  final String? next;
}

class TeamStatement {
  const TeamStatement({
    required this.month,
    required this.opening,
    required this.closing,
    required this.totals,
    required this.entries,
  });

  factory TeamStatement.fromJson(Map<String, dynamic> j) => TeamStatement(
    month: '${j['month'] ?? ''}',
    opening: _n(j['opening']),
    closing: _n(j['closing']),
    totals: {
      for (final e in _map(j['totals']).entries)
        e.key: _n(_map(e.value)['amount']),
    },
    entries: [for (final e in _list(j['entries'])) TeamEntry.fromJson(_map(e))],
  );

  final String month;
  final num opening;
  final num closing;

  /// Month totals by ledger type.
  final Map<String, num> totals;
  final List<TeamEntry> entries;
}

class TeamMe {
  const TeamMe({this.staff, this.statement});

  factory TeamMe.fromJson(Map<String, dynamic> j) => TeamMe(
    staff: j['staff'] == null ? null : TeamStaff.fromJson(_map(j['staff'])),
    statement: j['statement'] == null
        ? null
        : TeamStatement.fromJson(_map(j['statement'])),
  );

  final TeamStaff? staff;
  final TeamStatement? statement;
}
