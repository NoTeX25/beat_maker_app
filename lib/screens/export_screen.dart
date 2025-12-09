import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/hacker_theme.dart';
import '../widgets/crt_overlay.dart';
import '../widgets/terminal_button.dart';
import '../providers/project_provider.dart';

class ExportScreen extends StatefulWidget {
  const ExportScreen({super.key});

  @override
  State<ExportScreen> createState() => _ExportScreenState();
}

class _ExportScreenState extends State<ExportScreen> {
  String _selectedFormat = 'WAV';
  int _selectedQuality = 320;
  bool _includeMetadata = true;

  @override
  Widget build(BuildContext context) {
    final projectProvider = Provider.of<ProjectProvider>(context);
    final project = projectProvider.currentProject;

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
          title: Text(
            '> EXPORT & SHARE',
            style: GoogleFonts.vt323(fontSize: 24),
          ),
        ),
        body: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Project Info
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  border: Border.all(color: HackerTheme.matrixGreen, width: 2),
                  color: HackerTheme.deepPurple,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'PROJECT: ${project.name.toUpperCase()}',
                      style: GoogleFonts.firaCode(
                        fontSize: 18,
                        color: HackerTheme.matrixGreen,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${project.tracks.length} tracks • ${project.bpm.toInt()} BPM',
                      style: GoogleFonts.firaCode(
                        fontSize: 14,
                        color: HackerTheme.matrixGreen.withOpacity(0.7),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 32),

              // Export Format
              Text(
                '> EXPORT FORMAT',
                style: GoogleFonts.vt323(
                  fontSize: 24,
                  color: HackerTheme.matrixGreen,
                ),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  _buildFormatOption('WAV', 'Lossless audio'),
                  _buildFormatOption('MP3', 'Compressed audio'),
                  _buildFormatOption('OGG', 'Open format'),
                  _buildFormatOption('FLAC', 'Lossless compressed'),
                ],
              ),

              const SizedBox(height: 32),

              // Quality Settings (for lossy formats)
              if (_selectedFormat == 'MP3' || _selectedFormat == 'OGG') ...[
                Text(
                  '> QUALITY',
                  style: GoogleFonts.vt323(
                    fontSize: 24,
                    color: HackerTheme.matrixGreen,
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    border: Border.all(color: HackerTheme.matrixGreen, width: 1),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Bitrate: $_selectedQuality kbps',
                        style: GoogleFonts.firaCode(
                          fontSize: 14,
                          color: HackerTheme.amber,
                        ),
                      ),
                      Slider(
                        value: _selectedQuality.toDouble(),
                        min: 128,
                        max: 320,
                        divisions: 4,
                        label: '$_selectedQuality kbps',
                        onChanged: (value) {
                          setState(() {
                            _selectedQuality = value.toInt();
                          });
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
              ],

              // Metadata
              Text(
                '> OPTIONS',
                style: GoogleFonts.vt323(
                  fontSize: 24,
                  color: HackerTheme.matrixGreen,
                ),
              ),
              const SizedBox(height: 16),
              CheckboxListTile(
                title: Text(
                  'Include Metadata',
                  style: GoogleFonts.firaCode(
                    fontSize: 14,
                    color: HackerTheme.matrixGreen,
                  ),
                ),
                subtitle: Text(
                  'Artist, title, BPM, etc.',
                  style: GoogleFonts.firaCode(
                    fontSize: 12,
                    color: HackerTheme.matrixGreen.withOpacity(0.7),
                  ),
                ),
                value: _includeMetadata,
                onChanged: (value) {
                  setState(() {
                    _includeMetadata = value ?? true;
                  });
                },
              ),

              const SizedBox(height: 32),

              // Export Button
              Center(
                child: TerminalButton(
                  label: 'EXPORT ${_selectedFormat.toUpperCase()}',
                  icon: Icons.file_download,
                  onPressed: () {
                    _exportProject();
                  },
                ),
              ),

              const SizedBox(height: 32),

              Text(
                HackerTheme.asciiDivider,
                style: GoogleFonts.firaCode(
                  fontSize: 10,
                  color: HackerTheme.matrixGreen,
                ),
              ),

              const SizedBox(height: 32),

              // Share Options
              Text(
                '> SHARE',
                style: GoogleFonts.vt323(
                  fontSize: 24,
                  color: HackerTheme.matrixGreen,
                ),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  TerminalButton(
                    label: 'COMMUNITY',
                    icon: Icons.public,
                    isOutlined: true,
                    onPressed: () {
                      _shareToFeed();
                    },
                  ),
                  TerminalButton(
                    label: 'SOCIAL',
                    icon: Icons.share,
                    isOutlined: true,
                    onPressed: () {
                      _shareToSocial();
                    },
                  ),
                  TerminalButton(
                    label: 'COPY LINK',
                    icon: Icons.link,
                    isOutlined: true,
                    onPressed: () {
                      _copyShareLink();
                    },
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFormatOption(String format, String description) {
    final isSelected = _selectedFormat == format;
    return InkWell(
      onTap: () {
        setState(() {
          _selectedFormat = format;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected ? HackerTheme.amber : HackerTheme.matrixGreen,
            width: isSelected ? 2 : 1,
          ),
          color: isSelected ? HackerTheme.amber.withOpacity(0.1) : null,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              format,
              style: GoogleFonts.firaCode(
                fontSize: 16,
                color: isSelected ? HackerTheme.amber : HackerTheme.matrixGreen,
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
    );
  }

  void _exportProject() {
    // TODO: Implement actual export functionality
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '> EXPORTING $_selectedFormat... (NOT IMPLEMENTED)',
          style: GoogleFonts.firaCode(color: HackerTheme.matrixGreen),
        ),
        backgroundColor: HackerTheme.deepPurple,
      ),
    );
  }

  void _shareToFeed() {
    // TODO: Implement feed sharing
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '> SHARING TO FEED... (NOT IMPLEMENTED)',
          style: GoogleFonts.firaCode(color: HackerTheme.matrixGreen),
        ),
        backgroundColor: HackerTheme.deepPurple,
      ),
    );
  }

  void _shareToSocial() {
    // TODO: Implement social sharing
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '> OPENING SHARE DIALOG... (NOT IMPLEMENTED)',
          style: GoogleFonts.firaCode(color: HackerTheme.matrixGreen),
        ),
        backgroundColor: HackerTheme.deepPurple,
      ),
    );
  }

  void _copyShareLink() {
    // TODO: Implement link copying
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '> LINK COPIED TO CLIPBOARD (NOT IMPLEMENTED)',
          style: GoogleFonts.firaCode(color: HackerTheme.matrixGreen),
        ),
        backgroundColor: HackerTheme.deepPurple,
      ),
    );
  }
}
