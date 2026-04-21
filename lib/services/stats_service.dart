import '../data/mock_data.dart';
import '../models/daily_cost.dart';
import '../models/token_usage.dart';

class StatsSummary {
  const StatsSummary({
    required this.totalInputTokens,
    required this.totalOutputTokens,
    required this.totalCost,
    required this.items,
  });

  final int totalInputTokens;
  final int totalOutputTokens;
  final double totalCost;
  final List<TokenUsage> items;
}

class StatsService {
  StatsSummary getSummary() {
    final items = MockData.tokenUsages;
    final input = items.fold<int>(0, (sum, item) => sum + item.inputTokens);
    final output = items.fold<int>(0, (sum, item) => sum + item.outputTokens);
    final cost = items.fold<double>(0, (sum, item) => sum + item.totalCost);

    return StatsSummary(
      totalInputTokens: input,
      totalOutputTokens: output,
      totalCost: cost,
      items: items,
    );
  }

  List<DailyCost> getDailyCosts() {
    return MockData.dailyCosts;
  }
}
