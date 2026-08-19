import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'intake_model.dart';

void main() {
  runApp(const RfqIntakeApp());
}

class RfqIntakeApp extends StatelessWidget {
  const RfqIntakeApp({super.key});

  static const navy = Color(0xFF111827);
  static const yellow = Color(0xFFFACC15);

  @override
  Widget build(BuildContext context) {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: yellow,
      brightness: Brightness.light,
      primary: navy,
      secondary: yellow,
    );

    return MaterialApp(
      title: 'APC RFQ Readiness Intake',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: colorScheme,
        scaffoldBackgroundColor: const Color(0xFFF3F4F6),
        appBarTheme: const AppBarTheme(
          backgroundColor: navy,
          foregroundColor: Colors.white,
          centerTitle: false,
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
            side: const BorderSide(color: Color(0xFFE5E7EB)),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFFF9FAFB),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFFD1D5DB)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: Color(0xFFD1D5DB)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(14),
            borderSide: const BorderSide(color: navy, width: 2),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        ),
        chipTheme: ChipThemeData(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
          side: const BorderSide(color: Color(0xFFD1D5DB)),
          selectedColor: const Color(0xFFFEF3C7),
          checkmarkColor: navy,
        ),
      ),
      home: const IntakeHomePage(),
    );
  }
}

class StepInfo {
  final String title;
  final String subtitle;
  final IconData icon;

  const StepInfo(this.title, this.subtitle, this.icon);
}

class IntakeHomePage extends StatefulWidget {
  const IntakeHomePage({super.key});

  @override
  State<IntakeHomePage> createState() => _IntakeHomePageState();
}

class _IntakeHomePageState extends State<IntakeHomePage> {
  static const navy = Color(0xFF111827);
  static const yellow = Color(0xFFFACC15);
  static const green = Color(0xFF059669);
  static const amber = Color(0xFFD97706);
  static const red = Color(0xFFDC2626);

  final Map<String, TextEditingController> _controllers = {
    'customer': TextEditingController(),
    'site': TextEditingController(),
    'contact': TextEditingController(),
    'application': TextEditingController(),
    'process': TextEditingController(),
    'contaminant': TextEditingController(),
    'duration': TextEditingController(),
    'materialHandling': TextEditingController(),
    'existingMakeModel': TextEditingController(),
    'systemAge': TextEditingController(),
    'measuredAirflow': TextEditingController(),
    'differentialPressure': TextEditingController(),
    'filterChangeFrequency': TextEditingController(),
    'spaceConstraints': TextEditingController(),
    'utilityAccess': TextEditingController(),
    'decisionProcess': TextEditingController(),
    'notes': TextEditingController(),
  };

  final List<StepInfo> _steps = const [
    StepInfo('Opportunity', 'Customer, application, outcome', Icons.business_outlined),
    StepInfo('Contaminant', 'Material, form, hazard context', Icons.science_outlined),
    StepInfo('Source', 'Hood, workstation, walkaround', Icons.air_outlined),
    StepInfo('System', 'Existing collector or new install', Icons.precision_manufacturing_outlined),
    StepInfo('Commercial', 'Stakeholders, budget, next step', Icons.handshake_outlined),
    StepInfo('Review', 'Readiness, gaps, handoff', Icons.fact_check_outlined),
  ];

  int _currentStep = 0;

  String _desiredOutcome = '';
  String _timeline = 'Unknown';
  String _decisionStage = 'Unknown';
  String _physicalForm = 'Unknown';
  String _generationFrequency = 'Unknown';
  String _toxicity = 'Unknown';
  String _combustibleStatus = 'Unknown';
  String _dhaStatus = 'Unknown';
  String _hoodType = 'Not sure';
  String _enclosureLevel = 'Unknown';
  String _workerProximity = 'Unknown';
  String _crossdrafts = 'Unknown';
  bool _personnelFans = false;
  bool _processChanged = false;
  String _systemStatus = 'Unknown';
  String _dischargePreference = 'Undecided';
  bool _recirculationInterest = false;
  String _budgetStatus = 'Unknown';

  final Set<String> _contaminantTraits = {};
  final Set<String> _walkaroundCaptures = {};
  final Set<String> _currentIssues = {};
  final Set<String> _stakeholders = {};

  String _text(String key) => _controllers[key]!.text;

  IntakeData get _data => IntakeData(
        customerName: _text('customer'),
        siteName: _text('site'),
        contactName: _text('contact'),
        application: _text('application'),
        processDescription: _text('process'),
        desiredOutcome: _desiredOutcome,
        timeline: _timeline,
        decisionStage: _decisionStage,
        contaminantName: _text('contaminant'),
        physicalForm: _physicalForm,
        generationFrequency: _generationFrequency,
        durationPerShift: _text('duration'),
        toxicity: _toxicity,
        contaminantTraits: Set.unmodifiable(_contaminantTraits),
        combustibleStatus: _combustibleStatus,
        dhaStatus: _dhaStatus,
        hoodType: _hoodType,
        enclosureLevel: _enclosureLevel,
        workerProximity: _workerProximity,
        crossdrafts: _crossdrafts,
        personnelFans: _personnelFans,
        processChanged: _processChanged,
        materialHandling: _text('materialHandling'),
        walkaroundCaptures: Set.unmodifiable(_walkaroundCaptures),
        systemStatus: _systemStatus,
        existingMakeModel: _text('existingMakeModel'),
        systemAge: _text('systemAge'),
        measuredAirflow: _text('measuredAirflow'),
        differentialPressure: _text('differentialPressure'),
        filterChangeFrequency: _text('filterChangeFrequency'),
        currentIssues: Set.unmodifiable(_currentIssues),
        spaceConstraints: _text('spaceConstraints'),
        utilityAccess: _text('utilityAccess'),
        dischargePreference: _dischargePreference,
        recirculationInterest: _recirculationInterest,
        stakeholders: Set.unmodifiable(_stakeholders),
        budgetStatus: _budgetStatus,
        decisionProcess: _text('decisionProcess'),
        notes: _text('notes'),
      );

  ReadinessResult get _result => evaluateReadiness(_data);

  @override
  void initState() {
    super.initState();
    _loadExample();
  }

  @override
  void dispose() {
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  void _refresh() => setState(() {});

  void _clearAll() {
    for (final controller in _controllers.values) {
      controller.clear();
    }
    _desiredOutcome = '';
    _timeline = 'Unknown';
    _decisionStage = 'Unknown';
    _physicalForm = 'Unknown';
    _generationFrequency = 'Unknown';
    _toxicity = 'Unknown';
    _combustibleStatus = 'Unknown';
    _dhaStatus = 'Unknown';
    _hoodType = 'Not sure';
    _enclosureLevel = 'Unknown';
    _workerProximity = 'Unknown';
    _crossdrafts = 'Unknown';
    _personnelFans = false;
    _processChanged = false;
    _systemStatus = 'Unknown';
    _dischargePreference = 'Undecided';
    _recirculationInterest = false;
    _budgetStatus = 'Unknown';
    _contaminantTraits.clear();
    _walkaroundCaptures.clear();
    _currentIssues.clear();
    _stakeholders.clear();
    _currentStep = 0;
  }

  void _loadExample() {
    _clearAll();
    _controllers['customer']!.text = 'Example Precision Components';
    _controllers['site']!.text = 'Plant 2 — finishing area';
    _controllers['contact']!.text = 'Maintenance manager';
    _controllers['application']!.text = 'Robotic welding and post-weld grinding';
    _controllers['process']!.text =
        'Two robotic welding cells feed one manual grinding bench. Visible fume escapes when the bay door opens.';
    _desiredOutcome = 'Reduce exposure and visible emissions';
    _timeline = '3–6 months';
    _decisionStage = 'Actively evaluating';
    _controllers['contaminant']!.text = 'Welding fume and mixed metal grinding dust';
    _physicalForm = 'Mixed dust / fume';
    _generationFrequency = 'Continuous during production';
    _controllers['duration']!.text = 'Two 10-hour shifts';
    _toxicity = 'Known / controlled';
    _contaminantTraits.addAll({'Fine / respirable', 'Abrasive', 'Hot'});
    _combustibleStatus = 'Unknown';
    _dhaStatus = 'Unknown';
    _hoodType = 'Capturing hood';
    _enclosureLevel = 'Partially enclosed';
    _workerProximity = 'Within 3 ft';
    _crossdrafts = 'Moderate';
    _personnelFans = true;
    _processChanged = true;
    _controllers['materialHandling']!.text = 'Overhead crane loads parts; hood cannot block crane path.';
    _walkaroundCaptures.addAll({'Hood / source photo', 'Collector nameplate', 'DP gauge', 'Worker task'});
    _systemStatus = 'Existing collector';
    _controllers['existingMakeModel']!.text = 'Legacy cartridge collector — nameplate photo captured';
    _controllers['systemAge']!.text = 'Approximately 12 years';
    _controllers['measuredAirflow']!.text = 'Unknown; design tag says 8,000 ACFM';
    _controllers['differentialPressure']!.text = '5.8 in. wg';
    _controllers['filterChangeFrequency']!.text = 'Every 4–5 months';
    _currentIssues.addAll({'High pressure drop', 'Visible emissions', 'Frequent filter changes'});
    _recirculationInterest = true;
    _stakeholders.addAll({'EHS', 'Engineering', 'Maintenance', 'Operations'});
    _budgetStatus = 'Estimated / not approved';
    _controllers['decisionProcess']!.text =
        'Maintenance and EHS will review a budgetary proposal before plant manager approval.';
    _controllers['notes']!.text =
        'Customer added the grinding bench after the original system was installed. Ask for DHA status and combustible-dust test data.';
  }

  Future<void> _copySummary() async {
    final summary = buildOpportunitySummary(_data, _result);
    await Clipboard.setData(ClipboardData(text: summary));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Opportunity summary copied to clipboard.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final result = _result;

    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('APC Guided Opportunity Intake', style: TextStyle(fontWeight: FontWeight.bold)),
            Text('RFQ readiness walkaround POC', style: TextStyle(fontSize: 12, color: Colors.white70)),
          ],
        ),
        actions: [
          TextButton.icon(
            onPressed: () => setState(_loadExample),
            icon: const Icon(Icons.play_circle_outline, color: yellow),
            label: const Text('Example', style: TextStyle(color: Colors.white)),
          ),
          TextButton.icon(
            onPressed: () => setState(_clearAll),
            icon: const Icon(Icons.refresh, color: yellow),
            label: const Text('Reset', style: TextStyle(color: Colors.white)),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final wide = constraints.maxWidth >= 1120;
            if (wide) {
              return Row(
                children: [
                  SizedBox(width: 280, child: _buildNavigationRail(result)),
                  const VerticalDivider(width: 1),
                  Expanded(child: _buildFormArea(result)),
                  const VerticalDivider(width: 1),
                  SizedBox(width: 350, child: _buildReadinessRail(result)),
                ],
              );
            }

            return Column(
              children: [
                _buildMobileHeader(result),
                Expanded(child: _buildFormArea(result)),
                _buildBottomControls(result),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _buildNavigationRail(ReadinessResult result) {
    return Container(
      color: Colors.white,
      child: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          _ScoreCard(result: result, compact: false),
          const SizedBox(height: 18),
          for (var index = 0; index < _steps.length; index++)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: _StepTile(
                step: _steps[index],
                index: index,
                selected: index == _currentStep,
                complete: index < _currentStep,
                onTap: () => setState(() => _currentStep = index),
              ),
            ),
          const SizedBox(height: 12),
          const _GuardrailCard(),
        ],
      ),
    );
  }

  Widget _buildReadinessRail(ReadinessResult result) {
    return Container(
      color: const Color(0xFFF8FAFC),
      child: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const Text('Live readiness', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          for (final section in result.sections) _SectionProgress(section: section),
          const SizedBox(height: 12),
          _IssueListCard(
            title: 'Required reviews',
            icon: Icons.warning_amber_outlined,
            color: red,
            items: result.requiredReviews,
            emptyText: 'No review triggers captured.',
          ),
          const SizedBox(height: 12),
          _IssueListCard(
            title: 'Top missing items',
            icon: Icons.playlist_add_check,
            color: amber,
            items: result.missingItems.take(6).toList(),
            emptyText: 'No missing items.',
          ),
        ],
      ),
    );
  }

  Widget _buildMobileHeader(ReadinessResult result) {
    return Container(
      color: Colors.white,
      padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(child: _ScoreCard(result: result, compact: true)),
              const SizedBox(width: 10),
              FilledButton.icon(
                onPressed: _copySummary,
                icon: const Icon(Icons.copy, size: 18),
                label: const Text('Copy'),
                style: FilledButton.styleFrom(backgroundColor: navy),
              ),
            ],
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 42,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _steps.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final selected = index == _currentStep;
                return ChoiceChip(
                  selected: selected,
                  onSelected: (_) => setState(() => _currentStep = index),
                  avatar: Icon(
                    _steps[index].icon,
                    size: 17,
                    color: selected ? navy : Colors.black54,
                  ),
                  label: Text(_steps[index].title),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomControls(ReadinessResult result) {
    final last = _currentStep == _steps.length - 1;
    return Container(
      padding: const EdgeInsets.fromLTRB(14, 10, 14, 14),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFE5E7EB))),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              '${result.score}/100 • ${result.readinessLabel}',
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          TextButton(
            onPressed: _currentStep == 0 ? null : () => setState(() => _currentStep -= 1),
            child: const Text('Back'),
          ),
          const SizedBox(width: 6),
          FilledButton.icon(
            onPressed: () {
              if (last) {
                _copySummary();
              } else {
                setState(() => _currentStep += 1);
              }
            },
            icon: Icon(last ? Icons.copy : Icons.arrow_forward),
            label: Text(last ? 'Copy summary' : 'Next'),
            style: FilledButton.styleFrom(backgroundColor: navy),
          ),
        ],
      ),
    );
  }

  Widget _buildFormArea(ReadinessResult result) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _StepHeader(step: _steps[_currentStep], stepNumber: _currentStep + 1, totalSteps: _steps.length),
        const SizedBox(height: 14),
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 180),
          child: KeyedSubtree(
            key: ValueKey(_currentStep),
            child: _buildCurrentStep(result),
          ),
        ),
        const SizedBox(height: 18),
        LayoutBuilder(
          builder: (context, constraints) {
            final compact = constraints.maxWidth < 650;
            final buttons = [
              OutlinedButton.icon(
                onPressed: _currentStep == 0 ? null : () => setState(() => _currentStep -= 1),
                icon: const Icon(Icons.arrow_back),
                label: const Text('Back'),
              ),
              FilledButton.icon(
                onPressed: () {
                  if (_currentStep == _steps.length - 1) {
                    _copySummary();
                  } else {
                    setState(() => _currentStep += 1);
                  }
                },
                icon: Icon(_currentStep == _steps.length - 1 ? Icons.copy : Icons.arrow_forward),
                label: Text(_currentStep == _steps.length - 1 ? 'Copy handoff summary' : 'Continue'),
                style: FilledButton.styleFrom(backgroundColor: navy),
              ),
            ];
            if (compact) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [buttons[0], const SizedBox(height: 8), buttons[1]],
              );
            }
            return Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: buttons);
          },
        ),
        const SizedBox(height: 28),
      ],
    );
  }

  Widget _buildCurrentStep(ReadinessResult result) {
    switch (_currentStep) {
      case 0:
        return _buildOpportunityStep();
      case 1:
        return _buildContaminantStep();
      case 2:
        return _buildSourceStep();
      case 3:
        return _buildSystemStep();
      case 4:
        return _buildCommercialStep();
      default:
        return _buildReviewStep(result);
    }
  }

  Widget _buildOpportunityStep() {
    return Column(
      children: [
        _SectionCard(
          title: 'Customer and site',
          icon: Icons.business_outlined,
          child: _responsiveFields([
            _textField('customer', 'Customer / account', hint: 'Company name', icon: Icons.business),
            _textField('site', 'Site / area', hint: 'Plant, building, line, or cell', icon: Icons.location_on_outlined),
            _textField('contact', 'Primary contact', hint: 'Name or role', icon: Icons.person_outline),
            _textField('application', 'Application / operation', hint: 'Welding, conveying, grinding, mixing…', icon: Icons.factory_outlined),
          ]),
        ),
        _SectionCard(
          title: 'Process and desired outcome',
          icon: Icons.track_changes,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _textField(
                'process',
                'What is happening at the source?',
                hint: 'Describe the process, equipment, release point, and visible issue',
                maxLines: 4,
              ),
              const SizedBox(height: 16),
              _choiceGroup(
                'Primary customer outcome',
                const [
                  'Reduce exposure and visible emissions',
                  'Improve filter life',
                  'Reduce energy cost',
                  'Support production expansion',
                  'Improve housekeeping',
                  'Reduce downtime',
                  'New process / equipment',
                ],
                _desiredOutcome,
                (value) => setState(() => _desiredOutcome = value),
              ),
            ],
          ),
        ),
        _SectionCard(
          title: 'Timing and decision stage',
          icon: Icons.schedule_outlined,
          child: _responsiveFields([
            _choiceGroup(
              'Timeline',
              const ['Unknown', 'Urgent / active issue', '0–3 months', '3–6 months', '6–12 months', 'Budget planning'],
              _timeline,
              (value) => setState(() => _timeline = value),
            ),
            _choiceGroup(
              'Decision stage',
              const ['Unknown', 'Early discovery', 'Actively evaluating', 'Engineering review', 'Budgeted project', 'RFQ issued'],
              _decisionStage,
              (value) => setState(() => _decisionStage = value),
            ),
          ]),
        ),
      ],
    );
  }

  Widget _buildContaminantStep() {
    return Column(
      children: [
        _SectionCard(
          title: 'Contaminant profile',
          icon: Icons.science_outlined,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _responsiveFields([
                _textField('contaminant', 'Material / contaminant', hint: 'Example: welding fume, wood dust, silica…'),
                _textField('duration', 'Duration per shift', hint: 'Example: continuous, two 10-hour shifts'),
              ]),
              const SizedBox(height: 16),
              _choiceGroup(
                'Physical form',
                const ['Unknown', 'Dust', 'Fume', 'Mist', 'Vapor / gas', 'Mixed dust / fume', 'Mixed mist / vapor'],
                _physicalForm,
                (value) => setState(() => _physicalForm = value),
              ),
              const SizedBox(height: 16),
              _choiceGroup(
                'Generation frequency',
                const ['Unknown', 'Continuous during production', 'Batch', 'Intermittent', 'Maintenance / cleaning only'],
                _generationFrequency,
                (value) => setState(() => _generationFrequency = value),
              ),
            ],
          ),
        ),
        _SectionCard(
          title: 'Material traits',
          icon: Icons.tune,
          child: _multiChipGroup(
            'Select all that apply',
            const ['Fine / respirable', 'Sticky', 'Abrasive', 'Hygroscopic', 'Corrosive', 'Hot', 'Linty', 'Oily', 'Unknown'],
            _contaminantTraits,
          ),
        ),
        _SectionCard(
          title: 'Hazard and review context',
          icon: Icons.health_and_safety_outlined,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _choiceGroup(
                'Toxicity / health-hazard context',
                const ['Unknown', 'Low / nuisance', 'Known / controlled', 'High concern'],
                _toxicity,
                (value) => setState(() => _toxicity = value),
              ),
              const SizedBox(height: 16),
              _choiceGroup(
                'Combustible-dust status',
                const ['Unknown', 'Confirmed combustible', 'Suspected', 'Not combustible'],
                _combustibleStatus,
                (value) => setState(() => _combustibleStatus = value),
              ),
              const SizedBox(height: 16),
              _choiceGroup(
                'Dust hazard analysis status',
                const ['Unknown', 'Current', 'Expired', 'None', 'Not applicable'],
                _dhaStatus,
                (value) => setState(() => _dhaStatus = value),
              ),
              const SizedBox(height: 14),
              const _InfoBanner(
                icon: Icons.warning_amber_outlined,
                color: red,
                text: 'Unknown or suspected combustible dust should trigger engineering/EHS review. This POC does not make a safety determination.',
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSourceStep() {
    return Column(
      children: [
        _SectionCard(
          title: 'Source capture and workstation',
          icon: Icons.air_outlined,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _choiceGroup(
                'Existing or planned hood type',
                const ['Not sure', 'Enclosing hood', 'Capturing hood', 'Receiving hood', 'Downdraft', 'Push-pull', 'None'],
                _hoodType,
                (value) => setState(() => _hoodType = value),
              ),
              const SizedBox(height: 16),
              _choiceGroup(
                'Source enclosure',
                const ['Unknown', 'Fully enclosed', 'Partially enclosed', 'Open source'],
                _enclosureLevel,
                (value) => setState(() => _enclosureLevel = value),
              ),
              const SizedBox(height: 16),
              _choiceGroup(
                'Worker proximity',
                const ['Unknown', 'Breathing zone', 'Within 3 ft', '3–10 ft', 'Remote / automated'],
                _workerProximity,
                (value) => setState(() => _workerProximity = value),
              ),
              const SizedBox(height: 16),
              _choiceGroup(
                'Crossdrafts',
                const ['Unknown', 'None observed', 'Low', 'Moderate', 'High'],
                _crossdrafts,
                (value) => setState(() => _crossdrafts = value),
              ),
            ],
          ),
        ),
        _SectionCard(
          title: 'Work practice and process constraints',
          icon: Icons.handyman_outlined,
          child: Column(
            children: [
              _switchTile(
                title: 'Personnel fans or strong room air movement nearby',
                subtitle: 'Fans can interfere with source capture.',
                value: _personnelFans,
                onChanged: (value) => setState(() => _personnelFans = value),
              ),
              _switchTile(
                title: 'Process or equipment changed after original ventilation design',
                subtitle: 'A changed process may require system review.',
                value: _processChanged,
                onChanged: (value) => setState(() => _processChanged = value),
              ),
              const SizedBox(height: 10),
              _textField(
                'materialHandling',
                'Material handling / access constraints',
                hint: 'Crane access, forklift path, operator reach, cleaning, maintenance…',
                maxLines: 3,
              ),
            ],
          ),
        ),
        _SectionCard(
          title: 'Walkaround capture checklist',
          icon: Icons.photo_camera_outlined,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'POC checklist only — use the device camera separately in this version.',
                style: TextStyle(color: Colors.black54),
              ),
              const SizedBox(height: 12),
              _multiChipGroup(
                'Captured items',
                const [
                  'Hood / source photo',
                  'Collector nameplate',
                  'Duct layout',
                  'DP gauge',
                  'Filter condition',
                  'Floor layout',
                  'Worker task',
                  'Safety concern',
                ],
                _walkaroundCaptures,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildSystemStep() {
    return Column(
      children: [
        _SectionCard(
          title: 'System status',
          icon: Icons.precision_manufacturing_outlined,
          child: _choiceGroup(
            'What exists today?',
            const ['Unknown', 'Existing collector', 'No existing collector'],
            _systemStatus,
            (value) => setState(() => _systemStatus = value),
          ),
        ),
        if (_systemStatus == 'Existing collector') ...[
          _SectionCard(
            title: 'Existing collector details',
            icon: Icons.inventory_2_outlined,
            child: _responsiveFields([
              _textField('existingMakeModel', 'Collector make / model', hint: 'From nameplate or customer knowledge'),
              _textField('systemAge', 'Approximate age', hint: 'Years'),
              _textField('measuredAirflow', 'Measured or design airflow', hint: 'ACFM, if known'),
              _textField('differentialPressure', 'Collector differential pressure', hint: 'in. wg, if available'),
              _textField('filterChangeFrequency', 'Filter change frequency', hint: 'Example: every 4 months'),
            ]),
          ),
          _SectionCard(
            title: 'Current system issues',
            icon: Icons.report_problem_outlined,
            child: _multiChipGroup(
              'Select observed or reported issues',
              const [
                'High pressure drop',
                'Low airflow',
                'Visible emissions',
                'Frequent filter changes',
                'Excessive compressed air',
                'Dust in ductwork',
                'Noise',
                'Maintenance access',
                'Housekeeping burden',
                'Unknown performance',
              ],
              _currentIssues,
            ),
          ),
        ],
        if (_systemStatus == 'No existing collector')
          _SectionCard(
            title: 'New installation context',
            icon: Icons.add_home_work_outlined,
            child: Column(
              children: [
                _responsiveFields([
                  _textField('spaceConstraints', 'Space / installation constraints', hint: 'Footprint, height, access, outdoor pad…', maxLines: 3),
                  _textField('utilityAccess', 'Available utilities', hint: 'Power, compressed air, drainage, controls…', maxLines: 3),
                ]),
                const SizedBox(height: 16),
                _choiceGroup(
                  'Discharge preference',
                  const ['Undecided', 'Exhaust outdoors', 'Recirculate filtered air'],
                  _dischargePreference,
                  (value) => setState(() => _dischargePreference = value),
                ),
              ],
            ),
          ),
        _SectionCard(
          title: 'Recirculation interest',
          icon: Icons.recycling_outlined,
          child: Column(
            children: [
              _switchTile(
                title: 'Customer is interested in returning filtered air to the building',
                subtitle: 'This always requires contaminant, monitoring, regulatory, and safety review.',
                value: _recirculationInterest,
                onChanged: (value) => setState(() => _recirculationInterest = value),
              ),
              const _InfoBanner(
                icon: Icons.info_outline,
                color: amber,
                text: 'Do not present recirculation as approved until engineering/EHS confirms suitability and required monitoring.',
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCommercialStep() {
    return Column(
      children: [
        _SectionCard(
          title: 'Stakeholders',
          icon: Icons.groups_2_outlined,
          child: _multiChipGroup(
            'Who is involved?',
            const ['Plant manager', 'EHS', 'Engineering', 'Maintenance', 'Procurement', 'Operations', 'Executive', 'Corporate'],
            _stakeholders,
          ),
        ),
        _SectionCard(
          title: 'Budget and commercial path',
          icon: Icons.payments_outlined,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _choiceGroup(
                'Budget status',
                const ['Unknown', 'Approved', 'Estimated / not approved', 'Not funded', 'Customer will disclose later'],
                _budgetStatus,
                (value) => setState(() => _budgetStatus = value),
              ),
              const SizedBox(height: 16),
              _textField(
                'decisionProcess',
                'Decision process / next commercial step',
                hint: 'Who reviews, what happens next, and when?',
                maxLines: 3,
              ),
            ],
          ),
        ),
        _SectionCard(
          title: 'Walkaround notes',
          icon: Icons.notes,
          child: _textField(
            'notes',
            'Additional notes',
            hint: 'Observations, photos taken, follow-up commitments, unusual constraints…',
            maxLines: 5,
          ),
        ),
      ],
    );
  }

  Widget _buildReviewStep(ReadinessResult result) {
    final summary = buildOpportunitySummary(_data, result);
    return Column(
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _ScoreCard(result: result, compact: false),
                const SizedBox(height: 18),
                Text(result.readinessDescription, style: const TextStyle(fontSize: 16, height: 1.5)),
              ],
            ),
          ),
        ),
        _IssueListCard(
          title: 'Required reviews',
          icon: Icons.warning_amber_outlined,
          color: red,
          items: result.requiredReviews,
          emptyText: 'No review triggers captured.',
        ),
        _IssueListCard(
          title: 'Missing information',
          icon: Icons.playlist_add_check,
          color: amber,
          items: result.missingItems,
          emptyText: 'No missing items.',
        ),
        _IssueListCard(
          title: 'Recommended next actions',
          icon: Icons.next_plan_outlined,
          color: green,
          items: result.nextActions,
          emptyText: 'No next actions generated.',
        ),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.fact_check_outlined),
                    const SizedBox(width: 8),
                    const Expanded(
                      child: Text('Engineering handoff summary', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    ),
                    FilledButton.icon(
                      onPressed: _copySummary,
                      icon: const Icon(Icons.copy, size: 18),
                      label: const Text('Copy'),
                      style: FilledButton.styleFrom(backgroundColor: navy),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0F172A),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: SelectableText(
                    summary,
                    style: const TextStyle(color: Colors.white, fontFamily: 'monospace', fontSize: 12.5, height: 1.45),
                  ),
                ),
              ],
            ),
          ),
        ),
        const _GuardrailCard(),
      ],
    );
  }

  Widget _textField(
    String key,
    String label, {
    String? hint,
    int maxLines = 1,
    IconData? icon,
  }) {
    return TextField(
      controller: _controllers[key],
      maxLines: maxLines,
      onChanged: (_) => _refresh(),
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: maxLines == 1 && icon != null ? Icon(icon) : null,
        alignLabelWithHint: maxLines > 1,
      ),
    );
  }

  Widget _responsiveFields(List<Widget> fields) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 680) {
          return Column(
            children: [
              for (final field in fields) Padding(padding: const EdgeInsets.only(bottom: 14), child: field),
            ],
          );
        }
        final rows = <Widget>[];
        for (var i = 0; i < fields.length; i += 2) {
          rows.add(
            Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: fields[i]),
                  const SizedBox(width: 14),
                  Expanded(child: i + 1 < fields.length ? fields[i + 1] : const SizedBox()),
                ],
              ),
            ),
          );
        }
        return Column(children: rows);
      },
    );
  }

  Widget _choiceGroup(String label, List<String> options, String value, ValueChanged<String> onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w700)),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final option in options)
              ChoiceChip(
                label: Text(option),
                selected: value == option,
                onSelected: (_) => onChanged(option),
              ),
          ],
        ),
      ],
    );
  }

  Widget _multiChipGroup(String label, List<String> options, Set<String> selected) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w700)),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final option in options)
              FilterChip(
                label: Text(option),
                selected: selected.contains(option),
                onSelected: (isSelected) {
                  setState(() {
                    if (isSelected) {
                      selected.add(option);
                    } else {
                      selected.remove(option);
                    }
                  });
                },
              ),
          ],
        ),
      ],
    );
  }

  Widget _switchTile({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return SwitchListTile(
      value: value,
      onChanged: onChanged,
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
      subtitle: Text(subtitle),
      contentPadding: EdgeInsets.zero,
    );
  }
}

class _StepHeader extends StatelessWidget {
  final StepInfo step;
  final int stepNumber;
  final int totalSteps;

  const _StepHeader({required this.step, required this.stepNumber, required this.totalSteps});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF111827),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 26,
            backgroundColor: const Color(0xFFFACC15),
            child: Icon(step.icon, color: const Color(0xFF111827)),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Step $stepNumber of $totalSteps', style: const TextStyle(color: Colors.white70)),
                const SizedBox(height: 2),
                Text(step.title, style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                Text(step.subtitle, style: const TextStyle(color: Colors.white70)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _StepTile extends StatelessWidget {
  final StepInfo step;
  final int index;
  final bool selected;
  final bool complete;
  final VoidCallback onTap;

  const _StepTile({
    required this.step,
    required this.index,
    required this.selected,
    required this.complete,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? const Color(0xFFFEF3C7) : Colors.transparent,
      borderRadius: BorderRadius.circular(14),
      child: ListTile(
        onTap: onTap,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        leading: CircleAvatar(
          backgroundColor: selected
              ? const Color(0xFFFACC15)
              : complete
                  ? const Color(0xFFD1FAE5)
                  : const Color(0xFFF3F4F6),
          child: Icon(
            complete ? Icons.check : step.icon,
            size: 18,
            color: const Color(0xFF111827),
          ),
        ),
        title: Text(step.title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(step.subtitle, maxLines: 1, overflow: TextOverflow.ellipsis),
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Widget child;

  const _SectionCard({required this.title, required this.icon, required this.child});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: const Color(0xFF111827)),
                const SizedBox(width: 8),
                Expanded(child: Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
              ],
            ),
            const SizedBox(height: 16),
            child,
          ],
        ),
      ),
    );
  }
}

class _ScoreCard extends StatelessWidget {
  final ReadinessResult result;
  final bool compact;

  const _ScoreCard({required this.result, required this.compact});

  Color get _color {
    if (result.score >= 85 && result.requiredReviews.isEmpty) return const Color(0xFF059669);
    if (result.score >= 60) return const Color(0xFFD97706);
    return const Color(0xFFDC2626);
  }

  @override
  Widget build(BuildContext context) {
    final score = result.score / 100;
    if (compact) {
      return Row(
        children: [
          SizedBox(
            width: 46,
            height: 46,
            child: Stack(
              alignment: Alignment.center,
              children: [
                CircularProgressIndicator(value: score, color: _color, backgroundColor: const Color(0xFFE5E7EB)),
                Text('${result.score}', style: const TextStyle(fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(result.readinessLabel, style: TextStyle(color: _color, fontWeight: FontWeight.bold)),
                Text('${result.missingItems.length} gaps • ${result.requiredReviews.length} reviews', style: const TextStyle(fontSize: 12)),
              ],
            ),
          ),
        ],
      );
    }

    return Column(
      children: [
        SizedBox(
          width: 132,
          height: 132,
          child: Stack(
            alignment: Alignment.center,
            children: [
              SizedBox.expand(
                child: CircularProgressIndicator(
                  value: score,
                  strokeWidth: 11,
                  color: _color,
                  backgroundColor: const Color(0xFFE5E7EB),
                ),
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('${result.score}', style: TextStyle(fontSize: 34, fontWeight: FontWeight.bold, color: _color)),
                  const Text('/ 100', style: TextStyle(color: Colors.black54)),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Text(result.readinessLabel, textAlign: TextAlign.center, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: _color)),
      ],
    );
  }
}

class _SectionProgress extends StatelessWidget {
  final SectionScore section;

  const _SectionProgress({required this.section});

  @override
  Widget build(BuildContext context) {
    final progress = section.possible == 0 ? 0.0 : section.earned / section.possible;
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(child: Text(section.title, style: const TextStyle(fontWeight: FontWeight.bold))),
                Text('${section.earned}/${section.possible}'),
              ],
            ),
            const SizedBox(height: 8),
            LinearProgressIndicator(
              value: progress,
              minHeight: 8,
              borderRadius: BorderRadius.circular(999),
              backgroundColor: const Color(0xFFE5E7EB),
              color: progress >= 0.85
                  ? const Color(0xFF059669)
                  : progress >= 0.6
                      ? const Color(0xFFD97706)
                      : const Color(0xFFDC2626),
            ),
          ],
        ),
      ),
    );
  }
}

class _IssueListCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final List<String> items;
  final String emptyText;

  const _IssueListCard({
    required this.title,
    required this.icon,
    required this.color,
    required this.items,
    required this.emptyText,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: color),
                const SizedBox(width: 8),
                Expanded(child: Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
              ],
            ),
            const SizedBox(height: 12),
            if (items.isEmpty)
              Text(emptyText, style: const TextStyle(color: Colors.black54))
            else
              for (final item in items)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.circle, size: 8, color: color),
                      const SizedBox(width: 8),
                      Expanded(child: Text(item)),
                    ],
                  ),
                ),
          ],
        ),
      ),
    );
  }
}

class _InfoBanner extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String text;

  const _InfoBanner({required this.icon, required this.color, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withValues(alpha: 0.25)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color),
          const SizedBox(width: 10),
          Expanded(child: Text(text, style: const TextStyle(height: 1.4))),
        ],
      ),
    );
  }
}

class _GuardrailCard extends StatelessWidget {
  const _GuardrailCard();

  @override
  Widget build(BuildContext context) {
    return const _InfoBanner(
      icon: Icons.shield_outlined,
      color: Color(0xFFDC2626),
      text:
          'Sales-discovery tool only. It does not size equipment, validate capture, determine combustible-dust protection, approve recirculation, or make code-compliance decisions. Engineering/EHS review is required before customer commitments.',
    );
  }
}
