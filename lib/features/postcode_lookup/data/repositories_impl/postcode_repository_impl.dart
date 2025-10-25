import 'package:water_quality_mobile/features/postcode_lookup/data/datasources/postcode_remote_data_source.dart';
import 'package:water_quality_mobile/features/postcode_lookup/data/models/determinand_model.dart';
import 'package:water_quality_mobile/features/postcode_lookup/domain/entities/determinand.dart';
import 'package:water_quality_mobile/features/postcode_lookup/domain/repositories/postcode_repository.dart';

class PostcodeRepositoryImpl implements PostcodeRepository {
  final PostcodeRemoteDataSource remoteDataSource;

  PostcodeRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<Determinand>> getDeterminandsByPostcode(String postcode) async {
    try {
      final determinandModels = await remoteDataSource.getDeterminandsByPostcode(postcode);

      final latestDeterminandMap = <String, DeterminandModel>{};

      for (final model in determinandModels) {
        final key = model.determinand;

        if (!latestDeterminandMap.containsKey(key) ||
            model.sampleDate.isAfter(latestDeterminandMap[key]!.sampleDate)) {
          latestDeterminandMap[key] = model;
        }
      }

      final latestDeterminands = latestDeterminandMap.values
          .map<Determinand>((model) => model.toEntity())
          .toList();

      return latestDeterminands;
    } catch (e) {
      throw Exception(
        'Failed to fetch water quality data for postcode $postcode: ${e.toString()}',
      );
    }
  }
}