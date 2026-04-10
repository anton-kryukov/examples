import 'package:bloc_example/features/search/data/dto/company_dto.dart';

class Company {
  final String name;
  final String ogrn;
  final String address;
  final String kpp;
  final String inn;

  Company({
    required this.name,
    required this.ogrn,
    required this.address,
    required this.kpp,
    required this.inn,
  });

  static Company fromDto(CompanyDto dto) => Company(
    name: dto.value,
    ogrn: dto.data.ogrn,
    address: dto.data.address.value,
    kpp: dto.data.kpp,
    inn: dto.data.inn,
  );
}
