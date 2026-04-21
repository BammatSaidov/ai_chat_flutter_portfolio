class ProviderService {
  String detectProvider(String apiKey) {
    if (apiKey.startsWith('sk-or-vv-')) {
      return 'VSEGPT';
    }
    if (apiKey.startsWith('sk-or-v1-')) {
      return 'OpenRouter';
    }
    return 'Unknown';
  }

  bool isKeyFormatValid(String apiKey, String provider) {
    if (provider == 'VSEGPT') {
      return apiKey.startsWith('sk-or-vv-');
    }
    if (provider == 'OpenRouter') {
      return apiKey.startsWith('sk-or-v1-');
    }
    return apiKey.isNotEmpty;
  }
}
