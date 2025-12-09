// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'beat_post.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BeatPost _$BeatPostFromJson(Map<String, dynamic> json) => BeatPost(
  id: json['id'] as String,
  userId: json['userId'] as String,
  username: json['username'] as String,
  title: json['title'] as String,
  description: json['description'] as String?,
  audioUrl: json['audioUrl'] as String,
  waveformUrl: json['waveformUrl'] as String?,
  bpm: (json['bpm'] as num).toDouble(),
  duration: (json['duration'] as num).toInt(),
  likeCount: (json['likeCount'] as num?)?.toInt() ?? 0,
  commentCount: (json['commentCount'] as num?)?.toInt() ?? 0,
  playCount: (json['playCount'] as num?)?.toInt() ?? 0,
  createdAt: DateTime.parse(json['createdAt'] as String),
  tags:
      (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
);

Map<String, dynamic> _$BeatPostToJson(BeatPost instance) => <String, dynamic>{
  'id': instance.id,
  'userId': instance.userId,
  'username': instance.username,
  'title': instance.title,
  'description': instance.description,
  'audioUrl': instance.audioUrl,
  'waveformUrl': instance.waveformUrl,
  'bpm': instance.bpm,
  'duration': instance.duration,
  'likeCount': instance.likeCount,
  'commentCount': instance.commentCount,
  'playCount': instance.playCount,
  'createdAt': instance.createdAt.toIso8601String(),
  'tags': instance.tags,
};
