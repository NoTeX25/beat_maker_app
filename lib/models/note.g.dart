// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'note.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Note _$NoteFromJson(Map<String, dynamic> json) => Note(
  pitch: (json['pitch'] as num).toInt(),
  velocity: (json['velocity'] as num).toInt(),
  startTime: (json['startTime'] as num).toDouble(),
  duration: (json['duration'] as num).toDouble(),
);

Map<String, dynamic> _$NoteToJson(Note instance) => <String, dynamic>{
  'pitch': instance.pitch,
  'velocity': instance.velocity,
  'startTime': instance.startTime,
  'duration': instance.duration,
};
