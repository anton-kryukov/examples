// ignore_for_file: non_constant_identifier_names

import 'dart:convert' as convert;

import 'package:json_annotation/json_annotation.dart';

part 'query_dto.g.dart';

@JsonSerializable()
class QueryDto {
  final String period_start;
  final String period_end;
  final String period_key;
  final int requested_mo_id;
  final String behaviour_key;
  final String with_result;
  final String response_fields;
  final int auth_user_id;

  QueryDto({
    required this.period_start,
    required this.period_end,
    required this.period_key,
    required this.requested_mo_id,
    required this.behaviour_key,
    required this.with_result,
    required this.response_fields,
    required this.auth_user_id,
  });

  factory QueryDto.fromBody(String body) =>
      QueryDto.fromJson(convert.jsonDecode(body) as Map<String, dynamic>);

  factory QueryDto.fromJson(Map<String, dynamic> json) =>
      _$QueryDtoFromJson(json);

  Map<String, dynamic> toJson() => _$QueryDtoToJson(this);
}

@JsonSerializable()
class SaveFieldQueryDto {
  final String period_start;
  final String period_end;
  final String period_key;
  final int indicator_to_mo_id;
  final String field_name;
  final String field_value;
  final int auth_user_id;

  SaveFieldQueryDto({
    required this.period_start,
    required this.period_end,
    required this.period_key,
    required this.indicator_to_mo_id,
    required this.field_name,
    required this.field_value,
    required this.auth_user_id,
  });

  factory SaveFieldQueryDto.fromBody(String body) => SaveFieldQueryDto.fromJson(
    convert.jsonDecode(body) as Map<String, dynamic>,
  );

  factory SaveFieldQueryDto.fromJson(Map<String, dynamic> json) =>
      _$SaveFieldQueryDtoFromJson(json);

  Map<String, dynamic> toJson() => _$SaveFieldQueryDtoToJson(this);
}
