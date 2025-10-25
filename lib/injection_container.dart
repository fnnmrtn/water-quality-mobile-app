import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:water_quality_mobile/features/postcode_lookup/domain/repositories/postcode_repository.dart';
import 'package:water_quality_mobile/features/postcode_lookup/presentation/bloc/postcode_lookup_bloc.dart';
import 'package:water_quality_mobile/features/postcode_lookup/data/datasources/postcode_remote_data_source.dart';
import 'package:water_quality_mobile/features/postcode_lookup/data/repositories_impl/postcode_repository_impl.dart';
import 'package:water_quality_mobile/features/postcode_lookup/domain/usecases/get_determinand_by_postocde.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // External
  sl..registerLazySingleton<http.Client>(() => http.Client())
  
  // Data sources
  ..registerLazySingleton<PostcodeRemoteDataSource>(
    () => PostcodeRemoteDataSource(Supabase.instance.client),
  )
  
  // Repositories
  ..registerLazySingleton<PostcodeRepository>(
    () => PostcodeRepositoryImpl(sl()),
  )
  
  // Use cases
  ..registerLazySingleton<GetDeterminandByPostcode>(
    () => GetDeterminandByPostcode(sl()),
  )
  
  // Bloc
  ..registerFactory<PostcodeLookupBloc>(() => PostcodeLookupBloc(sl()));
}