import 'package:json_annotation/json_annotation.dart';
import 'pattern.dart';

part 'track.g.dart';

enum TrackType { drum, synth, bass, sample }

@JsonSerializable()
class Track {
  final String id;
  final String name;
  final TrackType type;
  final String? samplePath; // Path to audio sample file
  final double volume; // 0.0 to 1.0
  final double pan; // -1.0 (left) to 1.0 (right)
  final bool muted;
  final bool solo;
  final List<Pattern> patterns;
  
  Track({
    required this.id,
    required this.name,
    required this.type,
    this.samplePath,
    this.volume = 0.8,
    this.pan = 0.0,
    this.muted = false,
    this.solo = false,
    required this.patterns,
  });
  
  factory Track.fromJson(Map<String, dynamic> json) => _$TrackFromJson(json);
  Map<String, dynamic> toJson() => _$TrackToJson(this);
  
  Track copyWith({
    String? id,
    String? name,
    TrackType? type,
    String? samplePath,
    double? volume,
    double? pan,
    bool? muted,
    bool? solo,
    List<Pattern>? patterns,
  }) {
    return Track(
      id: id ?? this.id,
      name: name ?? this.name,
      type: type ?? this.type,
      samplePath: samplePath ?? this.samplePath,
      volume: volume ?? this.volume,
      pan: pan ?? this.pan,
      muted: muted ?? this.muted,
      solo: solo ?? this.solo,
      patterns: patterns ?? this.patterns,
    );
  }
}
