class PcosOption {
  final String label;
  final String? helperText;
  final int score;

  const PcosOption({
    required this.label,
    this.helperText,
    required this.score,
  });
}

class PcosQuestion {
  final String id;
  final String question;
  final String? category;
  final List<PcosOption> options;

  const PcosQuestion({
    required this.id,
    required this.question,
    this.category,
    required this.options,
  });
}