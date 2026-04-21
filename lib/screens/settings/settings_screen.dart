import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../models/provider_config.dart';
import '../../services/provider_service.dart';
import '../../services/storage_service.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final _formKey = GlobalKey<FormState>();
  final _apiKeyController = TextEditingController();
  final _modelController = TextEditingController();
  final _storageService = StorageService();
  final _providerService = ProviderService();

  String _selectedProvider = AppConstants.providers.first;
  String _detectedProvider = 'Unknown';

  @override
  void initState() {
    super.initState();
    _loadConfig();
  }

  Future<void> _loadConfig() async {
    final config = await _storageService.loadConfig();
    _apiKeyController.text = config.apiKey;
    _modelController.text = config.modelName;

    if (!mounted) return;
    setState(() {
      _selectedProvider = config.providerName;
      _detectedProvider = _providerService.detectProvider(config.apiKey);
    });
  }

  Future<void> _saveConfig() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final config = ProviderConfig(
      providerName: _selectedProvider,
      apiKey: _apiKeyController.text.trim(),
      modelName: _modelController.text.trim(),
    );

    await _storageService.saveConfig(config);

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Настройки сохранены')),
    );
  }

  void _detectProvider() {
    final provider = _providerService.detectProvider(_apiKeyController.text.trim());
    setState(() {
      _detectedProvider = provider;
    });
  }

  @override
  void dispose() {
    _apiKeyController.dispose();
    _modelController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Settings',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              Text(
                'Настройка AI-провайдера, API key и модели.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: _selectedProvider,
                decoration: const InputDecoration(labelText: 'Провайдер'),
                items: AppConstants.providers
                    .map(
                      (provider) => DropdownMenuItem<String>(
                        value: provider,
                        child: Text(provider),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value == null) return;
                  setState(() {
                    _selectedProvider = value;
                  });
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _apiKeyController,
                decoration: const InputDecoration(
                  labelText: 'API key',
                  hintText: 'sk-or-v1-... или sk-or-vv-...',
                ),
                validator: (value) {
                  final text = value?.trim() ?? '';
                  if (text.isEmpty) {
                    return 'Введите API key';
                  }
                  if (!_providerService.isKeyFormatValid(text, _selectedProvider)) {
                    return 'Ключ не соответствует выбранному провайдеру';
                  }
                  return null;
                },
                onChanged: (_) => _detectProvider(),
              ),
              const SizedBox(height: 8),
              Text('Определен провайдер по ключу: $_detectedProvider'),
              const SizedBox(height: 16),
              TextFormField(
                controller: _modelController,
                decoration: const InputDecoration(
                  labelText: 'Модель',
                  hintText: 'Например, openai/gpt-4o-mini',
                ),
                validator: (value) {
                  if ((value?.trim() ?? '').isEmpty) {
                    return 'Введите название модели';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _saveConfig,
                  child: const Text('Сохранить настройки'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
