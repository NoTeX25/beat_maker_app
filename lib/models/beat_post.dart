import 'package:json_annotation/json_annotation.dart';

part 'beat_post.g.dart';

@JsonSerializable()
class BeatPost {
  final String id;
  final String userId;
  final String username;
  final String title;
  final String? description;
  final String audioUrl;
  final String? waveformUrl;
  final double bpm;
  final int duration; // Duration in seconds
  final int likeCount;
  final int commentCount;
  final int playCount;
  final DateTime createdAt;
  final List<String> tags;
  
  BeatPost({
    required this.id,
    required this.userId,
    required this.username,
    required this.title,
    this.description,
    required this.audioUrl,
    this.waveformUrl,
    required this.bpm,
    required this.duration,
    this.likeCount = 0,
    this.commentCount = 0,
    this.playCount = 0,
    required this.createdAt,
    this.tags = const [],
  });
  
  factory BeatPost.fromJson(Map<String, dynamic> json) => _$BeatPostFromJson(json);
  Map<String, dynamic> toJson() => _$BeatPostToJson(this);
  
  BeatPost copyWith({
    String? id,
    String? userId,
    String? username,
    String? title,
    String? description,
    String? audioUrl,
    String? waveformUrl,
    double? bpm,
    int? duration,
    int? likeCount,
    int? commentCount,
    int? playCount,
    DateTime? createdAt,
    List<String>? tags,
  }) {
    return BeatPost(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      username: username ?? this.username,
      title: title ?? this.title,
      description: description ?? this.description,
      audioUrl: audioUrl ?? this.audioUrl,
      waveformUrl: waveformUrl ?? this.waveformUrl,
      bpm: bpm ?? this.bpm,
      duration: duration ?? this.duration,
      likeCount: likeCount ?? this.likeCount,
      commentCount: commentCount ?? this.commentCount,
      playCount: playCount ?? this.playCount,
      createdAt: createdAt ?? this.createdAt,
      tags: tags ?? this.tags,
    );
  }
}
