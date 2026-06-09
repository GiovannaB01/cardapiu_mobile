import '../../../core/network/api_client.dart';
import '../domain/order_status.dart';
import '../domain/order_summary.dart';

class OrderRepository {
  OrderRepository(this._client);

  final ApiClient _client;

  Future<OrderSummary> createOrder(Map<String, dynamic> request) async {
    final data = await _client.postJson('/pedidos', request);
    if (data is Map) {
      return OrderSummary.fromJson(Map<String, dynamic>.from(data));
    }
    throw ApiClientException('Resposta inesperada ao criar pedido.');
  }

  Future<OrderSummary> fetchOrder(int id) async {
    final data = await _client.getJson('/pedidos/$id');
    if (data is Map) {
      return OrderSummary.fromJson(Map<String, dynamic>.from(data));
    }
    throw ApiClientException('Pedido nao encontrado.');
  }

  Future<OrderSummary> updateStatus(int id, OrderStatus status) async {
    final data = await _client.patchJson('/pedidos/$id/status', {
      'status': status.apiValue,
    });
    if (data is Map) {
      return OrderSummary.fromJson(Map<String, dynamic>.from(data));
    }
    return fetchOrder(id);
  }
}
