import 'package:json_annotation/json_annotation.dart';
import 'note.dart';

part 'pattern.g.dart';

@JsonSerializable()
class Pattern {
  final String id;
  final String name;
  final int lengthInBeats;
  final List<Note> notes;
  
  Pattern({
    required this.id,
    required this.name,
    required this.lengthInBeats,
    required this.notes,
  });
  
  factory Pattern.fromJson(Map<String, dynamic> json) => _$PatternFromJson(json);
  Map<String, dynamic> toJson() => _$PatternToJson(this);
  
  Pattern copyWith({
    String? id,
    String? name,
    int? lengthInBeats,
    List<Note>? notes,
  }) {
    return Pattern(
      id: id ?? this.id,
      name: name ?? this.name,
      lengthInBeats: lengthInBeats ?? this.lengthInBeats,
      notes: notes ?? this.notes,
    );
  }
}
