import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:water_quality_mobile/features/postcode_lookup/domain/usecases/get_determinand_by_postocde.dart';
import 'package:water_quality_mobile/features/postcode_lookup/presentation/bloc/postcode_lookup_event.dart';
import 'package:water_quality_mobile/features/postcode_lookup/presentation/bloc/postcode_lookup_state.dart';

class PostcodeLookupBloc extends Bloc<PostcodeLookupEvent, PostcodeLookupState> {
  final GetDeterminandByPostcode getDeterminandByPostcode;

  PostcodeLookupBloc(this.getDeterminandByPostcode) : super(PostcodeLookupInitial()) {
    on<PostcodeLookupRequested>(_onPostcodeLookupRequested);
  }

  Future<void> _onPostcodeLookupRequested(
    PostcodeLookupRequested event,
    Emitter<PostcodeLookupState> emit,
  ) async {
    emit(PostcodeLookupLoading());
    try {
      final determinands = await getDeterminandByPostcode(event.postcode);
      if (determinands.isEmpty) {
        emit(PostcodeLookupFailure('No water quality data found for postcode ${event.postcode}'));
      } else {
        emit(PostcodeLookupSuccess(determinands));
      }
    } catch (e) {
      final errorMessage = e.toString();
      if (errorMessage.contains('Postcode not found')) {
        emit(PostcodeLookupFailure('Postcode "${event.postcode}" not found. Please check the postcode and try again.\n\nTip: Try a different postcode or check the console logs for debugging information.'));
      } else {
        emit(PostcodeLookupFailure('Failed to fetch water quality data: ${errorMessage.replaceAll('Exception: ', '')}'));
      }
    }
  }
}
