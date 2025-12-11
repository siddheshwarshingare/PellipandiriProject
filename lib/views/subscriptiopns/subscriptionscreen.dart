import 'package:flutter/material.dart';
import 'package:pellipandiri/services/inapppurchaseservice.dart';

class SubscriptionsScreen extends StatefulWidget {
  const SubscriptionsScreen({super.key});

  @override
  State<SubscriptionsScreen> createState() => _SubscriptionsScreenState();
}

class _SubscriptionsScreenState extends State<SubscriptionsScreen> {
  final _inAppPurchaseService = NativeInAppPurchaseService();
  List<Map<String, dynamic>> products = [];

  @override
  void initState() {
    super.initState();
    _fetchProducts();
  }

  Future<void> _fetchProducts() async {
    try {
      products = await _inAppPurchaseService.fetchProducts([
        'net.eenadu.pellipandiri.pp_3m',
        'net.eenadu.pellipandiri.6months',
      ]);
      setState(() {});
    } catch (e) {
      debugPrint('Error fetching products: $e');
    }
  }

  Future<void> _purchaseProduct(String productId) async {
    try {
      await _inAppPurchaseService.purchaseProduct(productId);
      debugPrint('Product purchased successfully');
    } catch (e) {
      debugPrint('Error purchasing product: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Subscriptions')),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final product = products[index];
          return ListTile(
            title: Text(product['title']),
            subtitle: Text(product['description']),
            trailing: TextButton(
              onPressed: () => _purchaseProduct(product['id']),
              child: Text('Buy ${product['price']}'),
            ),
          );
        },
      ),
    );
  }
}
