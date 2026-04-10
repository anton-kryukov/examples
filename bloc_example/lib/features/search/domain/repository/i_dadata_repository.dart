import 'package:bloc_example/features/search/domain/model/company.dart';

abstract class IDadataRepository {
  Future<List<Company>> searchByInn({required String inn});

  Future<List<Company>> searchWithKpp({
    required String inn,
    required String kpp,
  });
}
