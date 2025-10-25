import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:water_quality_mobile/features/postcode_lookup/data/models/determinand_model.dart';

class PostcodeRemoteDataSource {
  final SupabaseClient client;

  PostcodeRemoteDataSource(this.client);

  Future<List<DeterminandModel>> getDeterminandsByPostcode(String postcode) async {

    final formats = [
      postcode,
      postcode.toUpperCase(),
      postcode.replaceAll(' ', ''), 
      postcode.replaceAll(' ', '').toUpperCase(),
      _addSpaceToPostcode(postcode), 
      _addDoubleSpaceToPostcode(postcode), 
    ];

    Map<String, dynamic>? postcodeData;
    
    for (final format in formats) {
      try {
        postcodeData = await client
            .from('postcodes')
            .select('lsoa_id')
            .eq('postcode', format)
            .maybeSingle();
        
        if (postcodeData != null) {
          break;
        }
      } catch (e) {
        continue;
      }
    }

    if (postcodeData == null) {
      try {
        final similarPostcodes = await client
            .from('postcodes')
            .select('postcode')
            .ilike('postcode', '%${postcode.substring(0, 2)}%')
            .limit(10);
      } catch (e) {
      }
      
      throw Exception('Postcode "$postcode" not found. Tried formats: ${formats.join(', ')}');
    }

    print('Looking up postcode: $postcodeData');
    
    final lsoaId = postcodeData['lsoa_id'] as int;
    print('Resolved LSOA: $lsoaId');

    final response = await client
        .from('determinands')
        .select()
        .eq('lsoa_id', lsoaId);

        print('Determinands count for $lsoaId: ${response.length}');

    final determinands = (response as List)
        .cast<Map<String, dynamic>>()
        .map((Map<String, dynamic> e) => DeterminandModel.fromJson(e))
        .toList();
    
    return determinands;
  }

  String _addSpaceToPostcode(String postcode) {
    final cleaned = postcode.replaceAll(' ', '').toUpperCase();
    if (cleaned.length >= 4) {
      return '${cleaned.substring(0, 3)} ${cleaned.substring(3)}';
    }
    return cleaned;
  }

  String _addDoubleSpaceToPostcode(String postcode) {
    final cleaned = postcode.replaceAll(' ', '').toUpperCase();
    if (cleaned.length >= 4) {
      return '${cleaned.substring(0, 2)}  ${cleaned.substring(2)}';
    }
    return cleaned;
  }

  Future<List<String>> getSamplePostcodes({int limit = 10}) async {
    try {
      final response = await client
          .from('postcodes')
          .select('postcode')
          .limit(limit);
      
      return (response as List)
          .cast<Map<String, dynamic>>()
          .map((e) => e['postcode'] as String)
          .toList();
    } catch (e) {
      return [];
    }
  }
}
