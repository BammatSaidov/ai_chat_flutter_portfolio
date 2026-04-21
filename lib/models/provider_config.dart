class ProviderConfig {
  const ProviderConfig({
    required this.providerName,
    required this.apiKey,
    required this.modelName,
  });

  final String providerName;
  final String apiKey;
  final String modelName;

  ProviderConfig copyWith({
    String? providerName,
    String? apiKey,
    String? modelName,
  }) {
    return ProviderConfig(
      providerName: providerName ?? this.providerName,
      apiKey: apiKey ?? this.apiKey,
      modelName: modelName ?? this.modelName,
    );
  }
}
