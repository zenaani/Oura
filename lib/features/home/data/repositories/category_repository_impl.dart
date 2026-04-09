import 'package:sqflite/sqflite.dart';
import '../../domain/entities/category.dart';
import '../../domain/repositories/i_category_repository.dart';
import '../datasources/category_remote_api.dart';
import '../models/category_model.dart';

class CategoryRepositoryImpl implements ICategoryRepository {
  final CategoryRemoteApi remoteApi;
  final Database database;

  CategoryRepositoryImpl(this.remoteApi, this.database);

  @override
  Future<List<Category>> getCategories() async {
    try {
      final response = await remoteApi.fetchCategories();

      if (response.isSuccessful && response.body != null) {
        final List<dynamic> bodyData = response.body as List<dynamic>;
        final models = bodyData.map((json) => CategoryModel.fromJson(json)).toList();

        final batch = database.batch();
        for (var model in models) {
          batch.insert(
            'categories',
            model.toJson(),
            conflictAlgorithm: ConflictAlgorithm.replace,
          );
        }
        await batch.commit(noResult: true);
      }
    } catch (e) {

    }

    final localData = await database.query('categories');
    final localModels = localData.map((map) => CategoryModel.fromJson(map)).toList();

    return localModels.map((model) => model.toEntity()).toList();
  }
}