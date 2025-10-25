import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:water_quality_mobile/features/postcode_lookup/presentation/bloc/postcode_lookup_bloc.dart';
import 'package:water_quality_mobile/features/postcode_lookup/presentation/bloc/postcode_lookup_event.dart';
import 'package:water_quality_mobile/features/postcode_lookup/presentation/bloc/postcode_lookup_state.dart';

class PostcodeInput extends StatefulWidget {
  const PostcodeInput({super.key});

  @override
  State<PostcodeInput> createState() => _PostcodeInputState();
}

class _PostcodeInputState extends State<PostcodeInput> {
  final _controller = TextEditingController();

 String _formatPostcode(String input) {
  String cleaned = input.replaceAll(' ', '').toUpperCase();

  if (cleaned.length > 7) {
    cleaned = cleaned.substring(0, 7);
  }
  
  if (cleaned.length >= 5) {

    final outwardCode = cleaned.substring(0, cleaned.length - 3);
    final inwardCode = cleaned.substring(cleaned.length - 3);
    
    return '$outwardCode $inwardCode';
  }
  
  return cleaned;
}

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PostcodeLookupBloc, PostcodeLookupState>(
      builder: (context, state) {
        return Column(
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                hintText: 'Enter postcode (e.g., B6 4LL, SW1A 1AA)',
                border: OutlineInputBorder(),
              ),
              textCapitalization: TextCapitalization.characters,
              onChanged: (value) {
                final formatted = _formatPostcode(value);
                if (formatted != value) {
                  _controller.value = _controller.value.copyWith(
                    text: formatted,
                    selection: TextSelection.collapsed(offset: formatted.length),
                  );
                }
              },
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: state is PostcodeLookupLoading
                  ? null
                  : () {
                      final cleanedPostcode = _controller.text.replaceAll(' ', '');
                      context.read<PostcodeLookupBloc>().add(
                            PostcodeLookupRequested(cleanedPostcode),
                          );
                    },
              child: state is PostcodeLookupLoading
                  ? const CircularProgressIndicator()
                  : const Text('Lookup Water Quality'),
            ),
            const SizedBox(height: 16),
            if (state is PostcodeLookupSuccess)
              Expanded(
                child: ListView.builder(
                  itemCount: state.determinands.length,
                  itemBuilder: (context, index) {
                    final determinand = state.determinands[index];
                    return Card(
                      child: ListTile(
                        title: Text(determinand.determinand),
                        subtitle: Text('${determinand.result} ${determinand.units}'),
                      ),
                    );
                  },
                ),
              ),
            if (state is PostcodeLookupFailure)
              Text(
                'Error: ${state.message}',
                style: const TextStyle(color: Colors.red),
              ),
          ],
        );
      },
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
