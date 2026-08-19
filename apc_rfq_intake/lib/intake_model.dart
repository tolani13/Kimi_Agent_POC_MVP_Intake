class IntakeData {
  final String customerName;
  final String siteName;
  final String contactName;
  final String application;
  final String processDescription;
  final String desiredOutcome;
  final String timeline;
  final String decisionStage;

  final String contaminantName;
  final String physicalForm;
  final String generationFrequency;
  final String durationPerShift;
  final String toxicity;
  final Set<String> contaminantTraits;
  final String combustibleStatus;
  final String dhaStatus;

  final String hoodType;
  final String enclosureLevel;
  final String workerProximity;
  final String crossdrafts;
  final bool personnelFans;
  final bool processChanged;
  final String materialHandling;
  final Set<String> walkaroundCaptures;

  final String systemStatus;
  final String existingMakeModel;
  final String systemAge;
  final String measuredAirflow;
  final String differentialPressure;
  final String filterChangeFrequency;
  final Set<String> currentIssues;
  final String spaceConstraints;
  final String utilityAccess;
  final String dischargePreference;
  final bool recirculationInterest;

  final Set<String> stakeholders;
  final String budgetStatus;
  final String decisionProcess;
  final String notes;

  const IntakeData({
    required this.customerName,
    required this.siteName,
    required this.contactName,
    required this.application,
    required this.processDescription,
    required this.desiredOutcome,
    required this.timeline,
    required this.decisionStage,
    required this.contaminantName,
    required this.physicalForm,
    required this.generationFrequency,
    required this.durationPerShift,
    required this.toxicity,
    required this.contaminantTraits,
    required this.combustibleStatus,
    required this.dhaStatus,
    required this.hoodType,
    required this.enclosureLevel,
    required this.workerProximity,
    required this.crossdrafts,
    required this.personnelFans,
    required this.processChanged,
    required this.materialHandling,
    required this.walkaroundCaptures,
    required this.systemStatus,
    required this.existingMakeModel,
    required this.systemAge,
    required this.measuredAirflow,
    required this.differentialPressure,
    required this.filterChangeFrequency,
    required this.currentIssues,
    required this.spaceConstraints,
    required this.utilityAccess,
    required this.dischargePreference,
    required this.recirculationInterest,
    required this.stakeholders,
    required this.budgetStatus,
    required this.decisionProcess,
    required this.notes,
  });

  bool has(String value) => value.trim().isNotEmpty;
}

class SectionScore {
  final String title;
  final int earned;
  final int possible;
  final List<String> missing;

  const SectionScore({
    required this.title,
    required this.earned,
    required this.possible,
    required this.missing,
  });
}

class ReadinessResult {
  final int score;
  final String readinessLabel;
  final String readinessDescription;
  final List<SectionScore> sections;
  final List<String> missingItems;
  final List<String> requiredReviews;
  final List<String> nextActions;

  const ReadinessResult({
    required this.score,
    required this.readinessLabel,
    required this.readinessDescription,
    required this.sections,
    required this.missingItems,
    required this.requiredReviews,
    required this.nextActions,
  });
}

class _ScoreBuilder {
  final String title;
  int earned = 0;
  int possible = 0;
  final List<String> missing = [];

  _ScoreBuilder(this.title);

  void check(bool condition, int points, String missingText) {
    possible += points;
    if (condition) {
      earned += points;
    } else {
      missing.add(missingText);
    }
  }

  SectionScore build() => SectionScore(
        title: title,
        earned: earned,
        possible: possible,
        missing: missing,
      );
}

ReadinessResult evaluateReadiness(IntakeData data) {
  final sections = <_ScoreBuilder>[];

  final opportunity = _ScoreBuilder('Opportunity and application');
  opportunity.check(data.has(data.customerName), 3, 'Customer / account name');
  opportunity.check(data.has(data.application), 4, 'Application or operation type');
  opportunity.check(data.has(data.processDescription), 4, 'Process description');
  opportunity.check(data.has(data.desiredOutcome), 4, 'Customer desired outcome');
  sections.add(opportunity);

  final contaminant = _ScoreBuilder('Contaminant and exposure context');
  contaminant.check(data.has(data.contaminantName), 4, 'Contaminant or material name');
  contaminant.check(data.physicalForm != 'Unknown', 4, 'Physical form');
  contaminant.check(data.generationFrequency != 'Unknown', 3, 'Generation frequency');
  contaminant.check(data.has(data.durationPerShift), 2, 'Duration per shift');
  contaminant.check(data.contaminantTraits.isNotEmpty, 3, 'Contaminant traits');
  contaminant.check(data.toxicity != 'Unknown', 2, 'Toxicity / health-hazard context');
  contaminant.check(data.combustibleStatus != 'Unknown', 2, 'Combustible-dust status');
  contaminant.check(data.dhaStatus != 'Unknown', 2, 'Dust hazard analysis status');
  sections.add(contaminant);

  final source = _ScoreBuilder('Source and workstation');
  source.check(data.hoodType != 'Not sure', 3, 'Existing or planned hood type');
  source.check(data.enclosureLevel != 'Unknown', 3, 'Source enclosure level');
  source.check(data.workerProximity != 'Unknown', 3, 'Worker proximity to source');
  source.check(data.crossdrafts != 'Unknown', 3, 'Crossdraft conditions');
  source.check(data.has(data.materialHandling), 3, 'Material-handling / access constraints');
  source.check(data.walkaroundCaptures.length >= 3, 5, 'At least three walkaround capture items');
  sections.add(source);

  final system = _ScoreBuilder('Existing system or installation context');
  system.check(data.systemStatus != 'Unknown', 2, 'Existing collector status');
  if (data.systemStatus == 'Existing collector') {
    system.check(data.has(data.existingMakeModel), 3, 'Collector make / model');
    system.check(data.has(data.systemAge), 2, 'System age');
    system.check(data.has(data.measuredAirflow), 2, 'Measured or design airflow');
    system.check(data.has(data.differentialPressure), 2, 'Collector differential pressure');
    system.check(data.has(data.filterChangeFrequency), 2, 'Filter change frequency');
    system.check(data.currentIssues.isNotEmpty, 2, 'Current system issues');
  } else if (data.systemStatus == 'No existing collector') {
    system.check(data.has(data.spaceConstraints), 4, 'Space / installation constraints');
    system.check(data.has(data.utilityAccess), 3, 'Available utilities');
    system.check(data.dischargePreference != 'Undecided', 3, 'Discharge or recirculation preference');
    system.check(data.walkaroundCaptures.contains('Floor layout'), 3, 'Floor layout capture');
  } else {
    system.possible += 13;
    system.missing.add('Confirm whether a collector exists and capture system context');
  }
  sections.add(system);

  final commercial = _ScoreBuilder('Commercial path and stakeholders');
  commercial.check(data.timeline != 'Unknown', 3, 'Decision / project timeline');
  commercial.check(data.decisionStage != 'Unknown', 3, 'Decision stage');
  commercial.check(data.budgetStatus != 'Unknown', 3, 'Budget status');
  commercial.check(data.stakeholders.isNotEmpty, 3, 'Known stakeholders');
  commercial.check(data.has(data.decisionProcess), 3, 'Decision process / next commercial step');
  sections.add(commercial);

  final builtSections = sections.map((section) => section.build()).toList();
  final earned = builtSections.fold<int>(0, (sum, section) => sum + section.earned);
  final possible = builtSections.fold<int>(0, (sum, section) => sum + section.possible);
  final score = possible == 0 ? 0 : ((earned / possible) * 100).round();

  final requiredReviews = <String>[];
  if (data.combustibleStatus == 'Confirmed combustible' || data.combustibleStatus == 'Suspected') {
    requiredReviews.add('Combustible-dust engineering/EHS review');
  }
  if (data.combustibleStatus == 'Unknown') {
    requiredReviews.add('Combustible-dust status confirmation');
  }
  if (data.dhaStatus == 'None' || data.dhaStatus == 'Expired' || data.dhaStatus == 'Unknown') {
    requiredReviews.add('Dust hazard analysis status review');
  }
  if (data.toxicity == 'High concern' || data.toxicity == 'Unknown') {
    requiredReviews.add('Industrial hygiene / toxicity review');
  }
  if (data.recirculationInterest || data.dischargePreference == 'Recirculate filtered air') {
    requiredReviews.add('Recirculation suitability and monitoring review');
  }
  if (data.processChanged && data.systemStatus == 'Existing collector') {
    requiredReviews.add('Existing-system change-management review');
  }

  final missingItems = builtSections.expand((section) => section.missing).toList();

  String label;
  String description;
  if (score >= 85 && requiredReviews.isEmpty) {
    label = 'RFQ-ready';
    description = 'Strong discovery package. Route for engineering review and quote preparation.';
  } else if (score >= 75) {
    label = 'Technical review required';
    description = 'Discovery is substantially complete, but safety, application, or system reviews must be resolved before quoting.';
  } else if (score >= 60) {
    label = 'Budgetary review possible';
    description = 'Enough information for a budgetary path, but key gaps remain.';
  } else {
    label = 'More discovery needed';
    description = 'Do not treat this as quote-ready until the missing information is collected.';
  }

  final nextActions = <String>[];
  if (missingItems.isNotEmpty) {
    nextActions.add('Collect the top missing walkaround items before leaving the site.');
  }
  if (requiredReviews.isNotEmpty) {
    nextActions.add('Create engineering/EHS review request with the listed escalation triggers.');
  }
  if (score >= 60) {
    nextActions.add('Draft customer recap and confirm assumptions, timeline, and next commercial step.');
  } else {
    nextActions.add('Schedule a follow-up walkaround or technical call with the appropriate plant contact.');
  }
  if (data.systemStatus == 'Existing collector') {
    nextActions.add('Record installed-base and filter lifecycle details for aftermarket follow-up.');
  }
  if (score >= 85 && requiredReviews.isEmpty) {
    nextActions.add('Prepare the RFQ handoff packet and internal quote review.');
  }

  return ReadinessResult(
    score: score,
    readinessLabel: label,
    readinessDescription: description,
    sections: builtSections,
    missingItems: missingItems,
    requiredReviews: requiredReviews.toSet().toList(),
    nextActions: nextActions,
  );
}

String buildOpportunitySummary(IntakeData data, ReadinessResult result) {
  String value(String text, [String fallback = 'Not captured']) =>
      text.trim().isEmpty ? fallback : text.trim();
  String setValue(Set<String> values) => values.isEmpty ? 'Not captured' : values.join(', ');

  final buffer = StringBuffer()
    ..writeln('APC GUIDED OPPORTUNITY INTAKE')
    ..writeln('Readiness: ${result.score}/100 — ${result.readinessLabel}')
    ..writeln('')
    ..writeln('CUSTOMER / APPLICATION')
    ..writeln('Customer: ${value(data.customerName)}')
    ..writeln('Site: ${value(data.siteName)}')
    ..writeln('Contact: ${value(data.contactName)}')
    ..writeln('Application: ${value(data.application)}')
    ..writeln('Process: ${value(data.processDescription)}')
    ..writeln('Desired outcome: ${value(data.desiredOutcome)}')
    ..writeln('')
    ..writeln('CONTAMINANT / RISK CONTEXT')
    ..writeln('Contaminant: ${value(data.contaminantName)}')
    ..writeln('Physical form: ${data.physicalForm}')
    ..writeln('Generation: ${data.generationFrequency}; duration: ${value(data.durationPerShift)}')
    ..writeln('Traits: ${setValue(data.contaminantTraits)}')
    ..writeln('Toxicity: ${data.toxicity}')
    ..writeln('Combustible status: ${data.combustibleStatus}; DHA: ${data.dhaStatus}')
    ..writeln('')
    ..writeln('SOURCE / WORKSTATION')
    ..writeln('Hood type: ${data.hoodType}')
    ..writeln('Enclosure: ${data.enclosureLevel}')
    ..writeln('Worker proximity: ${data.workerProximity}')
    ..writeln('Crossdrafts: ${data.crossdrafts}; personnel fans: ${data.personnelFans ? 'Yes' : 'No'}')
    ..writeln('Material handling / access: ${value(data.materialHandling)}')
    ..writeln('Walkaround captures: ${setValue(data.walkaroundCaptures)}')
    ..writeln('')
    ..writeln('SYSTEM CONTEXT')
    ..writeln('System status: ${data.systemStatus}');

  if (data.systemStatus == 'Existing collector') {
    buffer
      ..writeln('Collector: ${value(data.existingMakeModel)}')
      ..writeln('Age: ${value(data.systemAge)}')
      ..writeln('Airflow: ${value(data.measuredAirflow)}')
      ..writeln('Differential pressure: ${value(data.differentialPressure)}')
      ..writeln('Filter change frequency: ${value(data.filterChangeFrequency)}')
      ..writeln('Current issues: ${setValue(data.currentIssues)}');
  } else {
    buffer
      ..writeln('Space constraints: ${value(data.spaceConstraints)}')
      ..writeln('Utilities: ${value(data.utilityAccess)}')
      ..writeln('Discharge preference: ${data.dischargePreference}');
  }

  buffer
    ..writeln('Recirculation interest: ${data.recirculationInterest ? 'Yes' : 'No'}')
    ..writeln('')
    ..writeln('COMMERCIAL PATH')
    ..writeln('Stakeholders: ${setValue(data.stakeholders)}')
    ..writeln('Budget: ${data.budgetStatus}; timeline: ${data.timeline}; stage: ${data.decisionStage}')
    ..writeln('Decision process / next step: ${value(data.decisionProcess)}')
    ..writeln('')
    ..writeln('REQUIRED REVIEWS')
    ..writeln(result.requiredReviews.isEmpty ? 'None triggered by captured answers.' : result.requiredReviews.map((item) => '- $item').join('\n'))
    ..writeln('')
    ..writeln('MISSING INFORMATION')
    ..writeln(result.missingItems.isEmpty ? 'None.' : result.missingItems.map((item) => '- $item').join('\n'))
    ..writeln('')
    ..writeln('NEXT ACTIONS')
    ..writeln(result.nextActions.map((item) => '- $item').join('\n'))
    ..writeln('')
    ..writeln('Guardrail: This is a sales-discovery and RFQ-readiness summary, not a ventilation design, safety determination, or code-compliance review.');

  if (data.notes.trim().isNotEmpty) {
    buffer
      ..writeln('')
      ..writeln('NOTES')
      ..writeln(data.notes.trim());
  }

  return buffer.toString();
}
