import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../core/config/app_config.dart';
import '../core/network/api_client.dart';
import '../features/auth/application/session_controller.dart';
import '../features/auth/data/auth_repository.dart';
import '../features/deliverer/data/deliverer_repository.dart';
import '../features/menu/application/cart_controller.dart';
import '../features/menu/application/catalog_controller.dart';
import '../features/menu/data/menu_repository.dart';
import '../features/orders/data/order_repository.dart';
import '../features/tracking/application/tracking_controller.dart';
import '../features/tracking/data/location_publisher.dart';
import '../features/tracking/data/tracking_repository.dart';

final apiClientProvider = Provider<ApiClient>((ref) {
  final client = ApiClient(AppConfig.apiBaseUrl);
  ref.onDispose(client.close);
  return client;
});

final authRepositoryProvider = Provider<AuthRepository>(
  (ref) => AuthRepository(ref.read(apiClientProvider)),
);

final sessionControllerProvider = ChangeNotifierProvider<SessionController>(
  (ref) => SessionController(
    ref.read(authRepositoryProvider),
    ref.read(apiClientProvider),
  ),
);

final menuRepositoryProvider = Provider<MenuRepository>(
  (ref) => MenuRepository(ref.read(apiClientProvider)),
);

final catalogControllerProvider = ChangeNotifierProvider<CatalogController>(
  (ref) => CatalogController(ref.read(menuRepositoryProvider)),
);

final cartControllerProvider = ChangeNotifierProvider<CartController>(
  (ref) => CartController(),
);

final orderRepositoryProvider = Provider<OrderRepository>(
  (ref) => OrderRepository(ref.read(apiClientProvider)),
);

final trackingRepositoryProvider = Provider<TrackingRepository>(
  (ref) => TrackingRepository(),
);

final locationPublisherProvider = Provider<LocationPublisher>(
  (ref) => LocationPublisher(ref.read(trackingRepositoryProvider)),
);

final trackingControllerProvider = ChangeNotifierProvider<TrackingController>(
  (ref) => TrackingController(
    ref.read(trackingRepositoryProvider),
    ref.read(locationPublisherProvider),
  ),
);

final delivererRepositoryProvider = Provider<DelivererRepository>(
  (ref) => DelivererRepository(ref.read(apiClientProvider)),
);
