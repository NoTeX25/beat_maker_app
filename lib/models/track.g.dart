// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'track.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Track _$TrackFromJson(Map<String, dynamic> json) => Track(
  id: json['id'] as String,
  name: json['name'] as String,
  type: $enumDecode(_$TrackTypeEnumMap, json['type']),
  samplePath: json['samplePath'] as String?,
  volume: (json['volume'] as num?)?.toDouble() ?? 0.8,
  pan: (json['pan'] as num?)?.toDouble() ?? 0.0,
  muted: json['muted'] as bool? ?? false,
  solo: json['solo'] as bool? ?? false,
  patterns:
      (json['patterns'] as List<dynamic>)
          .map((e) => Pattern.fromJson(e as Map<String, dynamic>))
          .toList(),
);

Map<String, dynamic> _$TrackToJson(Track instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'type': _$TrackTypeEnumMap[instance.type]!,
  'samplePath': instance.samplePath,
  'volume': instance.volume,
  'pan': instance.pan,
  'muted': instance.muted,
  'solo': instance.solo,
  'patterns': instance.patterns,
};

const _$TrackTypeEnumMap = {
  TrackType.drum: 'drum',
  TrackType.synth: 'synth',
  TrackType.bass: 'bass',
  TrackType.sample: 'sample',
};
