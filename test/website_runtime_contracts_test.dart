import 'package:feeef/stores/models/store.dart';
import 'package:test/test.dart';

void main() {
  // The storefront host comes from GET /configs (`storefrontDomain`, 402bd1a); feeef.store until
  // the config says otherwise.
  test('public URL is the storefront host unless the store has a domain', () {
    Store shop([Map<String, dynamic>? domain]) => Store.fromJson({
      'id': 'shop',
      'userId': 'owner',
      'name': 'Shop',
      'slug': 'shop',
      'domain': domain,
      'createdAt': '2026-10-18T00:00:00Z',
      'updatedAt': '2026-10-18T00:00:00Z',
    });
    expect(shop().getPublicUrl(), 'https://shop.feeef.store');
    expect(shop({'name': 'shop.example.test'}).getPublicUrl(), 'https://shop.example.test');
  });
}
