// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pattern.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Pattern _$PatternFromJson(Map<String, dynamic> json) => Pattern(
  id: json['id'] as String,
  name: json['name'] as String,
  lengthInBeats: (json['lengthInBeats'] as num).toInt(),
  notes:
      (json['notes'] as List<dynamic>)
          .map((e) => Note.fromJson(e as Map<String, dynamic>))
          .toList(),
);

Map<String, dynamic> _$PatternToJson(Pattern instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'lengthInBeats': instance.lengthInBeats,
  'notes': instance.notes,
};
