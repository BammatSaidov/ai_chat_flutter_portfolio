class TokenUsage {
  const TokenUsage({
    required this.model,
    required this.inputTokens,
    required this.outputTokens,
    required this.totalCost,
    required this.createdAt,
  });

  final String model;
  final int inputTokens;
  final int outputTokens;
  final double totalCost;
  final DateTime createdAt;
}
