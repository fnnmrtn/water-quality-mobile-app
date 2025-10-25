import 'package:equatable/equatable.dart';

abstract class PostcodeLookupEvent extends Equatable {
  const PostcodeLookupEvent();

  @override
  List<Object> get props => [];
}

class PostcodeLookupRequested extends PostcodeLookupEvent {
  final String postcode;

  const PostcodeLookupRequested(this.postcode);

  @override
  List<Object> get props => [postcode];
}
