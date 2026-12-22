/// Digital products: what a buyer gets ([Product.digital], members only).
library;

List<T> _list<T>(Object? value, T Function(Map<String, dynamic>) parse) => [
  for (final item in value is List ? value : const [])
    if (item is Map) parse(Map<String, dynamic>.from(item)),
];

/// A private file. The server owns the list: see `ProductRepository.uploadDigitalFile`.
class DigitalFile {
  const DigitalFile({
    required this.id,
    required this.name,
    required this.size,
    required this.mime,
  });

  final String id;
  final String name;
  final int size;
  final String mime;

  factory DigitalFile.fromJson(Map<String, dynamic> json) => DigitalFile(
    id: json['id'] as String,
    name: json['name'] as String? ?? '',
    size: (json['size'] as num?)?.toInt() ?? 0,
    mime: json['mime'] as String? ?? 'application/octet-stream',
  );
}

class DigitalLink {
  const DigitalLink({required this.id, this.label = '', this.url = ''});

  final String id;
  final String label;
  final String url;

  DigitalLink copyWith({String? label, String? url}) =>
      DigitalLink(id: id, label: label ?? this.label, url: url ?? this.url);

  factory DigitalLink.fromJson(Map<String, dynamic> json) => DigitalLink(
    id: json['id'] as String,
    label: json['label'] as String? ?? '',
    url: json['url'] as String? ?? '',
  );

  Map<String, dynamic> toJson() => {'id': id, 'label': label, 'url': url};
}

class DigitalDelivery {
  const DigitalDelivery({
    this.files = const [],
    this.links = const [],
    this.keys = false,
    this.instructions = '',
  });

  final List<DigitalFile> files;
  final List<DigitalLink> links;

  /// Sells one code from the key pool per unit; the stock is the codes left.
  final bool keys;

  /// Markdown with `{{placeholders}}` ([placeholders]).
  final String instructions;

  static const placeholders = [
    'customer_name',
    'order_number',
    'product',
    'key',
    'download_link',
    'private_link',
    'access_link',
  ];

  DigitalDelivery copyWith({
    List<DigitalFile>? files,
    List<DigitalLink>? links,
    bool? keys,
    String? instructions,
  }) => DigitalDelivery(
    files: files ?? this.files,
    links: links ?? this.links,
    keys: keys ?? this.keys,
    instructions: instructions ?? this.instructions,
  );

  factory DigitalDelivery.fromJson(Map<String, dynamic> json) =>
      DigitalDelivery(
        files: _list(json['files'], DigitalFile.fromJson),
        links: _list(json['links'], DigitalLink.fromJson),
        keys: json['keys'] == true,
        instructions: json['instructions'] as String? ?? '',
      );

  /// The create/update payload: files are left out, the server owns them.
  Map<String, dynamic> toJson() => {
    'links': [for (final link in links) link.toJson()],
    'keys': keys,
    'instructions': instructions,
  };
}

enum ProductKeyState { available, reserved, delivered, revoked }

/// A pool code as members see it: never the code itself.
class ProductKey {
  const ProductKey({
    required this.id,
    required this.state,
    required this.last4,
    required this.createdAt,
    this.orderId,
    this.reservedAt,
    this.deliveredAt,
  });

  final String id;
  final ProductKeyState state;
  final String last4;
  final DateTime createdAt;
  final String? orderId;
  final DateTime? reservedAt;
  final DateTime? deliveredAt;

  factory ProductKey.fromJson(Map<String, dynamic> json) => ProductKey(
    id: json['id'] as String,
    state: ProductKeyState.values.byName(json['state'] as String),
    last4: json['last4'] as String? ?? '',
    createdAt: DateTime.parse(json['createdAt'] as String),
    orderId: json['orderId'] as String?,
    reservedAt: DateTime.tryParse(json['reservedAt'] as String? ?? ''),
    deliveredAt: DateTime.tryParse(json['deliveredAt'] as String? ?? ''),
  );
}

class ProductKeysPage {
  const ProductKeysPage({
    required this.data,
    required this.counts,
    required this.page,
    required this.lastPage,
  });

  final List<ProductKey> data;
  final Map<ProductKeyState, int> counts;
  final int page;
  final int lastPage;

  bool get hasMore => page < lastPage;

  factory ProductKeysPage.fromJson(Map<String, dynamic> json) {
    final meta = json['meta'] as Map? ?? const {};
    final counts = json['counts'] as Map? ?? const {};
    return ProductKeysPage(
      data: _list(json['data'], ProductKey.fromJson),
      counts: {
        for (final state in ProductKeyState.values)
          state: (counts[state.name] as num?)?.toInt() ?? 0,
      },
      page: (meta['currentPage'] as num?)?.toInt() ?? 1,
      lastPage: (meta['lastPage'] as num?)?.toInt() ?? 1,
    );
  }
}

/// What the buyer of an order got (`GET stores/:id/orders/:id/digital`).
class OrderDigitalDelivery {
  const OrderDigitalDelivery({
    this.accessUrl,
    this.revoked = false,
    this.deliveredAt,
    this.items = const [],
  });

  /// The buyer's purchase page; null before the order is delivered.
  final String? accessUrl;
  final bool revoked;
  final DateTime? deliveredAt;
  final List<OrderDigitalItem> items;

  factory OrderDigitalDelivery.fromJson(Map<String, dynamic> json) =>
      OrderDigitalDelivery(
        accessUrl: json['accessUrl'] as String?,
        revoked: json['revoked'] == true,
        deliveredAt: DateTime.tryParse(json['deliveredAt'] as String? ?? ''),
        items: _list(json['items'], OrderDigitalItem.fromJson),
      );
}

class OrderDigitalItem {
  const OrderDigitalItem({
    required this.productId,
    required this.name,
    this.keys = 0,
    this.files = 0,
  });

  final String productId;
  final String name;

  /// How many keys and files the buyer got.
  final int keys;
  final int files;

  factory OrderDigitalItem.fromJson(Map<String, dynamic> json) =>
      OrderDigitalItem(
        productId: json['productId'] as String,
        name: json['name'] as String? ?? '',
        keys: (json['keys'] as num?)?.toInt() ?? 0,
        files: (json['files'] as List?)?.length ?? 0,
      );
}
