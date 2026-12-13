enum PcosRiskLevel {
  rendah,
  sedang,
  tinggi,
}

class PcosScreeningResult {
  final PcosRiskLevel riskLevel;
  final int totalScore;
  final int maxScore;
  final String headline;
  final String summary;
  final List<String> nextSteps;
  final String disclaimer;

  const PcosScreeningResult({
    required this.riskLevel,
    required this.totalScore,
    required this.maxScore,
    required this.headline,
    required this.summary,
    required this.nextSteps,
    required this.disclaimer,
  });
}