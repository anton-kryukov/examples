// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'kanban_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

IndicatorsResultDto _$IndicatorsResultDtoFromJson(Map<String, dynamic> json) =>
    IndicatorsResultDto(
      MESSAGES: MesaagesDto.fromJson(json['MESSAGES'] as Map<String, dynamic>),
      DATA: DataDto.fromJson(json['DATA'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$IndicatorsResultDtoToJson(
  IndicatorsResultDto instance,
) => <String, dynamic>{'MESSAGES': instance.MESSAGES, 'DATA': instance.DATA};

DataDto _$DataDtoFromJson(Map<String, dynamic> json) => DataDto(
  page: (json['page'] as num).toInt(),
  pages_count: (json['pages_count'] as num).toInt(),
  rows_count: (json['rows_count'] as num).toInt(),
  rows_total_count: (json['rows_total_count'] as num).toInt(),
  rows: (json['rows'] as List<dynamic>)
      .map((e) => RowDto.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$DataDtoToJson(DataDto instance) => <String, dynamic>{
  'page': instance.page,
  'pages_count': instance.pages_count,
  'rows_count': instance.rows_count,
  'rows_total_count': instance.rows_total_count,
  'rows': instance.rows,
};

RowDto _$RowDtoFromJson(Map<String, dynamic> json) => RowDto(
  name: json['name'] as String,
  indicator_to_mo_id: (json['indicator_to_mo_id'] as num).toInt(),
  parent_id: (json['parent_id'] as num).toInt(),
  order: (json['order'] as num).toInt(),
);

Map<String, dynamic> _$RowDtoToJson(RowDto instance) => <String, dynamic>{
  'name': instance.name,
  'indicator_to_mo_id': instance.indicator_to_mo_id,
  'parent_id': instance.parent_id,
  'order': instance.order,
};

MesaagesDto _$MesaagesDtoFromJson(Map<String, dynamic> json) => MesaagesDto(
  error: json['error'] as String?,
  warning: json['warning'] as String?,
  info: json['info'] as String?,
);

Map<String, dynamic> _$MesaagesDtoToJson(MesaagesDto instance) =>
    <String, dynamic>{
      'error': instance.error,
      'warning': instance.warning,
      'info': instance.info,
    };

SaveIndicatorFieldResultDto _$SaveIndicatorFieldResultDtoFromJson(
  Map<String, dynamic> json,
) => SaveIndicatorFieldResultDto(
  MESSAGES: MesaagesDto.fromJson(json['MESSAGES'] as Map<String, dynamic>),
);

Map<String, dynamic> _$SaveIndicatorFieldResultDtoToJson(
  SaveIndicatorFieldResultDto instance,
) => <String, dynamic>{'MESSAGES': instance.MESSAGES};
