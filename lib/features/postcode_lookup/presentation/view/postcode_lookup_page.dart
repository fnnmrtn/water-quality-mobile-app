import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:water_quality_mobile/features/postcode_lookup/presentation/bloc/postcode_lookup_bloc.dart';
import 'package:water_quality_mobile/features/postcode_lookup/presentation/widgets/postcode_input.dart';

class PostcodePage extends StatelessWidget {
  const PostcodePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Water Quality Lookup')),
      body: BlocProvider(
        create: (context) => GetIt.instance<PostcodeLookupBloc>(),
        child: const Padding(
          padding: EdgeInsets.all(16.0),
          child: PostcodeInput(),
        ),
      ),
    );
  }
}
