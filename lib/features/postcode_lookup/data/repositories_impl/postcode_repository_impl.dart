import 'package:water_quality_mobile/features/postcode_lookup/domain/entities/determinand.dart';
import 'package:water_quality_mobile/features/postcode_lookup/domain/repositories/postcode_repository.dart';
import 'package:water_quality_mobile/features/postcode_lookup/data/datasources/postcode_remote_data_source.dart';

class PostcodeRepositoryImpl implements PostcodeRepository {

  PostcodeRepositoryImpl(this.remoteDataSource);
  
  final PostcodeRemoteDataSource remoteDataSource;

  @override
  Future<List<Determinand>> getDeterminandsByPostcode(String postcode) async {
    try {
      final determinandModels = await remoteDataSource.getDeterminandsByPostcode(postcode);
      return determinandModels.map((model) => model.toEntity()).toList();
    } catch (e) {
      throw Exception('Failed to fetch water quality data for postcode $postcode: ${e.toString()}');
    }
  }
}
