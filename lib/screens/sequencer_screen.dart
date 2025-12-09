import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:file_picker/file_picker.dart';
import '../theme/hacker_theme.dart';
import '../widgets/crt_overlay.dart';
import '../widgets/terminal_button.dart';
import '../providers/project_provider.dart';
import '../providers/audio_provider.dart';
import '../widgets/step_sequencer.dart';
import '../models/track.dart';
import 'export_screen.dart';

class SequencerScreen extends StatefulWidget {
  const SequencerScreen({super.key});

  @override
  State<SequencerScreen> createState() => _SequencerScreenState();
}

class _SequencerScreenState extends State<SequencerScreen> {
  @override
  Widget build(BuildContext context) {
    final projectProvider = Provider.of<ProjectProvider>(context);
    final audioProvider = Provider.of<AudioProvider>(context);
    final project = projectProvider.currentProject;
    
    // Sync audio provider BPM with project BPM
    if (project != null && audioProvider.bpm != project.bpm) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        audioProvider.setBpm(project.bpm);
      });
    }
    
    if (project == null) {
      return Scaffold(
        body: Center(
          child: Text(
            'NO PROJECT LOADED',
            style: GoogleFonts.vt323(
              fontSize: 32,
              color: HackerTheme.matrixGreen,
            ),
          ),
        ),
      );
    }

    return CRTOverlay(
      child: Scaffold(
        appBar: AppBar(
          title: Row(
            children: [
              Text(
                '> ${project.name.toUpperCase()}',
                style: GoogleFonts.vt323(fontSize: 24),
              ),
              const SizedBox(width: 16),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  border: Border.all(color: HackerTheme.amber, width: 2),
                ),
                child: Text(
                  '${project.bpm.toInt()} BPM',
                  style: GoogleFonts.firaCode(
                    fontSize: 14,
                    color: HackerTheme.amber,
                  ),
                ),
              ),
            ],
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.save),
              tooltip: 'Save Project',
              onPressed: () {
                // TODO: Implement save functionality
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      '> PROJECT SAVED',
                      style: GoogleFonts.firaCode(color: HackerTheme.matrixGreen),
                    ),
                    backgroundColor: HackerTheme.deepPurple,
                  ),
                );
              },
            ),
            IconButton(
              icon: const Icon(Icons.share),
              tooltip: 'Export & Share',
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ExportScreen(),
                  ),
                );
              },
            ),
          ],
        ),
        body: Column(
          children: [
            // Transport Controls
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: HackerTheme.deepPurple,
                border: Border(
                  bottom: BorderSide(color: HackerTheme.matrixGreen, width: 2),
                ),
              ),
              child: Row(
                children: [
                  _buildTransportButton(
                    audioProvider.isPlaying ? Icons.pause : Icons.play_arrow,
                    audioProvider.isPlaying ? 'PAUSE' : 'PLAY',
                    () {
                      if (audioProvider.isPlaying) {
                        audioProvider.pause();
                      } else {
                        audioProvider.play();
                      }
                    },
                  ),
                  const SizedBox(width: 8),
                  _buildTransportButton(
                    Icons.stop,
                    'STOP',
                    () => audioProvider.stop(),
                  ),
                  const SizedBox(width: 8),
                  _buildTransportButton(
                    Icons.fiber_manual_record,
                    'REC',
                    () {
                      if (audioProvider.isRecording) {
                        audioProvider.stopRecording();
                      } else {
                        audioProvider.startRecording();
                      }
                    },
                    color: audioProvider.isRecording ? HackerTheme.accentRed : null,
                  ),
                  const SizedBox(width: 24),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'BPM',
                          style: GoogleFonts.firaCode(
                            fontSize: 12,
                            color: HackerTheme.matrixGreen,
                          ),
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: Slider(
                                value: project.bpm,
                                min: 60,
                                max: 200,
                                divisions: 140,
                                onChanged: (value) {
                                  projectProvider.updateProjectBpm(value);
                                },
                              ),
                            ),
                            const SizedBox(width: 8),
                            SizedBox(
                              width: 50,
                              child: Text(
                                '${project.bpm.toInt()}',
                                style: GoogleFonts.firaCode(
                                  fontSize: 16,
                                  color: HackerTheme.amber,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'MASTER',
                        style: GoogleFonts.firaCode(
                          fontSize: 12,
                          color: HackerTheme.matrixGreen,
                        ),
                      ),
                      SizedBox(
                        width: 100,
                        child: Slider(
                          value: audioProvider.masterVolume,
                          min: 0,
                          max: 1,
                          onChanged: (value) {
                            audioProvider.setMasterVolume(value);
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            
            // Main Content Area
            Expanded(
              child: project.tracks.isEmpty
                  ? _buildEmptyState(context, projectProvider)
                  : ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: project.tracks.length,
                      itemBuilder: (context, index) {
                        final track = project.tracks[index];
                        return Card(
                          margin: const EdgeInsets.only(bottom: 16),
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      track.name.toUpperCase(),
                                      style: GoogleFonts.firaCode(
                                        fontSize: 16,
                                        color: HackerTheme.matrixGreen,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 6,
                                        vertical: 2,
                                      ),
                                      decoration: BoxDecoration(
                                        border: Border.all(
                                          color: HackerTheme.amber,
                                          width: 1,
                                        ),
                                      ),
                                      child: Text(
                                        track.type.name.toUpperCase(),
                                        style: GoogleFonts.firaCode(
                                          fontSize: 10,
                                          color: HackerTheme.amber,
                                        ),
                                      ),
                                    ),
                                    const Spacer(),
                                    IconButton(
                                      icon: Icon(
                                        track.solo ? Icons.star : Icons.star_border,
                                        color: track.solo
                                            ? HackerTheme.amber
                                            : HackerTheme.matrixGreen,
                                      ),
                                      tooltip: 'Solo',
                                      onPressed: () {
                                        projectProvider.updateTrack(
                                          track.id,
                                          track.copyWith(solo: !track.solo),
                                        );
                                      },
                                    ),
                                    IconButton(
                                      icon: Icon(
                                        track.muted ? Icons.volume_off : Icons.volume_up,
                                        color: track.muted
                                            ? HackerTheme.accentRed
                                            : HackerTheme.matrixGreen,
                                      ),
                                      tooltip: 'Mute',
                                      onPressed: () {
                                        projectProvider.updateTrack(
                                          track.id,
                                          track.copyWith(muted: !track.muted),
                                        );
                                      },
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 12),
                                
                                // Volume and Pan controls
                                Row(
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'VOL: ${(track.volume * 100).toInt()}%',
                                            style: GoogleFonts.firaCode(
                                              fontSize: 10,
                                              color: HackerTheme.matrixGreen,
                                            ),
                                          ),
                                          Slider(
                                            value: track.volume,
                                            min: 0,
                                            max: 1,
                                            onChanged: (value) {
                                              projectProvider.updateTrack(
                                                track.id,
                                                track.copyWith(volume: value),
                                              );
                                            },
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'PAN: ${track.pan < 0 ? "L" : track.pan > 0 ? "R" : "C"} ${(track.pan.abs() * 100).toInt()}',
                                            style: GoogleFonts.firaCode(
                                              fontSize: 10,
                                              color: HackerTheme.matrixGreen,
                                            ),
                                          ),
                                          Slider(
                                            value: track.pan,
                                            min: -1,
                                            max: 1,
                                            onChanged: (value) {
                                              projectProvider.updateTrack(
                                                track.id,
                                                track.copyWith(pan: value),
                                              );
                                            },
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                
                                StepSequencer(track: track),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () => _showAddTrackDialog(context, projectProvider),
          backgroundColor: HackerTheme.matrixGreen,
          icon: const Icon(Icons.add, color: HackerTheme.darkBg),
          label: Text(
            'ADD TRACK',
            style: GoogleFonts.firaCode(
              color: HackerTheme.darkBg,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTransportButton(IconData icon, String label, VoidCallback onPressed, {Color? color}) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: color ?? HackerTheme.matrixGreen, width: 2),
            color: color?.withOpacity(0.2),
          ),
          child: IconButton(
            icon: Icon(icon, color: color ?? HackerTheme.matrixGreen),
            onPressed: onPressed,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: GoogleFonts.firaCode(
            fontSize: 10,
            color: color ?? HackerTheme.matrixGreen,
          ),
        ),
      ],
    );
  }

  Widget _buildEmptyState(BuildContext context, ProjectProvider projectProvider) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.music_note,
            size: 64,
            color: HackerTheme.matrixGreen.withOpacity(0.5),
          ),
          const SizedBox(height: 16),
          Text(
            '> NO TRACKS LOADED',
            style: GoogleFonts.vt323(
              fontSize: 32,
              color: HackerTheme.matrixGreen,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Add your first track to start making beats',
            style: GoogleFonts.firaCode(
              fontSize: 14,
              color: HackerTheme.matrixGreen.withOpacity(0.7),
            ),
          ),
          const SizedBox(height: 24),
          TerminalButton(
            label: '+ ADD TRACK',
            icon: Icons.add,
            onPressed: () => _showAddTrackDialog(context, projectProvider),
          ),
        ],
      ),
    );
  }

  void _showAddTrackDialog(BuildContext context, ProjectProvider projectProvider) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        backgroundColor: HackerTheme.deepPurple,
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            border: Border.all(color: HackerTheme.matrixGreen, width: 2),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '> SELECT TRACK TYPE',
                style: GoogleFonts.vt323(
                  fontSize: 28,
                  color: HackerTheme.matrixGreen,
                ),
              ),
              const SizedBox(height: 24),
              _buildTrackTypeOption('DRUM', 'Kick, Snare, Hi-Hat, etc.', () {
                final track = projectProvider.createTrack(
                  name: 'Drums',
                  type: TrackType.drum,
                );
                projectProvider.addTrack(track);
                Navigator.pop(context);
              }),
              const SizedBox(height: 12),
              _buildTrackTypeOption('SYNTH', 'Lead, Pad, Pluck, etc.', () {
                final track = projectProvider.createTrack(
                  name: 'Synth',
                  type: TrackType.synth,
                );
                projectProvider.addTrack(track);
                Navigator.pop(context);
              }),
              const SizedBox(height: 12),
              _buildTrackTypeOption('BASS', '808, Sub Bass, etc.', () {
                final track = projectProvider.createTrack(
                  name: 'Bass',
                  type: TrackType.bass,
                );
                projectProvider.addTrack(track);
                Navigator.pop(context);
              }),
              const SizedBox(height: 12),
              _buildTrackTypeOption('SAMPLE', 'Import your own audio', () async {
                Navigator.pop(context);
                await _importSample(context, projectProvider);
              }),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _importSample(BuildContext context, ProjectProvider projectProvider) async {
    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['mp3', 'wav', 'ogg', 'flac', 'm4a'],
        allowMultiple: false,
      );

      if (result != null && result.files.single.path != null) {
        final filePath = result.files.single.path!;
        final fileName = result.files.single.name;
        
        // Create a sample track with the imported file
        final track = projectProvider.createTrack(
          name: fileName.replaceAll(RegExp(r'\.[^.]+$'), ''), // Remove extension
          type: TrackType.sample,
          samplePath: filePath,
        );
        
        projectProvider.addTrack(track);
        
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                '> SAMPLE IMPORTED: $fileName',
                style: GoogleFonts.firaCode(color: HackerTheme.matrixGreen),
              ),
              backgroundColor: HackerTheme.deepPurple,
            ),
          );
        }
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              '> ERROR: Failed to import sample',
              style: GoogleFonts.firaCode(color: HackerTheme.accentRed),
            ),
            backgroundColor: HackerTheme.deepPurple,
          ),
        );
      }
    }
  }
  
  Widget _buildTrackTypeOption(String type, String description, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          border: Border.all(color: HackerTheme.matrixGreen, width: 1),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    type,
                    style: GoogleFonts.firaCode(
                      fontSize: 18,
                      color: HackerTheme.matrixGreen,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    description,
                    style: GoogleFonts.firaCode(
                      fontSize: 12,
                      color: HackerTheme.matrixGreen.withOpacity(0.7),
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward,
              color: HackerTheme.matrixGreen,
            ),
          ],
        ),
      ),
    );
  }
}
