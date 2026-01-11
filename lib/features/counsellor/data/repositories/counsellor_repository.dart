import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:counsellor_anna/core/supabase_config.dart';
import 'package:counsellor_anna/features/counsellor/data/models/counsellor_model.dart';

part 'counsellor_repository.g.dart';

class CounsellorRepository {
  final SupabaseClient _client;

  CounsellorRepository(this._client);

  Future<List<CounsellorModel>> getCounsellors({String? query}) async {
    var request = _client.from('counsellors').select();

    if (query != null && query.isNotEmpty) {
      request = request.or('name.ilike.%$query%,specialization.ilike.%$query%');
    }

    final response = await request.order('name');

    return (response as List)
        .map((json) => CounsellorModel.fromJson(json))
        .toList();
  }

  Future<CounsellorModel> getCounsellorById(String id) async {
    final response = await _client
        .from('counsellors')
        .select()
        .eq('id', id)
        .single();

    return CounsellorModel.fromJson(response);
  }

  Future<void> updateCounsellorProfile(CounsellorModel counsellor) async {
    await _client
        .from('counsellors')
        .update(counsellor.toJson())
        .eq('id', counsellor.id);
  }

  Future<void> updateAvailability(
    String id,
    Map<String, dynamic> availability,
  ) async {
    await _client
        .from('counsellors')
        .update({'availability': availability})
        .eq('id', id);
  }
}

@riverpod
CounsellorRepository counsellorRepository(CounsellorRepositoryRef ref) {
  return CounsellorRepository(SupabaseConfig.client);
}
