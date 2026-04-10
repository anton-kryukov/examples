import 'package:bloc_example/features/search/domain/model/company.dart';
import 'package:bloc_example/features/search/domain/repository/i_dadata_repository.dart';
import 'package:bloc_example/features/search/ui/cubit/search_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SearchCubit extends Cubit<SearchState> {
  final IDadataRepository dadataRepository;

  SearchCubit({required this.dadataRepository})
    : super(const SearchState.initial());

  Future<void> searchCompanies({required String inn}) async {
    try {
      emit(const SearchState.inProgress());

      final companies = await dadataRepository.searchByInn(inn: inn);

      if (companies.isEmpty) {
        emit(const SearchState.notFound());
      } else {
        emit(SearchState.success(companies: companies));
      }
    } catch (e) {
      emit(const SearchState.failed());
    }
  }

  Future<void> selectCompany(Company company) async {
    state.maybeMap(
      success: (current) {
        emit(current.copyWith(selectedCompany: company));
      },
      orElse: () {},
    );
  }

  void clearNavigation() {
    state.maybeMap(
      success: (current) {
        emit(current.copyWith(selectedCompany: null));
      },
      orElse: () {},
    );
  }
}
