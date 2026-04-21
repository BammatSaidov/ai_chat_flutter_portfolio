import 'package:flutter/material.dart';

import '../../services/stats_service.dart';
import '../../widgets/stat_card.dart';

class StatsScreen extends StatelessWidget {
  const StatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final summary = StatsService().getSummary();

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Stats',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(
              'Статистика использования токенов по моделям.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            StatCard(
              title: 'Всего input tokens',
              value: '${summary.totalInputTokens}',
              icon: Icons.input,
            ),
            StatCard(
              title: 'Всего output tokens',
              value: '${summary.totalOutputTokens}',
              icon: Icons.output,
            ),
            StatCard(
              title: 'Общая стоимость',
              value: '\$${summary.totalCost.toStringAsFixed(2)}',
              icon: Icons.attach_money,
            ),
            const SizedBox(height: 12),
            Text(
              'Разбивка по моделям',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            ...summary.items.map(
              (item) => Card(
                child: ListTile(
                  title: Text(item.model),
                  subtitle: Text(
                    'Input: ${item.inputTokens} • Output: ${item.outputTokens}',
                  ),
                  trailing: Text('\$${item.totalCost.toStringAsFixed(2)}'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
