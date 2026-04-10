import 'package:bloc_example/features/details/ui/cubit/details_state.dart';
import 'package:bloc_example/features/search/domain/model/company.dart';

import 'package:bloc_example/features/search/domain/repository/i_dadata_repository.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

class DetailsCubit extends Cubit<DetailsState> {
  final IDadataRepository dadataRepository;

  DetailsCubit({required this.dadataRepository})
    : super(DetailsState.initial());

  Future<void> init({required String companyId, Company? company}) async {
    if (company != null) {
      emit(DetailsState.success(company: company));
      return;
    }

    await loadCompany(companyId: companyId);
  }

  Future<void> loadCompany({required String companyId}) async {
    try {
      emit(const DetailsState.inProgress());

      final companyIdParts = companyId.split(':');
      final inn = companyIdParts.first;
      final kpp = companyIdParts.length > 1 ? companyIdParts[1] : null;

      List<Company> companies;

      if (kpp != null) {
        //получаем конкретный филиал организации
        companies = await dadataRepository.searchWithKpp(inn: inn, kpp: kpp);
      } else {
        //получаем все возможные филиалы
        companies = await dadataRepository.searchByInn(inn: inn);
      }

      if (companies.isEmpty) {
        emit(const DetailsState.notFound());
      } else {
        final company = kpp == null
            ? companies.first
            : companies.where((company) => company.kpp == kpp).firstOrNull;

        if (company == null) {
          emit(const DetailsState.notFound());
          return;
        }

        emit(DetailsState.success(company: company));
      }
    } catch (e) {
      emit(const DetailsState.failed());
    }
  }
}
