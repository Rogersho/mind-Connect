import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:counsellor_anna/features/counsellor/data/models/counsellor_model.dart';
import 'package:counsellor_anna/features/counsellor/data/repositories/counsellor_repository.dart';
import 'package:counsellor_anna/features/resources/data/models/resource_model.dart';
import 'package:counsellor_anna/features/resources/data/repositories/resources_repository.dart';

part 'home_providers.g.dart';

final searchQueryProvider = StateProvider<String>((ref) => '');
final selectedTabProvider = StateProvider<int>((ref) => 0);

@riverpod
Future<List<CounsellorModel>> featuredCounsellors(
  FeaturedCounsellorsRef ref,
) async {
  final repository = ref.watch(counsellorRepositoryProvider);
  return await repository.getCounsellors();
}

@riverpod
Future<List<CounsellorModel>> searchableCounsellors(
  SearchableCounsellorsRef ref, {
  String? query,
}) async {
  final repository = ref.watch(counsellorRepositoryProvider);
  return await repository.getCounsellors(query: query);
}

@riverpod
Future<List<ResourceModel>> publicResources(PublicResourcesRef ref) async {
  final repository = ref.watch(resourcesRepositoryProvider);
  return await repository.getPublicResources();
}
