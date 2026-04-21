import 'package:flutter/material.dart';

class ProviderCard extends StatelessWidget {
  const ProviderCard({
    super.key,
    required this.provider,
    required this.model,
    required this.hasApiKey,
  });

  final String provider;
  final String model;
  final bool hasApiKey;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Текущий провайдер',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Text('Provider: $provider'),
            Text('Model: $model'),
            Text('API key: ${hasApiKey ? 'сохранен' : 'не задан'}'),
          ],
        ),
      ),
    );
  }
}
