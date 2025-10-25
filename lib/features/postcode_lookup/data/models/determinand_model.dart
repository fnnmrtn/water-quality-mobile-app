import 'package:json_annotation/json_annotation.dart';
import 'package:water_quality_mobile/features/postcode_lookup/domain/entities/determinand.dart';
part 'determinand_model.g.dart';


@JsonSerializable()
class DeterminandModel {
  final int id;
  @JsonKey(name: 'lsoa_id')
  final int lsoaId;
  @JsonKey(name: 'sample_date')
  final DateTime sampleDate;
  final String determinand;
  final String units;
  final double result;

  DeterminandModel({
    required this.id,
    required this.lsoaId,
    required this.sampleDate,
    required this.determinand,
    required this.units,
    required this.result,
  });

  factory DeterminandModel.fromJson(Map<String, dynamic> json) =>
      _$DeterminandModelFromJson(json);

  Map<String, dynamic> toJson() => _$DeterminandModelToJson(this);

  Determinand toEntity() {
    return Determinand(
      id: id,
      lsoaId: lsoaId,
      sampleDate: sampleDate,
      determinand: determinand,
      units: units,
      result: result,
    );
  }
}
