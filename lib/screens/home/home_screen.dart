import 'package:flutter/material.dart';

import '../../data/mock_data.dart';
import '../../services/storage_service.dart';
import '../../widgets/message_bubble.dart';
import '../../widgets/provider_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _storageService = StorageService();
  String _provider = 'OpenRouter';
  String _model = 'openai/gpt-4o-mini';
  bool _hasApiKey = false;

  @override
  void initState() {
    super.initState();
    _loadConfig();
  }

  Future<void> _loadConfig() async {
    final config = await _storageService.loadConfig();
    if (!mounted) return;
    setState(() {
      _provider = config.providerName;
      _model = config.modelName;
      _hasApiKey = config.apiKey.isNotEmpty;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'AI Chat Flutter',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(
              'Главная страница приложения. Здесь можно показать текущий чат и активный AI-провайдер.',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 12),
            ProviderCard(
              provider: _provider,
              model: _model,
              hasApiKey: _hasApiKey,
            ),
            const SizedBox(height: 8),
            Text(
              'Демо-чат',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                itemCount: MockData.chatMessages.length,
                itemBuilder: (context, index) {
                  return MessageBubble(message: MockData.chatMessages[index]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
