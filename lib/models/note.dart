import 'package:json_annotation/json_annotation.dart';

part 'note.g.dart';

@JsonSerializable()
class Note {
  final int pitch; // MIDI note number (0-127)
  final int velocity; // Note velocity (0-127)
  final double startTime; // Start time in beats
  final double duration; // Duration in beats
  
  Note({
    required this.pitch,
    required this.velocity,
    required this.startTime,
    required this.duration,
  });
  
  factory Note.fromJson(Map<String, dynamic> json) => _$NoteFromJson(json);
  Map<String, dynamic> toJson() => _$NoteToJson(this);
  
  Note copyWith({
    int? pitch,
    int? velocity,
    double? startTime,
    double? duration,
  }) {
    return Note(
      pitch: pitch ?? this.pitch,
      velocity: velocity ?? this.velocity,
      startTime: startTime ?? this.startTime,
      duration: duration ?? this.duration,
    );
  }
}
