import 'dart:convert' as convert;

import 'package:json_annotation/json_annotation.dart';

part 'query_dto.g.dart';

@JsonSerializable()
class QueryDto {
  final String query;

  QueryDto({required this.query});

  factory QueryDto.fromBody(String body) =>
      QueryDto.fromJson(convert.jsonDecode(body) as Map<String, dynamic>);

  factory QueryDto.fromJson(Map<String, dynamic> json) =>
      _$QueryDtoFromJson(json);

  Map<String, dynamic> toJson() => _$QueryDtoToJson(this);
}
