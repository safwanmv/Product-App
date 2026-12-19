import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:share_plus/share_plus.dart';

import '../../../../core/di/injection.dart';
import '../../domain/entities/product.dart';
import '../bloc/product_detail_cubit.dart';

class ProductDetailPage extends StatelessWidget {
  final int productId;

  const ProductDetailPage({super.key, required this.productId});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<ProductDetailCubit>()..loadProduct(productId),
      child: _ProductDetailView(productId: productId),
    );
  }
}

class _ProductDetailView extends StatelessWidget {
  final int productId;

  const _ProductDetailView({required this.productId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Details'),
        actions: [
          BlocBuilder<ProductDetailCubit, ProductDetailState>(
            builder: (context, state) {
              if (state is ProductDetailLoaded) {
                return IconButton(
                  icon: const Icon(Icons.share),
                  onPressed: () {
                    SharePlus.instance.share(
                      ShareParams(
                        text:
                            'Check out ${state.product.title}: myapp://product/${state.product.id}',
                      ),
                    );
                  },
                );
              }
              return const SizedBox.shrink();
            },
          ),
        ],
      ),
      body: BlocBuilder<ProductDetailCubit, ProductDetailState>(
        builder: (context, state) {
          return switch (state) {
            ProductDetailInitial() ||
            ProductDetailLoading() =>
              const Center(child: CircularProgressIndicator()),
            ProductDetailNotFound() => Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.search_off, size: 64),
                      const SizedBox(height: 16),
                      const Text(
                        'Product not found in local storage.',
                        textAlign: TextAlign.center,
                        style: TextStyle(fontSize: 16),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed: () => context.go('/'),
                        child: const Text('Go to Products'),
                      ),
                    ],
                  ),
                ),
              ),
            ProductDetailError(:final message) =>
              Center(child: Text(message)),
            ProductDetailLoaded(:final product) =>
              _ProductDetailBody(product: product),
          };
        },
      ),
    );
  }
}

class _ProductDetailBody extends StatelessWidget {
  final Product product;

  const _ProductDetailBody({required this.product});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final imageUrl =
        product.images.isNotEmpty ? product.images.first : product.thumbnail;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              imageUrl,
              height: 240,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => const SizedBox(
                height: 240,
                child: Center(child: Icon(Icons.image_not_supported, size: 48)),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(product.title, style: theme.textTheme.headlineSmall),
          const SizedBox(height: 4),
          if (product.brand != null)
            Text('Brand: ${product.brand}', style: theme.textTheme.bodyMedium),
          const SizedBox(height: 8),
          Row(
            children: [
              Text(
                '\$${product.price.toStringAsFixed(2)}',
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: theme.colorScheme.primary,
                ),
              ),
              const SizedBox(width: 12),
              Chip(label: Text('★ ${product.rating.toStringAsFixed(1)}')),
              const SizedBox(width: 8),
              Chip(label: Text('Stock: ${product.stock}')),
            ],
          ),
          const SizedBox(height: 16),
          Text(product.description, style: theme.textTheme.bodyLarge),
          if (product.tags.isNotEmpty) ...[
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              children:
                  product.tags.map((tag) => Chip(label: Text(tag))).toList(),
            ),
          ],
          if (product.reviews.isNotEmpty) ...[
            const SizedBox(height: 24),
            Text('Reviews', style: theme.textTheme.titleMedium),
            const SizedBox(height: 8),
            ...product.reviews.map(
              (r) => Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  title: Text('${r.reviewerName} • ★ ${r.rating}'),
                  subtitle: Text(r.comment),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

