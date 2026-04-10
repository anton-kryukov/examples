import 'package:bloc_example/features/search/domain/model/company.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'search_state.freezed.dart';

@freezed
class SearchState with _$SearchState {
  const factory SearchState.initial() = SearchStateInitial;

  const factory SearchState.inProgress() = SearchStateInProgress;

  const factory SearchState.success({
    @Default(<Company>[]) List<Company> companies,
    Company? selectedCompany,
  }) = SearchStateSuccess;

  const factory SearchState.notFound() = SearchStateNotFound;

  const factory SearchState.failed() = SearchStateFailed;
}
