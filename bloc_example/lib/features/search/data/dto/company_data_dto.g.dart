// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'company_data_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CompanyDataDto _$CompanyDataDtoFromJson(Map<String, dynamic> json) =>
    CompanyDataDto(
      ogrn: json['ogrn'] as String,
      address: CompanyAddressDto.fromJson(
        json['address'] as Map<String, dynamic>,
      ),
      inn: json['inn'] as String,
      kpp: json['kpp'] as String,
    );

Map<String, dynamic> _$CompanyDataDtoToJson(CompanyDataDto instance) =>
    <String, dynamic>{
      'ogrn': instance.ogrn,
      'inn': instance.inn,
      'kpp': instance.kpp,
      'address': instance.address,
    };
