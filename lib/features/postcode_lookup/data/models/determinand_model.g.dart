// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'determinand_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

DeterminandModel _$DeterminandModelFromJson(Map<String, dynamic> json) =>
    DeterminandModel(
      id: (json['id'] as num).toInt(),
      lsoaId: (json['lsoa_id'] as num).toInt(),
      sampleDate: DateTime.parse(json['sample_date'] as String),
      determinand: json['determinand'] as String,
      units: json['units'] as String,
      result: (json['result'] as num).toDouble(),
    );

Map<String, dynamic> _$DeterminandModelToJson(DeterminandModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'lsoa_id': instance.lsoaId,
      'sample_date': instance.sampleDate.toIso8601String(),
      'determinand': instance.determinand,
      'units': instance.units,
      'result': instance.result,
    };
