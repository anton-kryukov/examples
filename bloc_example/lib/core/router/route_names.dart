abstract final class AppRoutes {
  static const companies = '/companies';
  static const companyDetails = '/companies/:id';

  static String companyDetailsLocation(String id) => '/companies/$id';
}
