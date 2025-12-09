// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'project.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Project _$ProjectFromJson(Map<String, dynamic> json) => Project(
  id: json['id'] as String,
  name: json['name'] as String,
  bpm: (json['bpm'] as num?)?.toDouble() ?? 120.0,
  timeSignatureNumerator:
      (json['timeSignatureNumerator'] as num?)?.toInt() ?? 4,
  timeSignatureDenominator:
      (json['timeSignatureDenominator'] as num?)?.toInt() ?? 4,
  tracks:
      (json['tracks'] as List<dynamic>)
          .map((e) => Track.fromJson(e as Map<String, dynamic>))
          .toList(),
  createdAt: DateTime.parse(json['createdAt'] as String),
  updatedAt: DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$ProjectToJson(Project instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'bpm': instance.bpm,
  'timeSignatureNumerator': instance.timeSignatureNumerator,
  'timeSignatureDenominator': instance.timeSignatureDenominator,
  'tracks': instance.tracks,
  'createdAt': instance.createdAt.toIso8601String(),
  'updatedAt': instance.updatedAt.toIso8601String(),
};
