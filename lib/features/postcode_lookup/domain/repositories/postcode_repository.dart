import 'package:water_quality_mobile/features/postcode_lookup/domain/entities/determinand.dart';

abstract class PostcodeRepository {
  Future<List<Determinand>> getDeterminandsByPostcode(String postcode);
}