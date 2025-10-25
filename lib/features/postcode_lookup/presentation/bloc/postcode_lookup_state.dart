import 'package:equatable/equatable.dart';
import 'package:water_quality_mobile/features/postcode_lookup/domain/entities/determinand.dart';

abstract class PostcodeLookupState extends Equatable {
  const PostcodeLookupState();

  @override
  List<Object> get props => [];
}

class PostcodeLookupInitial extends PostcodeLookupState {}

class PostcodeLookupLoading extends PostcodeLookupState {}

class PostcodeLookupSuccess extends PostcodeLookupState {
  final List<Determinand> determinands;

  const PostcodeLookupSuccess(this.determinands);

  @override
  List<Object> get props => [determinands];
}

class PostcodeLookupFailure extends PostcodeLookupState {
  final String message;

  const PostcodeLookupFailure(this.message);

  @override
  List<Object> get props => [message];
}
