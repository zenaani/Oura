import 'package:oura/features/search/data/datasources/product_remote_api.dart';
import 'package:oura/features/search/data/models/product_details_model.dart';
import 'package:oura/features/search/data/models/product_model.dart';
import 'package:oura/features/search/domain/entities/product.dart';
import 'package:oura/features/search/domain/entities/product_details.dart';
import 'package:oura/features/search/domain/repositories/i_product_repository.dart';
import 'package:sqflite/sqflite.dart';

class ProductRepositoryImpl implements IProductRepository {
  final ProductRemoteApi remoteApi;
  final Database database;


  ProductRepositoryImpl(this.remoteApi, this.database);
  @override
  Future<List<Product>> getProducts({int skip = 0, int limit = 30}) async {
    try {
      final response = await remoteApi.fetchProducts(skip, limit);
      
      if (response.isSuccessful && response.body != null) {

        final responseModel = ProductResponseModel.fromJson(response.body as Map<String, dynamic>);
        final models = responseModel.products;


        final batch = database.batch();
        for (var model in models) {
          batch.insert(
            'products',
            model.toJson(),
            conflictAlgorithm: ConflictAlgorithm.replace,
          );
        }
        await batch.commit(noResult: true);

        return models.map((model) => model.toEntity()).toList();
      }
    } catch (e) {
      print('Network fetch failed, loading from cache: $e');
    }


    try {
      final localData = await database.query(
        'products',
        limit: limit,
        offset: skip,
      );
      
      if (localData.isNotEmpty) {
        final localModels = localData.map((map) => ProductModel.fromJson(map)).toList();
        return localModels.map((model) => model.toEntity()).toList();
      }
      return [];
    } catch (e) {
      return [];
    }
  }

  @override
  Future<List<Product>> searchProducts(String query) async {
    try {
      final response = await remoteApi.searchProducts(query);
      if(response.isSuccessful && response.body != null) {

        final responseModel = ProductResponseModel.fromJson(response.body as Map<String, dynamic>);
        return responseModel.products.map((model) => model.toEntity()).toList();
      } else {
        return [];
      }
    } catch (e) {
      return [];
    }
  }

  @override
  Future<List<Product>> getProductsByCategory(String category) async {
    try {
      final response = await remoteApi.fetchProductsByCategory(category);

      if (response.isSuccessful && response.body != null) {

        final Map<String, dynamic> bodyData =
            response.body as Map<String, dynamic>;
        final List<dynamic> productsJson =
            bodyData['products'] as List<dynamic>;

        final models = productsJson
            .map((json) => ProductModel.fromJson(json))
            .toList();


        final batch = database.batch();
        for (var model in models) {
          batch.insert(
            'products',
            model.toJson(),
            conflictAlgorithm: ConflictAlgorithm.replace,
          );
        }
        await batch.commit(noResult: true);
      }
    } catch (e) {

    }


    final localData = await database.query(
      'products',
      where: 'category = ?',
      whereArgs: [category],
    );

    final localModels = localData
        .map((map) => ProductModel.fromJson(map))
        .toList();
    return localModels.map((model) => model.toEntity()).toList();
  }

  @override
  Future<ProductDetailsEntity> getProductDetails(int id) async {
    try {
      final response = await remoteApi.fetchProductDetails(id);

      if (response.isSuccessful && response.body != null) {
        final model = ProductDetailsModel.fromJson(
          response.body as Map<String, dynamic>,
        );
        return model.toEntity();
      } else {
        throw Exception('Failed to fetch details: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network error while fetching product details: $e');
    }
  }
}
