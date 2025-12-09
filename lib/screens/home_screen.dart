import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/hacker_theme.dart';
import '../widgets/crt_overlay.dart';
import '../widgets/terminal_button.dart';
import '../providers/project_provider.dart';
import 'sequencer_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> with SingleTickerProviderStateMixin {
  late AnimationController _blinkController;

  @override
  void initState() {
    super.initState();
    _blinkController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _blinkController.dispose();
    super.dispose();
  }

  void _loadProject(BuildContext context) {
    final projectProvider = Provider.of<ProjectProvider>(context, listen: false);
    final projects = projectProvider.projects;
    
    if (projects.isEmpty) {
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
              children: [
                Text(
                  '> NO PROJECTS FOUND',
                  style: GoogleFonts.vt323(
                    fontSize: 28,
                    color: HackerTheme.accentRed,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Create a new project to get started',
                  style: GoogleFonts.firaCode(
                    fontSize: 14,
                    color: HackerTheme.matrixGreen,
                  ),
                ),
                const SizedBox(height: 24),
                TerminalButton(
                  label: 'OK',
                  onPressed: () => Navigator.pop(context),
                ),
              ],
            ),
          ),
        ),
      );
      return;
    }
    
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
                '> SELECT PROJECT',
                style: GoogleFonts.vt323(
                  fontSize: 32,
                  color: HackerTheme.matrixGreen,
                ),
              ),
              const SizedBox(height: 24),
              ...projects.map((project) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: InkWell(
                  onTap: () {
                    projectProvider.loadProject(project);
                    Navigator.pop(context);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SequencerScreen(),
                      ),
                    );
                  },
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      border: Border.all(color: HackerTheme.matrixGreen, width: 1),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          project.name.toUpperCase(),
                          style: GoogleFonts.firaCode(
                            fontSize: 16,
                            color: HackerTheme.matrixGreen,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${project.tracks.length} tracks • ${project.bpm.toInt()} BPM',
                          style: GoogleFonts.firaCode(
                            fontSize: 12,
                            color: HackerTheme.matrixGreen.withOpacity(0.7),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              )),
              const SizedBox(height: 16),
              TerminalButton(
                label: 'CANCEL',
                isOutlined: true,
                onPressed: () => Navigator.pop(context),
              ),
            ],
          ),
        ),
      ),
    );
  }
  
  void _createNewProject(BuildContext context) {
    final TextEditingController nameController = TextEditingController();
    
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
                '> NEW PROJECT',
                style: GoogleFonts.vt323(
                  fontSize: 32,
                  color: HackerTheme.matrixGreen,
                ),
              ),
              const SizedBox(height: 24),
              TextField(
                controller: nameController,
                autofocus: true,
                style: GoogleFonts.firaCode(color: HackerTheme.matrixGreen),
                decoration: const InputDecoration(
                  labelText: 'Project Name',
                  hintText: 'my_sick_beat',
                ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TerminalButton(
                    label: 'CANCEL',
                    isOutlined: true,
                    onPressed: () => Navigator.pop(context),
                  ),
                  const SizedBox(width: 12),
                  TerminalButton(
                    label: 'CREATE',
                    icon: Icons.add,
                    onPressed: () {
                      if (nameController.text.isNotEmpty) {
                        Provider.of<ProjectProvider>(context, listen: false)
                            .createNewProject(nameController.text);
                        Navigator.pop(context);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const SequencerScreen(),
                          ),
                        );
                      }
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

  @override
  Widget build(BuildContext context) {
    return CRTOverlay(
      child: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                HackerTheme.darkBg,
                HackerTheme.deepPurple,
              ],
            ),
          ),
          child: SafeArea(
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                  // ASCII Art Logo
                  Center(
                    child: Text(
                      HackerTheme.asciiLogo,
                      style: GoogleFonts.vt323(
                        fontSize: 14,
                        color: HackerTheme.matrixGreen,
                        height: 1.2,
                      ),
                    ),
                  ),
                  const SizedBox(height: 32),
                  
                  // Terminal-style menu
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: HackerTheme.matrixGreen, width: 2),
                      color: HackerTheme.deepPurple,
                    ),
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              '> SYSTEM READY_',
                              style: HackerTheme.glitchText(20),
                            ),
                            FadeTransition(
                              opacity: _blinkController,
                              child: Container(
                                width: 12,
                                height: 20,
                                color: HackerTheme.matrixGreen,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        Text(
                          HackerTheme.asciiDivider,
                          style: GoogleFonts.firaCode(
                            fontSize: 10,
                            color: HackerTheme.matrixGreen,
                          ),
                        ),
                        const SizedBox(height: 16),
                        _buildMenuOption(
                          '1',
                          'NEW_PROJECT',
                          'Create a new beat from scratch',
                          () => _createNewProject(context),
                        ),
                        const SizedBox(height: 8),
                        _buildMenuOption(
                          '2',
                          'LOAD_PROJECT',
                          'Open existing project',
                          () => _loadProject(context),
                        ),
                        const SizedBox(height: 8),
                        _buildMenuOption(
                          '3',
                          'FEED',
                          'Browse community beats',
                          () {
                            // TODO: Implement feed navigation
                          },
                        ),
                        const SizedBox(height: 8),
                        _buildMenuOption(
                          '4',
                          'PROFILE',
                          'View your profile and stats',
                          () {
                            // TODO: Implement profile navigation
                          },
                        ),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: 32),
                  
                  // Quick Action Buttons
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: [
                      TerminalButton(
                        label: '+ NEW BEAT',
                        icon: Icons.add_circle_outline,
                        onPressed: () => _createNewProject(context),
                      ),
                      TerminalButton(
                        label: 'BROWSE',
                        icon: Icons.explore_outlined,
                        isOutlined: true,
                        onPressed: () {
                          // TODO: Navigate to feed
                        },
                      ),
                      TerminalButton(
                        label: 'SETTINGS',
                        icon: Icons.settings,
                        color: HackerTheme.amber,
                        isOutlined: true,
                        onPressed: () {
                          // TODO: Navigate to settings
                        },
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 16),
                  
                  // Status bar
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      border: Border.all(color: HackerTheme.matrixGreen, width: 1),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '[ONLINE]',
                          style: GoogleFonts.firaCode(
                            fontSize: 12,
                            color: HackerTheme.matrixGreen,
                          ),
                        ),
                        Text(
                          'v1.0.0-ALPHA',
                          style: GoogleFonts.firaCode(
                            fontSize: 12,
                            color: HackerTheme.amber,
                          ),
                        ),
                        Text(
                          DateTime.now().toString().substring(0, 16),
                          style: GoogleFonts.firaCode(
                            fontSize: 12,
                            color: HackerTheme.matrixGreen,
                          ),
                        ),
                      ],
                    ),
                  ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMenuOption(String number, String title, String description, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '[$number]',
              style: GoogleFonts.firaCode(
                fontSize: 16,
                color: HackerTheme.amber,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.firaCode(
                      fontSize: 16,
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
              size: 16,
            ),
          ],
        ),
      ),
    );
  }
}
