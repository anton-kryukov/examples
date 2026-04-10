import 'package:bloc_example/features/search/domain/model/company.dart';
import 'package:bloc_example/features/search/domain/repository/i_dadata_repository.dart';

class FakeDadataRepository implements IDadataRepository {
  final Map<String, List<Company>> searchByInnResults = <String, List<Company>>{};
  final Map<(String, String), List<Company>> searchWithKppResults =
      <(String, String), List<Company>>{};
  final List<String> searchByInnRequests = <String>[];
  final List<(String, String)> searchWithKppRequests = <(String, String)>[];

  @override
  Future<List<Company>> searchByInn({required String inn}) async {
    searchByInnRequests.add(inn);
    return searchByInnResults[inn] ?? const [];
  }

  @override
  Future<List<Company>> searchWithKpp({
    required String inn,
    required String kpp,
  }) async {
    searchWithKppRequests.add((inn, kpp));
    return searchWithKppResults[(inn, kpp)] ?? const [];
  }
}
