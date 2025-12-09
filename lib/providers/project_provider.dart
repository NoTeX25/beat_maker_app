import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';
import '../models/project.dart';
import '../models/track.dart';
import '../models/pattern.dart';

class ProjectProvider with ChangeNotifier {
  Project? _currentProject;
  List<Project> _projects = [];
  
  Project? get currentProject => _currentProject;
  List<Project> get projects => _projects;
  
  final _uuid = const Uuid();
  
  void createNewProject(String name) {
    final now = DateTime.now();
    final project = Project(
      id: _uuid.v4(),
      name: name,
      bpm: 120.0,
      tracks: [],
      createdAt: now,
      updatedAt: now,
    );
    
    _currentProject = project;
    _projects.add(project);
    notifyListeners();
  }
  
  void loadProject(Project project) {
    _currentProject = project;
    notifyListeners();
  }
  
  void updateProjectBpm(double bpm) {
    if (_currentProject == null) return;
    
    _currentProject = _currentProject!.copyWith(
      bpm: bpm,
      updatedAt: DateTime.now(),
    );
    _updateProjectInList();
    notifyListeners();
  }
  
  void addTrack(Track track) {
    if (_currentProject == null) return;
    
    final tracks = List<Track>.from(_currentProject!.tracks);
    tracks.add(track);
    
    _currentProject = _currentProject!.copyWith(
      tracks: tracks,
      updatedAt: DateTime.now(),
    );
    _updateProjectInList();
    notifyListeners();
  }
  
  void updateTrack(String trackId, Track updatedTrack) {
    if (_currentProject == null) return;
    
    final tracks = _currentProject!.tracks.map((track) {
      return track.id == trackId ? updatedTrack : track;
    }).toList();
    
    _currentProject = _currentProject!.copyWith(
      tracks: tracks,
      updatedAt: DateTime.now(),
    );
    _updateProjectInList();
    notifyListeners();
  }
  
  void removeTrack(String trackId) {
    if (_currentProject == null) return;
    
    final tracks = _currentProject!.tracks.where((track) => track.id != trackId).toList();
    
    _currentProject = _currentProject!.copyWith(
      tracks: tracks,
      updatedAt: DateTime.now(),
    );
    _updateProjectInList();
    notifyListeners();
  }
  
  void _updateProjectInList() {
    if (_currentProject == null) return;
    
    final index = _projects.indexWhere((p) => p.id == _currentProject!.id);
    if (index != -1) {
      _projects[index] = _currentProject!;
    }
  }
  
  Track createTrack({
    required String name,
    required TrackType type,
    String? samplePath,
  }) {
    return Track(
      id: _uuid.v4(),
      name: name,
      type: type,
      samplePath: samplePath,
      patterns: [],
    );
  }
  
  Pattern createPattern({
    required String name,
    int lengthInBeats = 16,
  }) {
    return Pattern(
      id: _uuid.v4(),
      name: name,
      lengthInBeats: lengthInBeats,
      notes: [],
    );
  }
  
  void addPatternToTrack(String trackId, Pattern pattern) {
    if (_currentProject == null) return;
    
    final tracks = _currentProject!.tracks.map((track) {
      if (track.id == trackId) {
        final patterns = List<Pattern>.from(track.patterns);
        patterns.add(pattern);
        return track.copyWith(patterns: patterns);
      }
      return track;
    }).toList();
    
    _currentProject = _currentProject!.copyWith(
      tracks: tracks,
      updatedAt: DateTime.now(),
    );
    _updateProjectInList();
    notifyListeners();
  }
  
  void updatePatternInTrack(String trackId, String patternId, Pattern updatedPattern) {
    if (_currentProject == null) return;
    
    final tracks = _currentProject!.tracks.map((track) {
      if (track.id == trackId) {
        final patterns = track.patterns.map((pattern) {
          return pattern.id == patternId ? updatedPattern : pattern;
        }).toList();
        return track.copyWith(patterns: patterns);
      }
      return track;
    }).toList();
    
    _currentProject = _currentProject!.copyWith(
      tracks: tracks,
      updatedAt: DateTime.now(),
    );
    _updateProjectInList();
    notifyListeners();
  }
  
  void removePatternFromTrack(String trackId, String patternId) {
    if (_currentProject == null) return;
    
    final tracks = _currentProject!.tracks.map((track) {
      if (track.id == trackId) {
        final patterns = track.patterns.where((pattern) => pattern.id != patternId).toList();
        return track.copyWith(patterns: patterns);
      }
      return track;
    }).toList();
    
    _currentProject = _currentProject!.copyWith(
      tracks: tracks,
      updatedAt: DateTime.now(),
    );
    _updateProjectInList();
    notifyListeners();
  }
}
