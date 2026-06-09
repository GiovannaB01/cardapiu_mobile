import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../app/providers.dart';
import '../../../shared/widgets/async_button.dart';
import 'order_tracking_page.dart';

class OrderLookupPage extends ConsumerStatefulWidget {
  const OrderLookupPage({super.key});

  @override
  ConsumerState<OrderLookupPage> createState() => _OrderLookupPageState();
}

class _OrderLookupPageState extends ConsumerState<OrderLookupPage> {
  final _orderId = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _orderId.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Acompanhar pedido')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _orderId,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Numero do pedido',
              prefixIcon: Icon(Icons.receipt_long_outlined),
            ),
          ),
          const SizedBox(height: 12),
          AsyncButton(
            label: 'Buscar pedido',
            icon: Icons.search,
            isBusy: _isLoading,
            onPressed: _lookup,
          ),
        ],
      ),
    );
  }

  Future<void> _lookup() async {
    final id = int.tryParse(_orderId.text.trim());
    if (id == null) return;
    setState(() => _isLoading = true);

    try {
      final order = await ref.read(orderRepositoryProvider).fetchOrder(id);
      if (!mounted) return;
      await Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => OrderTrackingPage(orderId: id, initialOrder: order),
        ),
      );
    } catch (exception) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(exception.toString())));
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }
}
