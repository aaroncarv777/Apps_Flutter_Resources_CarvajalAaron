// Codelab: In-app purchases (demo simplificado de los 3 tipos)
import 'package:flutter/material.dart';
void main() => runApp(const MaterialApp(home: ShopPage()));
class ShopPage extends StatefulWidget {
  const ShopPage({super.key});
  @override
  State<ShopPage> createState() => _ShopPageState();
}
class _ShopPageState extends State<ShopPage> {
  int dashes = 0;
  bool noAds = false;
  bool subscribed = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dash Store — $dashes 🐦')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Card(child: ListTile(
          title: const Text('🐦 10 Dashes (consumible)'),
          subtitle: const Text('\$0.99 — se puede comprar varias veces'),
          trailing: const Icon(Icons.add_shopping_cart),
          onTap: () => setState(() => dashes += 10),
        )),
        Card(child: ListTile(
          title: const Text('🚫 Quitar Ads (no consumible)'),
          subtitle: Text(noAds ? 'Comprado ✓' : '\$2.99 — una sola vez'),
          enabled: !noAds,
          onTap: () => setState(() => noAds = true),
        )),
        Card(child: ListTile(
          title: const Text('⭐ Pro Subscription (mensual)'),
          subtitle: Text(subscribed ? 'Activo ✓' : '\$4.99/mes'),
          enabled: !subscribed,
          onTap: () => setState(() => subscribed = true),
        )),
      ]),
    );
  }
}
