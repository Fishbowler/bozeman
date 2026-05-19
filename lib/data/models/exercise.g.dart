// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'exercise.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Exercise _$ExerciseFromJson(Map<String, dynamic> json) => _Exercise(
  id: json['id'] as String,
  label: json['label'] as String,
  durationSeconds: (json['durationSeconds'] as num).toInt(),
  parts: (json['parts'] as num?)?.toInt() ?? 1,
);

Map<String, dynamic> _$ExerciseToJson(_Exercise instance) => <String, dynamic>{
  'id': instance.id,
  'label': instance.label,
  'durationSeconds': instance.durationSeconds,
  'parts': instance.parts,
};
