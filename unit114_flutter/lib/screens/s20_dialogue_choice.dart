import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/app_colors.dart';

// ── Dialogue / Choice Screen ───────────────────────────────────────────────────
// In-person/voice conversation scene. Progressive dialogue + choice options.
// No device chrome. Distinct from chat-bubble Messages style.
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/state/game_controller.dart';

class DialogueChoiceScreen extends ConsumerStatefulWidget {
  final String dialogueNodeId;
  const DialogueChoiceScreen({super.key, this.dialogueNodeId = 'ch4_ray_confrontation'});
  @override
  ConsumerState<DialogueChoiceScreen> createState() => _DialogueChoiceScreenState();
}

class _DialogueChoiceScreenState extends ConsumerState<DialogueChoiceScreen>
    with TickerProviderStateMixin {
  int _lineIndex = 0;
  bool _showChoices = false;
  bool _choiceMade = false;
  String? _selectedChoice;
  bool _isTyping = false;

  // TODO(backend): load dialogue tree from story engine JSON
  static const _scene = _DialogueScene(
    character: 'Ray Holt',
    characterRole: 'Diner owner — Unit 114 case',
    setting: 'Millhaven Diner — back booth, after closing',
    lines: [
      _DialogueLine(speaker: 'Sam', text: "I know who you are. I know what happened at the canal."),
      _DialogueLine(speaker: 'Ray', text: "You don't know anything. You bought a box of junk at an auction."),
      _DialogueLine(speaker: 'Sam', text: "I have Jess Cole's notebook. I have the GPS logs. I have the dashcam footage."),
      _DialogueLine(speaker: 'Ray', text: "...", isEllipsis: true),
      _DialogueLine(speaker: 'Ray', text: "Where did you find all that? She was supposed to—"),
      _DialogueLine(speaker: 'Ray', text: "What do you want from me?", isChoice: true),
    ],
    choices: [
      _DialogueChoice(id: 'push', label: 'Tell me the truth about 1999.', consequence: 'CONFRONTATIONAL'),
      _DialogueChoice(id: 'easy', label: "I want to help you. Start from the beginning.", consequence: 'SYMPATHETIC'),
      _DialogueChoice(id: 'bluff', label: 'I already know. I just need your side of it.', consequence: 'TACTICAL'),
    ],
  );

  @override
  void initState() {
    super.initState();
    _advanceLine();
  }

  void _advanceLine() {
    if (_lineIndex >= _scene.lines.length) return;
    final line = _scene.lines[_lineIndex];

    if (line.isChoice && !_showChoices) {
      setState(() => _showChoices = true);
      return;
    }

    if (!_showChoices && !_choiceMade) {
      setState(() { _isTyping = true; });
      final delay = line.isEllipsis ? 800 : 200;
      Future.delayed(Duration(milliseconds: delay), () {
        if (mounted) setState(() => _isTyping = false);
      });
    }
  }

  void _tapAdvance() {
    if (_showChoices || _choiceMade) return;
    if (_isTyping) { setState(() => _isTyping = false); return; }
    if (_lineIndex < _scene.lines.length - 1) {
      HapticFeedback.lightImpact();
      setState(() { _lineIndex++; _isTyping = true; });
      _advanceLine();
    }
  }

  void _makeChoice(_DialogueChoice choice) {
    HapticFeedback.mediumImpact();
    ref.read(gameControllerProvider.notifier).chooseDialogue(widget.dialogueNodeId, choice.id);
    setState(() {
      _selectedChoice = choice.id;
      _choiceMade = true;
      _showChoices = false;
    });
    // Continue dialogue after choice
    Future.delayed(const Duration(milliseconds: 600), () {
      if (mounted) context.pop();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: GestureDetector(
        onTap: _tapAdvance,
        child: Stack(
          children: [
            // ── Scene atmosphere ────────────────────────────────────────
            _SceneBackground(setting: _scene.setting),

            // ── Character header ────────────────────────────────────────
            Positioned(
              top: 0, left: 0, right: 0,
              child: SafeArea(
                bottom: false,
                child: Column(children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                    child: Row(children: [
                      GestureDetector(
                        onTap: () => context.pop(),
                        child: Container(
                          width: 32, height: 32,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.white.withOpacity(0.06),
                          ),
                          child: const Icon(Icons.close, color: Colors.white, size: 16),
                        ),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.06),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(_scene.setting, style: GoogleFonts.sora(
                          fontSize: 10, color: Colors.white.withOpacity(0.5),
                        )),
                      ),
                    ]),
                  ),
                ]),
              ),
            ),

            // ── Character portrait area ─────────────────────────────────
            Positioned(
              top: 80, left: 0, right: 0,
              child: _CharacterPortrait(
                name: _scene.character,
                role: _scene.characterRole,
                isCurrentSpeaker: _lineIndex < _scene.lines.length
                    ? _scene.lines[_lineIndex].speaker == _scene.character
                    : false,
              ),
            ),

            // ── Dialogue text area ──────────────────────────────────────
            Positioned(
              bottom: 0, left: 0, right: 0,
              child: _DialogueBox(
                lines: _scene.lines,
                currentIndex: _lineIndex,
                isTyping: _isTyping,
                showChoices: _showChoices,
                choices: _scene.choices,
                choiceMade: _choiceMade,
                selectedChoice: _selectedChoice,
                onChoice: _makeChoice,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DialogueScene {
  const _DialogueScene({
    required this.character, required this.characterRole, required this.setting,
    required this.lines, required this.choices,
  });
  final String character, characterRole, setting;
  final List<_DialogueLine> lines;
  final List<_DialogueChoice> choices;
}

class _DialogueLine {
  const _DialogueLine({required this.speaker, required this.text, this.isChoice = false, this.isEllipsis = false});
  final String speaker, text;
  final bool isChoice, isEllipsis;
}

class _DialogueChoice {
  const _DialogueChoice({required this.id, required this.label, required this.consequence});
  final String id, label, consequence;
}

class _SceneBackground extends StatelessWidget {
  const _SceneBackground({required this.setting});
  final String setting;

  @override
  Widget build(BuildContext context) {
    return SizedBox.expand(
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF0A0810), Color(0xFF050309), Color(0xFF080610)],
          ),
        ),
        child: Center(
          child: Container(
            width: 200, height: 200,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  const Color(0xFF4C3010).withOpacity(0.12),
                  Colors.transparent,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CharacterPortrait extends StatelessWidget {
  const _CharacterPortrait({required this.name, required this.role, required this.isCurrentSpeaker});
  final String name, role;
  final bool isCurrentSpeaker;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: isCurrentSpeaker ? 110 : 90,
        height: isCurrentSpeaker ? 110 : 90,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: const Color(0xFF1A120A),
          border: Border.all(
            color: isCurrentSpeaker
                ? AppColors.accentGold.withOpacity(0.6)
                : AppColors.border,
            width: isCurrentSpeaker ? 2 : 1,
          ),
          boxShadow: isCurrentSpeaker
              ? [BoxShadow(color: AppColors.accentGold.withOpacity(0.15), blurRadius: 24)]
              : null,
        ),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          const Icon(Icons.person, color: AppColors.textSecondary, size: 36),
        ]),
      ),
    );
  }
}

class _DialogueBox extends StatelessWidget {
  const _DialogueBox({
    required this.lines, required this.currentIndex, required this.isTyping,
    required this.showChoices, required this.choices, required this.choiceMade,
    required this.selectedChoice, required this.onChoice,
  });
  final List<_DialogueLine> lines;
  final int currentIndex;
  final bool isTyping, showChoices, choiceMade;
  final List<_DialogueChoice> choices;
  final String? selectedChoice;
  final void Function(_DialogueChoice) onChoice;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 28, 20, 40),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.bottomCenter,
          end: Alignment.topCenter,
          colors: [Colors.black.withOpacity(0.95), Colors.black.withOpacity(0.8), Colors.transparent],
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Speaker name
          if (currentIndex < lines.length)
            Text(
              lines[currentIndex].speaker,
              style: GoogleFonts.sora(
                fontSize: 11, fontWeight: FontWeight.w700,
                color: AppColors.accentGold.withOpacity(0.8),
                letterSpacing: 1.5,
              ),
            ).animate().fadeIn(duration: 200.ms),

          const SizedBox(height: 8),

          // Dialogue text
          if (currentIndex < lines.length)
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              child: Text(
                key: ValueKey(currentIndex),
                lines[currentIndex].text,
                style: GoogleFonts.crimsonText(
                  fontSize: 20,
                  color: Colors.white.withOpacity(isTyping ? 0.5 : 0.95),
                  height: 1.5,
                  fontStyle: lines[currentIndex].isEllipsis ? FontStyle.italic : FontStyle.normal,
                ),
              ),
            ),

          const SizedBox(height: 16),

          // Choice options
          if (showChoices)
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: choices.map((choice) => _ChoiceButton(
                choice: choice,
                isSelected: selectedChoice == choice.id,
                onTap: () => onChoice(choice),
              ).animate(delay: Duration(milliseconds: choices.indexOf(choice) * 80))
                  .fadeIn(duration: 300.ms).slideY(begin: 0.1)).toList(),
            )
          else if (!choiceMade && currentIndex < lines.length - 1)
            Align(
              alignment: Alignment.bottomRight,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.06),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(mainAxisSize: MainAxisSize.min, children: [
                  Text('Tap to continue', style: GoogleFonts.sora(
                    fontSize: 12, color: Colors.white.withOpacity(0.4),
                  )),
                  const SizedBox(width: 6),
                  const Icon(Icons.chevron_right, color: Colors.white38, size: 14),
                ]),
              ),
            ),
        ],
      ),
    );
  }
}

class _ChoiceButton extends StatefulWidget {
  const _ChoiceButton({required this.choice, required this.isSelected, required this.onTap});
  final _DialogueChoice choice;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  State<_ChoiceButton> createState() => _ChoiceButtonState();
}

class _ChoiceButtonState extends State<_ChoiceButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 80));
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _ctrl.forward(),
      onTapUp: (_) { _ctrl.reverse(); widget.onTap(); },
      onTapCancel: () => _ctrl.reverse(),
      child: AnimatedBuilder(
        animation: _ctrl,
        builder: (_, __) => Transform.scale(
          scale: 1.0 - _ctrl.value * 0.02,
          child: Container(
            margin: const EdgeInsets.only(bottom: 8),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: widget.isSelected
                  ? AppColors.accentGold.withOpacity(0.15)
                  : Colors.white.withOpacity(0.07),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: widget.isSelected
                    ? AppColors.accentGold.withOpacity(0.6)
                    : Colors.white.withOpacity(0.1),
                width: widget.isSelected ? 1.5 : 1,
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(widget.choice.label, style: GoogleFonts.crimsonText(
                    fontSize: 17, color: Colors.white.withOpacity(0.9), height: 1.3,
                  )),
                ),
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(widget.choice.consequence, style: GoogleFonts.sora(
                    fontSize: 8, color: Colors.white.withOpacity(0.3), letterSpacing: 1,
                  )),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
