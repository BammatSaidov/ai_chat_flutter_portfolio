import '../models/chat_message.dart';
import '../models/daily_cost.dart';
import '../models/token_usage.dart';

class MockData {
  static List<ChatMessage> chatMessages = [
    ChatMessage(
      text: 'Привет! Это демо-экран AI Chat Flutter.',
      isUser: false,
      timestamp: DateTime.now().subtract(const Duration(minutes: 8)),
    ),
    ChatMessage(
      text: 'Покажи статистику токенов и расходы по дням.',
      isUser: true,
      timestamp: DateTime.now().subtract(const Duration(minutes: 7)),
    ),
    ChatMessage(
      text: 'Открой вкладки Stats и Costs внизу экрана.',
      isUser: false,
      timestamp: DateTime.now().subtract(const Duration(minutes: 6)),
    ),
  ];

  static List<TokenUsage> tokenUsages = [
    TokenUsage(
      model: 'Claude 3.5 Sonnet',
      inputTokens: 12500,
      outputTokens: 4300,
      totalCost: 1.82,
      createdAt: DateTime.now().subtract(const Duration(days: 1)),
    ),
    TokenUsage(
      model: 'GPT-4o Mini',
      inputTokens: 9800,
      outputTokens: 5100,
      totalCost: 0.94,
      createdAt: DateTime.now().subtract(const Duration(days: 2)),
    ),
    TokenUsage(
      model: 'DeepSeek Chat',
      inputTokens: 14700,
      outputTokens: 6400,
      totalCost: 0.73,
      createdAt: DateTime.now().subtract(const Duration(days: 3)),
    ),
  ];

  static List<DailyCost> dailyCosts = const [
    DailyCost(dateLabel: '15 Apr', amount: 0.42),
    DailyCost(dateLabel: '16 Apr', amount: 0.58),
    DailyCost(dateLabel: '17 Apr', amount: 0.31),
    DailyCost(dateLabel: '18 Apr', amount: 0.76),
    DailyCost(dateLabel: '19 Apr', amount: 0.49),
    DailyCost(dateLabel: '20 Apr', amount: 0.63),
    DailyCost(dateLabel: '21 Apr', amount: 0.55),
  ];
}
