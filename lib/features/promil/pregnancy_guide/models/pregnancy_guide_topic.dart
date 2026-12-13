enum PregnancyGuideTopicType {
  saranHariIni,
  berhubungan,
  tesLh,
  tesHcg,
}

class PregnancyGuideEducation {
  final PregnancyGuideTopicType type;
  final String title;
  final String subtitle;
  final String whatIsIt;
  final List<String> functions;
  final String importanceLevel;
  final String isItMandatory;
  final String bestTimeAndTips;

  const PregnancyGuideEducation({
    required this.type,
    required this.title,
    required this.subtitle,
    required this.whatIsIt,
    required this.functions,
    required this.importanceLevel,
    required this.isItMandatory,
    required this.bestTimeAndTips,
  });
}