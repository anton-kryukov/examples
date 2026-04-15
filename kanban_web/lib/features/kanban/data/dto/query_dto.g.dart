// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'query_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

QueryDto _$QueryDtoFromJson(Map<String, dynamic> json) => QueryDto(
  period_start: json['period_start'] as String,
  period_end: json['period_end'] as String,
  period_key: json['period_key'] as String,
  requested_mo_id: (json['requested_mo_id'] as num).toInt(),
  behaviour_key: json['behaviour_key'] as String,
  with_result: json['with_result'] as String,
  response_fields: json['response_fields'] as String,
  auth_user_id: (json['auth_user_id'] as num).toInt(),
);

Map<String, dynamic> _$QueryDtoToJson(QueryDto instance) => <String, dynamic>{
  'period_start': instance.period_start,
  'period_end': instance.period_end,
  'period_key': instance.period_key,
  'requested_mo_id': instance.requested_mo_id,
  'behaviour_key': instance.behaviour_key,
  'with_result': instance.with_result,
  'response_fields': instance.response_fields,
  'auth_user_id': instance.auth_user_id,
};

SaveFieldQueryDto _$SaveFieldQueryDtoFromJson(Map<String, dynamic> json) =>
    SaveFieldQueryDto(
      period_start: json['period_start'] as String,
      period_end: json['period_end'] as String,
      period_key: json['period_key'] as String,
      indicator_to_mo_id: (json['indicator_to_mo_id'] as num).toInt(),
      field_name: json['field_name'] as String,
      field_value: json['field_value'] as String,
      auth_user_id: (json['auth_user_id'] as num).toInt(),
    );

Map<String, dynamic> _$SaveFieldQueryDtoToJson(SaveFieldQueryDto instance) =>
    <String, dynamic>{
      'period_start': instance.period_start,
      'period_end': instance.period_end,
      'period_key': instance.period_key,
      'indicator_to_mo_id': instance.indicator_to_mo_id,
      'field_name': instance.field_name,
      'field_value': instance.field_value,
      'auth_user_id': instance.auth_user_id,
    };
