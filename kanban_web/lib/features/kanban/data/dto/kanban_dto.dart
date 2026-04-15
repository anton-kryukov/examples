// ignore_for_file: non_constant_identifier_names

import 'package:json_annotation/json_annotation.dart';

part 'kanban_dto.g.dart';

@JsonSerializable()
class IndicatorsResultDto {
  const IndicatorsResultDto({required this.MESSAGES, required this.DATA});

  final MesaagesDto MESSAGES;
  final DataDto DATA;

  factory IndicatorsResultDto.fromJson(Map<String, dynamic> json) =>
      _$IndicatorsResultDtoFromJson(json);

  Map<String, dynamic> toJson() => _$IndicatorsResultDtoToJson(this);
}

@JsonSerializable()
class DataDto {
  const DataDto({
    required this.page,
    required this.pages_count,
    required this.rows_count,
    required this.rows_total_count,
    required this.rows,
  });

  final int page;
  final int pages_count;
  final int rows_count;
  final int rows_total_count;
  final List<RowDto> rows;

  factory DataDto.fromJson(Map<String, dynamic> json) =>
      _$DataDtoFromJson(json);

  Map<String, dynamic> toJson() => _$DataDtoToJson(this);
}

@JsonSerializable()
class RowDto {
  const RowDto({
    required this.name,
    required this.indicator_to_mo_id,
    required this.parent_id,
    required this.order,
  });

  final String name;
  final int indicator_to_mo_id;
  final int parent_id;
  final int order;

  factory RowDto.fromJson(Map<String, dynamic> json) => _$RowDtoFromJson(json);

  Map<String, dynamic> toJson() => _$RowDtoToJson(this);
}

@JsonSerializable()
class MesaagesDto {
  const MesaagesDto({
    required this.error,
    required this.warning,
    required this.info,
  });

  final String? error;
  final String? warning;
  final String? info;

  factory MesaagesDto.fromJson(Map<String, dynamic> json) =>
      _$MesaagesDtoFromJson(json);

  Map<String, dynamic> toJson() => _$MesaagesDtoToJson(this);
}

@JsonSerializable()
class SaveIndicatorFieldResultDto {
  const SaveIndicatorFieldResultDto({required this.MESSAGES});

  final MesaagesDto MESSAGES;

  factory SaveIndicatorFieldResultDto.fromJson(Map<String, dynamic> json) =>
      _$SaveIndicatorFieldResultDtoFromJson(json);

  Map<String, dynamic> toJson() => _$SaveIndicatorFieldResultDtoToJson(this);
}
