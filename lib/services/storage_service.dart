import 'package:shared_preferences/shared_preferences.dart';

import '../core/constants/app_constants.dart';
import '../models/provider_config.dart';

class StorageService {
  static const _providerKey = 'provider_name';
  static const _apiKey = 'provider_api_key';
  static const _modelKey = 'provider_model_name';

  Future<ProviderConfig> loadConfig() async {
    final prefs = await SharedPreferences.getInstance();
    return ProviderConfig(
      providerName: prefs.getString(_providerKey) ?? AppConstants.providers.first,
      apiKey: prefs.getString(_apiKey) ?? '',
      modelName: prefs.getString(_modelKey) ?? AppConstants.defaultModel,
    );
  }

  Future<void> saveConfig(ProviderConfig config) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_providerKey, config.providerName);
    await prefs.setString(_apiKey, config.apiKey);
    await prefs.setString(_modelKey, config.modelName);
  }
}
