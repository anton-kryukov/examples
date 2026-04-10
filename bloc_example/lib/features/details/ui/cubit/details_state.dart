import 'package:bloc_example/features/search/domain/model/company.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'details_state.freezed.dart';

@freezed
class DetailsState with _$DetailsState {
  const factory DetailsState.initial() = DetailsStateInitial;

  const factory DetailsState.inProgress() = DetailsStateInProgress;

  factory DetailsState.success({required Company company}) =
      DetailsStateSuccess;

  const factory DetailsState.notFound() = DetailsStateNotFound;

  const factory DetailsState.failed() = DetailsStateFailed;
}
