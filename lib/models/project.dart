import 'package:json_annotation/json_annotation.dart';
import 'track.dart';

part 'project.g.dart';

@JsonSerializable()
class Project {
  final String id;
  final String name;
  final double bpm;
  final int timeSignatureNumerator;
  final int timeSignatureDenominator;
  final List<Track> tracks;
  final DateTime createdAt;
  final DateTime updatedAt;
  
  Project({
    required this.id,
    required this.name,
    this.bpm = 120.0,
    this.timeSignatureNumerator = 4,
    this.timeSignatureDenominator = 4,
    required this.tracks,
    required this.createdAt,
    required this.updatedAt,
  });
  
  factory Project.fromJson(Map<String, dynamic> json) => _$ProjectFromJson(json);
  Map<String, dynamic> toJson() => _$ProjectToJson(this);
  
  Project copyWith({
    String? id,
    String? name,
    double? bpm,
    int? timeSignatureNumerator,
    int? timeSignatureDenominator,
    List<Track>? tracks,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Project(
      id: id ?? this.id,
      name: name ?? this.name,
      bpm: bpm ?? this.bpm,
      timeSignatureNumerator: timeSignatureNumerator ?? this.timeSignatureNumerator,
      timeSignatureDenominator: timeSignatureDenominator ?? this.timeSignatureDenominator,
      tracks: tracks ?? this.tracks,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
