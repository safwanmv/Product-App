import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';

import '../../features/products/presentation/pages/product_detail_page.dart';
import '../../features/products/presentation/pages/product_list_page.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  redirect: (context, state) {
    final uri = state.uri;
    if (uri.scheme == 'myapp' && uri.host == 'product') {
      return '/product${uri.path}';
    }
    return null;
  },
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const ProductListPage(),
    ),
    GoRoute(
      path: '/product/:id',
      builder: (context, state) {
        final id = int.tryParse(state.pathParameters['id'] ?? '') ?? -1;
        return ProductDetailPage(
          key: ValueKey(id),
          productId: id,
        );
      },
    ),
  ],
);

