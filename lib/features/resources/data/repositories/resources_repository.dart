import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:counsellor_anna/core/supabase_config.dart';
import 'package:counsellor_anna/features/resources/data/models/resource_model.dart';

part 'resources_repository.g.dart';

class ResourcesRepository {
  final SupabaseClient _client;

  ResourcesRepository(this._client);

  Future<List<ResourceModel>> getPublicResources() async {
    final response = await _client
        .from('resources')
        .select()
        .order('created_at', ascending: false);
    return (response as List)
        .map((json) => ResourceModel.fromJson(json))
        .toList();
  }

  Future<List<ResourceModel>> getSharedResources(String counselleeId) async {
    final response = await _client
        .from('shared_resources')
        .select('*, resources(*)')
        .eq('counsellee_id', counselleeId);

    return (response as List)
        .map((json) => ResourceModel.fromJson(json['resources']))
        .toList();
  }
}

@riverpod
ResourcesRepository resourcesRepository(ResourcesRepositoryRef ref) {
  return ResourcesRepository(SupabaseConfig.client);
}
