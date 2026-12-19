import 'package:get_it/get_it.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../features/products/data/datasources/product_local_data_source.dart';
import '../../features/products/data/datasources/product_remote_data_source.dart';
import '../../features/products/data/repositories/product_repository_impl.dart';
import '../../features/products/domain/repositories/product_repository.dart';
import '../../features/products/domain/usecases/fetch_products.dart';
import '../../features/products/domain/usecases/get_local_product_by_id.dart';
import '../../features/products/domain/usecases/watch_products.dart';
import '../../features/products/presentation/bloc/product_detail_cubit.dart';
import '../../features/products/presentation/bloc/product_list_bloc.dart';
import '../network/dio_client.dart';

final sl = GetIt.instance;

Future<void> initDependencies() async {
  await Hive.initFlutter();
  final productsBox = await Hive.openBox<String>('products_box');

  sl.registerLazySingleton<Box<String>>(() => productsBox);
  sl.registerLazySingleton<DioClient>(() => DioClient());

  // Data sources
  sl.registerLazySingleton<ProductRemoteDataSource>(
    () => Productremoteimplementation(sl<DioClient>()),
  );
  sl.registerLazySingleton<ProductLocalDataSource>(
    () => ProductLocalDataSourceImpl(sl<Box<String>>()),
  );

  // Repository
  sl.registerLazySingleton<ProductRepository>(
    () => ProductRepositoryImpl(
      remoteDataSource: sl<ProductRemoteDataSource>(),
      localDataSource: sl<ProductLocalDataSource>(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => WatchProducts(sl<ProductRepository>()));
  sl.registerLazySingleton(() => FetchProducts(sl<ProductRepository>()));
  sl.registerLazySingleton(() => GetLocalProductById(sl<ProductRepository>()));

  // BLoCs
  sl.registerFactory(
    () => ProductListBloc(
      watchProducts: sl<WatchProducts>(),
      fetchProducts: sl<FetchProducts>(),
    ),
  );
  sl.registerFactory(() => ProductDetailCubit(sl<GetLocalProductById>()));
}
