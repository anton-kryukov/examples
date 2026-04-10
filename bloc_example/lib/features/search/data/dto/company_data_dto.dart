import 'package:bloc_example/features/search/data/dto/company_address_dto.dart';
import 'package:json_annotation/json_annotation.dart';

part 'company_data_dto.g.dart';

@JsonSerializable()
class CompanyDataDto {
  const CompanyDataDto({
    required this.ogrn,
    required this.address,
    required this.inn,
    required this.kpp,
  });

  final String ogrn;
  final String inn;
  final String kpp;

  final CompanyAddressDto address;

  factory CompanyDataDto.fromJson(Map<String, dynamic> json) =>
      _$CompanyDataDtoFromJson(json);

  Map<String, dynamic> toJson() => _$CompanyDataDtoToJson(this);
}
