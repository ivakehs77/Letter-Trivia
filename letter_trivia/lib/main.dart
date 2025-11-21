import 'dart:math';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:confetti/confetti.dart';

import 'data/trivia_data.dart';
import 'services/sound_service.dart';

enum TriviaStage { easy, medium, hard, genius }

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final triviaData = await TriviaData.loadFromAsset();
  runApp(LetterTriviaApp(triviaData: triviaData));
}

class LetterTriviaApp extends StatelessWidget {
  const LetterTriviaApp({required this.triviaData, super.key});

  final TriviaData triviaData;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Letter Trivia',
      theme: ThemeData(
        colorScheme: const ColorScheme.light(
          primary: Color(0xFFFF3D71),
          onPrimary: Colors.white,
          secondary: Color(0xFFFFC400),
          onSecondary: Color(0xFF2C2C2C),
          surface: Color(0xFFFFFFFF),
          onSurface: Color(0xFF2C2C2C),
          error: Color(0xFFFF5252),
          onError: Colors.white,
        ),
        textTheme: GoogleFonts.baloo2TextTheme(),
        scaffoldBackgroundColor: Colors.transparent,
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFFF3D71),
            foregroundColor: Colors.white,
            textStyle: GoogleFonts.baloo2(
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            elevation: 6,
            shadowColor: const Color(0x33FF3D71),
          ),
        ),
        useMaterial3: true,
      ),
      home: HomeScreen(triviaData: triviaData),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({required this.triviaData, super.key});

  final TriviaData triviaData;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _showHowToPlay = false;

  void _startGame() {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => LetterTriviaHomePage(triviaData: widget.triviaData),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFFFF5F8), Color(0xFFFFFDE7)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(32),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x1AFF3D71),
                          blurRadius: 32,
                          offset: Offset(0, 24),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(36),
                          child: Image.asset(
                            'assets/images/icon.png',
                            height: 160,
                          ),
                        ),
                        const SizedBox(height: 24),
                        Text(
                          'Letter Trivia',
                          style: Theme.of(context)
                              .textTheme
                              .displaySmall
                              ?.copyWith(
                                fontWeight: FontWeight.w800,
                                color: colorScheme.primary,
                              ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Spin • Think • Score',
                          style:
                              Theme.of(context).textTheme.titleMedium?.copyWith(
                                    color: colorScheme.secondary,
                                    fontWeight: FontWeight.w700,
                                  ),
                        ),
                        const SizedBox(height: 32),
                        ElevatedButton(
                          onPressed: _startGame,
                          style: ElevatedButton.styleFrom(
                            minimumSize: const Size.fromHeight(56),
                          ),
                          child: const Text('Start Game'),
                        ),
                        const SizedBox(height: 12),
                        OutlinedButton(
                          onPressed: () {
                            setState(() {
                              _showHowToPlay = !_showHowToPlay;
                            });
                          },
                          style: OutlinedButton.styleFrom(
                            minimumSize: const Size.fromHeight(48),
                            side: BorderSide(
                                color: colorScheme.primary, width: 2),
                          ),
                          child: Text(
                            _showHowToPlay ? 'Hide How to Play' : 'How to Play',
                            style: TextStyle(color: colorScheme.primary),
                          ),
                        ),
                        const SizedBox(height: 16),
                        AnimatedCrossFade(
                          firstChild: const SizedBox.shrink(),
                          secondChild: Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFF0F4),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _buildHowToPlayStep(
                                  context,
                                  number: 1,
                                  title: 'Spin the Wheel',
                                  description:
                                      'Tap the wheel to get a random letter and start your challenge.',
                                ),
                                const SizedBox(height: 12),
                                _buildHowToPlayStep(
                                  context,
                                  number: 2,
                                  title: 'Choose a Difficulty',
                                  description:
                                      'Pick Easy, Medium, or Hard to see a matching prompt.',
                                ),
                                const SizedBox(height: 12),
                                _buildHowToPlayStep(
                                  context,
                                  number: 3,
                                  title: 'Answer Quickly',
                                  description:
                                      'Type an answer that fits the prompt. Earn points and advance!',
                                ),
                              ],
                            ),
                          ),
                          crossFadeState: _showHowToPlay
                              ? CrossFadeState.showSecond
                              : CrossFadeState.showFirst,
                          duration: const Duration(milliseconds: 250),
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
    );
  }

  Widget _buildHowToPlayStep(
    BuildContext context, {
    required int number,
    required String title,
    required String description,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: colorScheme.primary,
            shape: BoxShape.circle,
          ),
          alignment: Alignment.center,
          child: Text(
            '$number',
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class LetterTriviaHomePage extends StatefulWidget {
  const LetterTriviaHomePage({required this.triviaData, super.key});

  final TriviaData triviaData;

  @override
  State<LetterTriviaHomePage> createState() => _LetterTriviaHomePageState();
}

class _LetterTriviaHomePageState extends State<LetterTriviaHomePage> {
  static const _stageOrder = [
    TriviaStage.easy,
    TriviaStage.medium,
    TriviaStage.hard,
    TriviaStage.genius,
  ];
  static const Map<TriviaStage, int> _stageGoals = {
    TriviaStage.easy: 5,
    TriviaStage.medium: 10,
    TriviaStage.hard: 20,
    TriviaStage.genius: 5,
  };
  static const Map<TriviaStage, int> _stagePoints = {
    TriviaStage.easy: 10,
    TriviaStage.medium: 20,
    TriviaStage.hard: 50,
    TriviaStage.genius: 100,
  };
  static const Map<TriviaStage, String> _stageLabels = {
    TriviaStage.easy: 'Easy',
    TriviaStage.medium: 'Medium',
    TriviaStage.hard: 'Hard',
    TriviaStage.genius: 'Genius',
  };

  static const _letters = [
    'A',
    'B',
    'C',
    'D',
    'E',
    'F',
    'G',
    'H',
    'I',
    'J',
    'K',
    'L',
    'M',
    'N',
    'O',
    'P',
    'Q',
    'R',
    'S',
    'T',
    'U',
    'V',
    'W',
    'X',
    'Y',
    'Z',
  ];
  late final List<PromptTemplate> _easyPrompts;
  late final List<PromptTemplate> _mediumPrompts;
  late final List<PromptTemplate> _hardPrompts;
  late final TriviaData _data;

  late String _currentLetter;
  String? _currentPrompt;
  String _feedbackMessage = '';
  final TextEditingController _answerController = TextEditingController();
  PromptTemplate? _activePrompt;
  TriviaStage? _activeStageForPrompt;
  late final FixedExtentScrollController _wheelController;
  int _spinIteration = 0;
  bool _isSpinning = false;
  TriviaStage _currentStage = TriviaStage.easy;
  final Map<TriviaStage, int> _correctCounts = {
    for (final stage in _stageOrder) stage: 0,
  };
  int _score = 0;
  int _geniusIndex = 0;
  String? _currentGeniusAnswer;
  bool _needsSpin = true;
  bool _showNextQuestionButton = false;
  bool _showStageCelebration = false;
  final Map<TriviaStage, Map<String, Set<String>>> _usedPromptTemplates = {
    for (final stage in _stageOrder) stage: {},
  };
  late final ConfettiController _confettiController;
  TriviaStage? _lastStageSelected;

  @override
  void initState() {
    super.initState();
    _data = widget.triviaData;
    _easyPrompts = [
      PromptTemplate(
        template: 'Name a country starting with {letter}',
        isAllowed: _data.hasCountry,
        validator: _data.isCountry,
      ),
      PromptTemplate(
        template: 'Name a place starting with {letter}',
        isAllowed: _data.hasPlace,
        validator: _data.isPlace,
      ),
      PromptTemplate(
        template: 'Name a thing starting with {letter}',
        isAllowed: _data.hasThing,
        validator: _data.isThing,
      ),
      PromptTemplate(
        template: 'Name a person whose name starts with {letter}',
        isAllowed: _data.hasName,
        validator: _data.isName,
      ),
    ];

    _mediumPrompts = [
      PromptTemplate(
        template:
            'Name a country starting with {letter} and ending with {letter}',
        isAllowed: _data.hasCountryEndingWithSameLetter,
        validator: _data.isCountryEndingWithSameLetter,
      ),
      PromptTemplate(
        template:
            'Name a country starting with {letter} and ending with a vowel',
        isAllowed: _data.hasCountryEndingWithVowel,
        validator: _data.isCountryEndingWithVowel,
      ),
      PromptTemplate(
        template: 'Name a fruit starting with {letter}',
        isAllowed: _data.hasFruit,
        validator: _data.isFruit,
      ),
      PromptTemplate(
        template: 'Name a capital city starting with {letter}',
        isAllowed: _data.hasCapital,
        validator: _data.isCapital,
      ),
    ];

    _hardPrompts = [
      PromptTemplate(
        template: 'Name an organ that starts with {letter}',
        isAllowed: _data.hasOrgan,
        validator: _data.isOrgan,
      ),
      PromptTemplate(
        template: 'Name a scientific term starting with {letter}',
        isAllowed: _data.hasScienceTerm,
        validator: _data.isScienceTerm,
      ),
      PromptTemplate(
        template: 'Name a historical figure whose name starts with {letter}',
        isAllowed: _data.hasHistoricalFigure,
        validator: _data.isHistoricalFigure,
      ),
    ];

    _wheelController = FixedExtentScrollController(initialItem: 0);
    _currentLetter = _letters.first;
    _confettiController =
        ConfettiController(duration: const Duration(milliseconds: 1600));
    _confettiController.addListener(() {
      if (_confettiController.state == ConfettiControllerState.stopped &&
          _showStageCelebration) {
        if (mounted) {
          setState(() {
            _showStageCelebration = false;
          });
        }
      }
    });
  }

  @override
  void dispose() {
    _answerController.dispose();
    _wheelController.dispose();
    _confettiController.dispose();
    super.dispose();
  }

  Future<void> _spinWheel() async {
    if (_isSpinning || _currentStage == TriviaStage.genius) {
      return;
    }
    setState(() {
      _isSpinning = true;
      _feedbackMessage = '';
      _currentPrompt = null;
      _answerController.clear();
      _activePrompt = null;
      _activeStageForPrompt = null;
    });

    SoundService.instance.playSpin();

    final random = Random();
    final randomIndex = random.nextInt(_letters.length);
    _spinIteration += 1;
    final targetIndex = _spinIteration * _letters.length + randomIndex;

    await _wheelController.animateToItem(
      targetIndex,
      duration: const Duration(milliseconds: 2200),
      curve: Curves.easeOutCubic,
    );

    setState(() {
      _currentLetter = _letters[randomIndex];
      _isSpinning = false;
      _needsSpin = false;
      _showNextQuestionButton = false;
      for (final stage in _stageOrder) {
        _usedPromptTemplates[stage]?.remove(_currentLetter);
      }
    });
  }

  void _selectDifficulty(
    List<PromptTemplate> prompts,
    TriviaStage stage,
  ) {
    if (stage != _currentStage) {
      setState(() {
        _feedbackMessage =
            'Finish the ${_stageLabels[_currentStage]} round before moving on!';
      });
      return;
    }

    if (_currentStage != TriviaStage.genius && _needsSpin) {
      setState(() {
        _feedbackMessage = 'Spin the wheel to get a fresh letter!';
      });
      return;
    }

    final validPrompts = prompts
        .where((prompt) => prompt.accepts(_currentLetter))
        .toList(growable: false);
    final used = _usedPromptTemplates[stage] ??= {};
    final usedTemplates = used[_currentLetter] ??= {};
    final freshPrompts = validPrompts
        .where((prompt) => !usedTemplates.contains(prompt.template))
        .toList(growable: false);

    if (freshPrompts.isEmpty && validPrompts.isNotEmpty) {
      setState(() {
        _currentPrompt = null;
        _feedbackMessage =
            'You’ve answered every ${_stageLabels[stage]} question for letter $_currentLetter. Spin the wheel for a new letter!';
        _answerController.clear();
        _activePrompt = null;
        _activeStageForPrompt = null;
        _needsSpin = true;
        _showNextQuestionButton = false;
      });
      return;
    }

    if (validPrompts.isEmpty) {
      setState(() {
        _currentPrompt = null;
        _feedbackMessage =
            'No prompt available for letter $_currentLetter at this difficulty. Try another letter or difficulty.';
        _answerController.clear();
        _activePrompt = null;
        _activeStageForPrompt = null;
      });
      return;
    }

    final random = Random();
    final promptTemplate = freshPrompts[random.nextInt(freshPrompts.length)];
    setState(() {
      _currentPrompt = promptTemplate.build(_currentLetter);
      _feedbackMessage = '';
      _answerController.clear();
      _activePrompt = promptTemplate;
      _activeStageForPrompt = stage;
      _lastStageSelected = stage;
      _showNextQuestionButton = false;
      usedTemplates.add(promptTemplate.template);
    });
  }

  void _submitAnswer() {
    final answer = _answerController.text.trim();

    if (_currentStage == TriviaStage.genius) {
      if (_currentGeniusAnswer == null) {
        setState(() {
          _feedbackMessage = 'Tap Genius to load your next riddle!';
        });
        return;
      }
      if (answer.isEmpty) {
        setState(() {
          _feedbackMessage = 'Please enter an answer.';
        });
        return;
      }
      if (!_data.matchesNormalized(
        answer,
        _currentGeniusAnswer!,
      )) {
        SoundService.instance.playIncorrect();
        setState(() {
          _feedbackMessage = '❌ Not quite. Try again!';
        });
        return;
      }
      SoundService.instance.playCorrect();
      _handleCorrectAnswer(TriviaStage.genius);
      return;
    }

    if (_activePrompt == null) {
      setState(() {
        _feedbackMessage = 'Select a difficulty to get a prompt first!';
      });
      return;
    }
    if (answer.isEmpty) {
      SoundService.instance.playIncorrect();
      setState(() {
        _feedbackMessage = 'Please enter an answer.';
      });
      return;
    }
    if (!_activePrompt!.validate(_currentLetter, answer)) {
      SoundService.instance.playIncorrect();
      setState(() {
        _feedbackMessage = '❌ Not quite. Try again!';
      });
      return;
    }
    SoundService.instance.playCorrect();
    _handleCorrectAnswer(_activeStageForPrompt ?? _currentStage);
  }

  void _handleCorrectAnswer(TriviaStage stage) {
    final points = _stagePoints[stage] ?? 0;
    final currentCompleted = _correctCounts[stage] ?? 0;
    final newCompleted = currentCompleted + 1;
    final goal = _stageGoals[stage] ?? 0;

    setState(() {
      _score += points;
      _correctCounts[stage] = newCompleted;
      _feedbackMessage = '✅ Correct! +$points pts';

      if (stage != TriviaStage.genius) {
        _feedbackMessage +=
            '\n${_stageLabels[stage]} progress: $newCompleted / $goal';
        _answerController.clear();
        _activePrompt = null;
        _activeStageForPrompt = null;
        _currentPrompt = null;
        _showNextQuestionButton = newCompleted < goal;
      }
    });

    if (stage == TriviaStage.genius) {
      if (newCompleted >= goal) {
        _triggerStageCelebration(stage);
        _advanceStage(stage);
      } else {
        _loadNextGeniusRiddle();
      }
      return;
    }

    if (newCompleted >= goal) {
      _triggerStageCelebration(stage);
      setState(() {
        _showNextQuestionButton = false;
      });
      _advanceStage(stage);
    }
  }

  void _advanceStage(TriviaStage completedStage) {
    final nextStage = _nextStageAfter(completedStage);

    if (completedStage == TriviaStage.genius || nextStage == null) {
      setState(() {
        _currentStage = TriviaStage.genius;
        _feedbackMessage =
            '🌟 You finished every round! Final score: $_score pts';
        _currentPrompt = null;
        _currentGeniusAnswer = null;
        _needsSpin = false;
        _showNextQuestionButton = false;
      });
      return;
    }

    setState(() {
      _currentStage = nextStage;
      _currentPrompt = null;
      _answerController.clear();
      _activePrompt = null;
      _activeStageForPrompt = null;
      _needsSpin = nextStage != TriviaStage.genius;
      _showNextQuestionButton = false;
      _feedbackMessage =
          '🎉 ${_stageLabels[completedStage]} round complete! Get ready for ${_stageLabels[nextStage]} questions.';
      if (nextStage == TriviaStage.genius) {
        _feedbackMessage +=
            '\nTotal score so far: $_score pts. Welcome to the Genius riddles!';
      }
    });

    if (nextStage == TriviaStage.genius) {
      _loadNextGeniusRiddle();
    }
  }

  TriviaStage? _nextStageAfter(TriviaStage stage) {
    final index = _stageOrder.indexOf(stage);
    if (index == -1 || index >= _stageOrder.length - 1) {
      return null;
    }
    return _stageOrder[index + 1];
  }

  void _loadNextGeniusRiddle() {
    if (_geniusIndex >= _data.geniusRiddles.length) {
      setState(() {
        _feedbackMessage =
            '🎓 Genius streak complete! Final score: $_score pts.';
        _currentPrompt = null;
        _currentGeniusAnswer = null;
        _needsSpin = false;
        _showNextQuestionButton = false;
      });
      return;
    }

    final riddle = _data.geniusRiddles[_geniusIndex];
    setState(() {
      _currentPrompt = riddle.prompt;
      _currentGeniusAnswer = riddle.answer;
      _answerController.clear();
      _needsSpin = false;
      _showNextQuestionButton = false;
    });
    _geniusIndex += 1;
  }

  void _goToNextQuestion() {
    if (!mounted) return;
    if (_currentStage == TriviaStage.genius) {
      setState(() {
        _showNextQuestionButton = false;
      });
      _loadNextGeniusRiddle();
      return;
    }

    final stage = _lastStageSelected ?? _currentStage;
    final prompts = _promptsForStage(stage);
    if (prompts.isEmpty) {
      setState(() {
        _feedbackMessage =
            'Choose a ${_stageLabels[_currentStage]} prompt to continue.';
      });
      return;
    }

    _selectDifficulty(prompts, stage);
  }

  List<Widget> _buildStageControls(BuildContext context) {
    if (_currentStage == TriviaStage.genius) {
      return [
        _buildDifficultyButton(
          context,
          label: 'Genius Riddle',
          color: _stageColor(TriviaStage.genius),
          onTap: () {
            if (_currentGeniusAnswer == null) {
              _loadNextGeniusRiddle();
            } else {
              setState(() {
                _feedbackMessage =
                    'Answer the current riddle to unlock the next one!';
              });
            }
          },
          isActive: true,
          isEnabled: !_isSpinning && _currentGeniusAnswer == null,
        ),
      ];
    }

    return [
      _buildDifficultyButton(
        context,
        label: 'Easy',
        color: _stageColor(TriviaStage.easy),
        onTap: () => _selectDifficulty(_easyPrompts, TriviaStage.easy),
        isActive: _currentStage == TriviaStage.easy,
        isEnabled: !_isSpinning,
      ),
      _buildDifficultyButton(
        context,
        label: 'Medium',
        color: _stageColor(TriviaStage.medium),
        onTap: () => _selectDifficulty(_mediumPrompts, TriviaStage.medium),
        isActive: _currentStage == TriviaStage.medium,
        isEnabled: !_isSpinning,
      ),
      _buildDifficultyButton(
        context,
        label: 'Hard',
        color: _stageColor(TriviaStage.hard),
        onTap: () => _selectDifficulty(_hardPrompts, TriviaStage.hard),
        isActive: _currentStage == TriviaStage.hard,
        isEnabled: !_isSpinning,
      ),
    ];
  }

  Widget _buildScoreBoard(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1AFF3D71),
            blurRadius: 24,
            offset: Offset(0, 14),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Score',
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: colorScheme.primary,
                  fontWeight: FontWeight.w800,
                ),
          ),
          const SizedBox(height: 4),
          Text(
            '$_score pts',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w900,
                  color: const Color(0xFF37474F),
                ),
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: _stageOrder
                .map((stage) => _buildStageChip(context, stage))
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildStageChip(BuildContext context, TriviaStage stage) {
    final stageColor = _stageColor(stage);
    final isCurrent = _currentStage == stage;
    final isCompleted =
        (_correctCounts[stage] ?? 0) >= (_stageGoals[stage] ?? 0);
    final backgroundColor = isCompleted
        ? const Color(0xFFE8F5E9)
        : isCurrent
            ? stageColor.withValues(alpha: 0.18)
            : const Color(0xFFF0F4F8);
    final textColor = isCompleted
        ? const Color(0xFF1B5E20)
        : isCurrent
            ? stageColor
            : const Color(0xFF90A4AE);
    final goal = _stageGoals[stage] ?? 0;
    final progress = _correctCounts[stage] ?? 0;
    final progressLabel = stage == TriviaStage.genius
        ? '$progress / $goal riddles'
        : '$progress / $goal correct';

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: isCurrent
              ? stageColor
              : isCompleted
                  ? const Color(0xFF81C784)
                  : const Color(0xFFE0E0E0),
          width: 2,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            _stageLabels[stage]!,
            style: Theme.of(context).textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: textColor,
                ),
          ),
          const SizedBox(height: 4),
          Text(
            progressLabel,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: textColor,
                ),
          ),
        ],
      ),
    );
  }

  Widget _buildConfettiOverlay() {
    if (!_showStageCelebration) {
      return const SizedBox.shrink();
    }
    return Align(
      alignment: Alignment.topCenter,
      child: ConfettiWidget(
        confettiController: _confettiController,
        blastDirectionality: BlastDirectionality.explosive,
        shouldLoop: false,
        emissionFrequency: 0.03,
        numberOfParticles: 30,
        maxBlastForce: 12,
        minBlastForce: 6,
        gravity: 0.35,
        colors: const [
          Color(0xFFFF3D71),
          Color(0xFFFFC400),
          Color(0xFF4DD0E1),
          Color(0xFFBA68C8),
        ],
      ),
    );
  }

  Color _stageColor(TriviaStage stage) {
    switch (stage) {
      case TriviaStage.easy:
        return const Color(0xFF4DD0E1);
      case TriviaStage.medium:
        return const Color(0xFFFFB74D);
      case TriviaStage.hard:
        return const Color(0xFFBA68C8);
      case TriviaStage.genius:
        return const Color(0xFFFF7043);
    }
  }

  void _triggerStageCelebration(TriviaStage stage) {
    if (_confettiController.state == ConfettiControllerState.playing) {
      _confettiController.stop();
    }
    setState(() {
      _showStageCelebration = true;
    });
    _confettiController.play();
  }

  List<PromptTemplate> _promptsForStage(TriviaStage stage) {
    switch (stage) {
      case TriviaStage.easy:
        return _easyPrompts;
      case TriviaStage.medium:
        return _mediumPrompts;
      case TriviaStage.hard:
        return _hardPrompts;
      case TriviaStage.genius:
        return const [];
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text(
          'Letter Trivia',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                color: colorScheme.primary,
                fontWeight: FontWeight.w800,
              ),
        ),
      ),
      body: Stack(
        children: [
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFFFF5F8), Color(0xFFFFFDE7)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 720),
                    child: Column(
                      children: [
                        _buildScoreBoard(context),
                        const SizedBox(height: 24),
                        _buildWheelCard(context),
                        const SizedBox(height: 32),
                        _buildPromptCard(context),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          _buildConfettiOverlay(),
        ],
      ),
    );
  }

  Widget _buildWheelCard(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1AFF3D71),
            blurRadius: 24,
            offset: Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        children: [
          SizedBox(
            height: 220,
            child: Stack(
              alignment: Alignment.center,
              children: [
                IgnorePointer(
                  ignoring: true,
                  child: ListWheelScrollView.useDelegate(
                    controller: _wheelController,
                    physics: const NeverScrollableScrollPhysics(),
                    itemExtent: 58,
                    perspective: 0.002,
                    diameterRatio: 1.3,
                    childDelegate: ListWheelChildLoopingListDelegate(
                      children: _letters
                          .map(
                            (letter) => AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              margin:
                                  const EdgeInsets.symmetric(horizontal: 12),
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                color: letter == _currentLetter
                                    ? colorScheme.primary
                                        .withValues(alpha: 0.25)
                                    : const Color(0xFFF5F5F5),
                                borderRadius: BorderRadius.circular(24),
                              ),
                              child: Text(
                                letter,
                                style: Theme.of(context)
                                    .textTheme
                                    .headlineMedium
                                    ?.copyWith(
                                      fontWeight: FontWeight.bold,
                                      color: letter == _currentLetter
                                          ? colorScheme.primary
                                          : const Color(0xFF616161),
                                    ),
                              ),
                            ),
                          )
                          .toList(),
                    ),
                  ),
                ),
                Container(
                  height: 64,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: colorScheme.primary,
                      width: 3,
                    ),
                  ),
                ),
                if (_currentStage == TriviaStage.genius)
                  Container(
                    height: double.infinity,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.75),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      'Genius round doesn’t need the wheel! 🎓',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: _isSpinning || _currentStage == TriviaStage.genius
                ? null
                : _spinWheel,
            icon: const Icon(Icons.casino),
            label: Text(_isSpinning ? 'Spinning...' : 'Spin the Wheel'),
          ),
        ],
      ),
    );
  }

  Widget _buildPromptCard(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 24,
        vertical: 32,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(32),
        boxShadow: const [
          BoxShadow(
            color: Color(0x1AFF3D71),
            blurRadius: 32,
            offset: Offset(0, 24),
          ),
        ],
      ),
      child: Column(
        children: [
          Text(
            _currentLetter,
            style: Theme.of(context).textTheme.displayLarge?.copyWith(
                  fontWeight: FontWeight.w900,
                  letterSpacing: 6,
                  color: colorScheme.primary,
                ),
          ),
          const SizedBox(height: 24),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 14,
            runSpacing: 14,
            children: _buildStageControls(context)
                .map(
                  (button) => AnimatedOpacity(
                    opacity: _isSpinning && _currentStage != TriviaStage.genius
                        ? 0.4
                        : 1,
                    duration: const Duration(milliseconds: 200),
                    child: button,
                  ),
                )
                .toList(),
          ),
          if (_currentPrompt != null) ...[
            const SizedBox(height: 32),
            Text(
              _currentPrompt!,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF37474F),
                  ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _answerController,
              textAlign: TextAlign.center,
              style: Theme.of(context)
                  .textTheme
                  .titleMedium
                  ?.copyWith(fontWeight: FontWeight.w600),
              decoration: InputDecoration(
                hintText: 'Type your answer here',
                filled: true,
                fillColor: const Color(0xFFFFF0F4),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(
                    color: colorScheme.primary.withValues(alpha: 0.4),
                    width: 2,
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(20),
                  borderSide: BorderSide(
                    color: colorScheme.primary,
                    width: 3,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _submitAnswer,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF00C853),
                shadowColor: const Color(0x3300C853),
              ),
              child: const Text('Submit'),
            ),
          ],
          if (_showNextQuestionButton) ...[
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _goToNextQuestion,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFF7043),
                shadowColor: const Color(0x33FF7043),
              ),
              child: const Text('Next Question'),
            ),
          ],
          if (_feedbackMessage.isNotEmpty) ...[
            const SizedBox(height: 24),
            AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
              decoration: BoxDecoration(
                color: _feedbackMessage.contains('✅')
                    ? const Color(0xFFE8F5E9)
                    : const Color(0xFFFFEBEE),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: _feedbackMessage.contains('✅')
                      ? const Color(0xFF00C853)
                      : const Color(0xFFFF5252),
                  width: 2,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    _feedbackMessage.contains('✅')
                        ? Icons.emoji_events
                        : Icons.error_outline,
                    color: _feedbackMessage.contains('✅')
                        ? const Color(0xFF00C853)
                        : const Color(0xFFFF5252),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    _feedbackMessage,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: _feedbackMessage.contains('✅')
                              ? const Color(0xFF1B5E20)
                              : const Color(0xFFC62828),
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildDifficultyButton(
    BuildContext context, {
    required String label,
    required Color color,
    required VoidCallback onTap,
    required bool isActive,
    required bool isEnabled,
  }) {
    final backgroundColor = isActive ? color : const Color(0xFFE0E0E0);
    final foregroundColor = isActive ? Colors.white : const Color(0xFF607D8B);
    return ElevatedButton(
      onPressed: isEnabled ? onTap : null,
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        foregroundColor: foregroundColor,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        elevation: isEnabled ? 6 : 0,
        shadowColor:
            isEnabled ? color.withValues(alpha: 0.4) : Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w800,
              color: foregroundColor,
            ),
      ),
    );
  }
}

class PromptTemplate {
  const PromptTemplate({
    required this.template,
    this.isAllowed,
    this.promptBuilder,
    this.validator,
  });

  final String template;
  final bool Function(String letter)? isAllowed;
  final String Function(String letter)? promptBuilder;
  final bool Function(String letter, String answer)? validator;

  bool accepts(String letter) => isAllowed?.call(letter) ?? true;

  String build(String letter) {
    if (promptBuilder != null) {
      return promptBuilder!(letter);
    }
    return template.replaceAll('{letter}', letter);
  }

  bool validate(String letter, String answer) {
    if (validator != null) {
      return validator!(letter, answer);
    }
    final trimmed = answer.trim();
    return trimmed.isNotEmpty &&
        trimmed.toUpperCase().startsWith(letter.toUpperCase());
  }
}
