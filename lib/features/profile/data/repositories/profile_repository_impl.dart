import 'dart:convert';
import 'package:oura/core/secure_storage/secure_storage_helper.dart';
import 'package:sqflite/sqflite.dart';
import '../../domain/repositories/i_profile_repository.dart';
import '../../domain/entities/profile_entity.dart';
import '../datasources/profile_remote_api.dart';
import '../models/profile_model.dart';

class ProfileRepositoryImpl implements IProfileRepository {
  final ProfileRemoteApi remoteApi;
  final SecureStorageHelper secureStorage;
  final Database database;

  ProfileRepositoryImpl(this.remoteApi, this.secureStorage, this.database);

  @override
  Future<ProfileEntity> getProfile() async {
    try {
      final token = await secureStorage.getAccessToken();

      if (token == null || token.isEmpty) {
        throw Exception('No authentication token found. Please log in again.');
      }

      final response = await remoteApi.fetchProfile();
      if (response.isSuccessful && response.body != null) {
        final profileJson = response.body as Map<String, dynamic>;
        final model = ProfileModel.fromJson(profileJson);

        await database.insert(
          'profile_cache',
          {
            'id': model.id,
            'profile_data': jsonEncode(profileJson),
          },
          conflictAlgorithm: ConflictAlgorithm.replace,
        );

        return model.toEntity();
      } else {
        throw Exception('Failed to load profile. Status: ${response.statusCode}');
      }
    } catch (e) {
      print('Network fetch failed, attempting to load from cache: $e');

      try {
        final localData = await database.query('profile_cache', limit: 1);
        if (localData.isNotEmpty) {
          final profileJson = jsonDecode(localData.first['profile_data'] as String) as Map<String, dynamic>;
          final model = ProfileModel.fromJson(profileJson);
          return model.toEntity();
        }
      } catch (cacheError) {
        print('Cache load failed: $cacheError');
      }

      throw Exception('Network error while fetching profile: $e');
    }
  }
}