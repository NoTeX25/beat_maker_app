import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/hacker_theme.dart';
import '../models/track.dart';
import '../models/pattern.dart';
import '../models/note.dart';
import '../providers/project_provider.dart';
import '../providers/audio_provider.dart';

class StepSequencer extends StatefulWidget {
  final Track track;
  final int steps;
  
  const StepSequencer({
    super.key,
    required this.track,
    this.steps = 16,
  });

  @override
  State<StepSequencer> createState() => _StepSequencerState();
}

class _StepSequencerState extends State<StepSequencer> {
  List<bool> _activeSteps = [];
  Pattern? _pattern;
  int _lastTriggeredStep = -1;

  @override
  void initState() {
    super.initState();
    _initializePattern();
  }
  
  void _initializePattern() {
    // Get or create pattern for this track
    if (widget.track.patterns.isEmpty) {
      // Create a default pattern if none exists
      final projectProvider = Provider.of<ProjectProvider>(context, listen: false);
      _pattern = projectProvider.createPattern(
        name: 'Pattern 1',
        lengthInBeats: widget.steps,
      );
      projectProvider.addPatternToTrack(widget.track.id, _pattern!);
    } else {
      _pattern = widget.track.patterns.first;
    }
    
    // Load active steps from pattern notes
    _activeSteps = List.generate(widget.steps, (index) {
      return _pattern!.notes.any((note) => note.startTime.toInt() == index);
    });
  }

  void _toggleStep(int index) {
    setState(() {
      _activeSteps[index] = !_activeSteps[index];
    });
    _savePattern();
  }
  
  void _savePattern() {
    if (_pattern == null) return;
    
    // Convert active steps to notes
    final notes = <Note>[];
    for (int i = 0; i < _activeSteps.length; i++) {
      if (_activeSteps[i]) {
        notes.add(Note(
          pitch: 60, // Middle C as default
          velocity: 100,
          startTime: i.toDouble(),
          duration: 0.25, // Quarter beat duration
        ));
      }
    }
    
    final updatedPattern = _pattern!.copyWith(notes: notes);
    final projectProvider = Provider.of<ProjectProvider>(context, listen: false);
    projectProvider.updatePatternInTrack(widget.track.id, _pattern!.id, updatedPattern);
    _pattern = updatedPattern;
  }
  
  void _triggerSound(AudioProvider audioProvider) {
    // Play sound based on track type and sample availability
    if (widget.track.samplePath != null) {
      // Play the imported sample file
      audioProvider.playSample(
        widget.track.samplePath!,
        volume: widget.track.volume,
      );
    } else {
      // Try to play default asset-based samples based on track type
      String? assetPath;
      
      switch (widget.track.type) {
        case TrackType.drum:
          assetPath = 'assets/sounds/drums/kick.wav';
          break;
        case TrackType.synth:
          assetPath = 'assets/sounds/synths/synth.wav';
          break;
        case TrackType.bass:
          assetPath = 'assets/sounds/bass/bass.wav';
          break;
        default:
          break;
      }
      
      if (assetPath != null) {
        // Note: Asset playback would require using AssetSource instead of DeviceFileSource
        // For now, this provides visual feedback that the sequencer is working
        audioProvider.playAssetSample(assetPath, volume: widget.track.volume);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final audioProvider = Provider.of<AudioProvider>(context);
    
    // Calculate current step based on playback position
    final currentStep = audioProvider.isPlaying 
        ? (audioProvider.currentPosition.toInt() % widget.steps)
        : 0;
    
    // Trigger sound when step is active and playhead reaches it
    if (audioProvider.isPlaying && 
        currentStep != _lastTriggeredStep && 
        currentStep < _activeSteps.length &&
        _activeSteps[currentStep]) {
      _lastTriggeredStep = currentStep;
      _triggerSound(audioProvider);
    }
    
    // Reset last triggered step when not playing or when looping
    if (!audioProvider.isPlaying || currentStep == 0) {
      _lastTriggeredStep = -1;
    }
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Step grid
        Row(
          children: List.generate(widget.steps, (index) {
            final isActive = _activeSteps[index];
            final isCurrent = index == currentStep;
            final isBeat = index % 4 == 0;
            
            return Expanded(
              child: GestureDetector(
                onTap: () => _toggleStep(index),
                child: Container(
                  margin: EdgeInsets.only(
                    right: index < widget.steps - 1 ? 4 : 0,
                  ),
                  height: 60,
                  decoration: BoxDecoration(
                    color: isActive
                        ? HackerTheme.matrixGreen
                        : HackerTheme.terminalGray,
                    border: Border.all(
                      color: isBeat
                          ? HackerTheme.amber
                          : HackerTheme.matrixGreen.withOpacity(0.3),
                      width: isBeat ? 2 : 1,
                    ),
                    boxShadow: isActive
                        ? [
                            BoxShadow(
                              color: HackerTheme.matrixGreen.withOpacity(0.5),
                              blurRadius: 8,
                              spreadRadius: 2,
                            ),
                          ]
                        : null,
                  ),
                  child: Stack(
                    children: [
                      // Step number (visible on beat markers)
                      if (isBeat)
                        Positioned(
                          top: 2,
                          left: 0,
                          right: 0,
                          child: Center(
                            child: Text(
                              '${index + 1}',
                              style: GoogleFonts.firaCode(
                                fontSize: 8,
                                color: isActive
                                    ? HackerTheme.darkBg
                                    : HackerTheme.amber,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      // Active indicator
                      if (isActive)
                        Center(
                          child: Icon(
                            Icons.circle,
                            size: 16,
                            color: HackerTheme.darkBg,
                          ),
                        ),
                      // Playhead indicator
                      if (isCurrent)
                        Positioned(
                          bottom: 0,
                          left: 0,
                          right: 0,
                          child: Container(
                            height: 3,
                            color: HackerTheme.accentRed,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ),
        
        const SizedBox(height: 8),
        
        // Controls
        Row(
          children: [
            Text(
              'STEPS: ${widget.steps}',
              style: GoogleFonts.firaCode(
                fontSize: 10,
                color: HackerTheme.matrixGreen.withOpacity(0.7),
              ),
            ),
            const Spacer(),
            TextButton(
              onPressed: () {
                setState(() {
                  _activeSteps = List.generate(widget.steps, (index) => false);
                });
                _savePattern();
              },
              child: Text(
                'CLEAR',
                style: GoogleFonts.firaCode(
                  fontSize: 10,
                  color: HackerTheme.accentRed,
                ),
              ),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  _activeSteps = List.generate(widget.steps, (index) {
                    return !_activeSteps[index];
                  });
                });
                _savePattern();
              },
              child: Text(
                'INVERT',
                style: GoogleFonts.firaCode(
                  fontSize: 10,
                  color: HackerTheme.amber,
                ),
              ),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  _activeSteps = List.generate(widget.steps, (index) {
                    return index % 4 == 0; // Add on every beat
                  });
                });
                _savePattern();
              },
              child: Text(
                'BEAT',
                style: GoogleFonts.firaCode(
                  fontSize: 10,
                  color: HackerTheme.matrixGreen,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
