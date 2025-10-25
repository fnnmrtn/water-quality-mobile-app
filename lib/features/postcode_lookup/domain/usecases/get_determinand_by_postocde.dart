import 'package:water_quality_mobile/features/postcode_lookup/domain/entities/determinand.dart';
import 'package:water_quality_mobile/features/postcode_lookup/domain/repositories/postcode_repository.dart';

class GetDeterminandByPostcode {
  
  GetDeterminandByPostcode(this.repository);

  final PostcodeRepository repository;

  Future<List<Determinand>> call(String postcode) {
    return repository.getDeterminandsByPostcode(postcode);
  }
}
