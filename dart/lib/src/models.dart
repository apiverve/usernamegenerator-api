/// Response models for the Username Generator API.

/// API Response wrapper.
class UsernamegeneratorResponse {
  final String status;
  final dynamic error;
  final UsernamegeneratorData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  UsernamegeneratorResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory UsernamegeneratorResponse.fromJson(Map<String, dynamic> json) => UsernamegeneratorResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? UsernamegeneratorData.fromJson(json['data']) : null,
    premium: json['premium'] != null ? PremiumInfo.fromJson(json['premium']) : null,
  );

  Map<String, dynamic> toJson() => {
    'status': status,
    if (error != null) 'error': error,
    if (data != null) 'data': data,
    if (premium != null) 'premium': premium!.toJson(),
  };
}

/// Describes fields the current plan does not unlock. Locked fields arrive as null
/// in [data], and [lockedFields] names them (nested ones use dot paths).
class PremiumInfo {
  final String? message;
  final String? upgradeUrl;
  final List<String>? lockedFields;

  PremiumInfo({this.message, this.upgradeUrl, this.lockedFields});

  factory PremiumInfo.fromJson(Map<String, dynamic> json) => PremiumInfo(
    message: json['message'] as String?,
    upgradeUrl: json['upgrade_url'] as String?,
    lockedFields: (json['locked_fields'] as List?)?.map((e) => e.toString()).toList(),
  );

  Map<String, dynamic> toJson() => {
    if (message != null) 'message': message,
    if (upgradeUrl != null) 'upgrade_url': upgradeUrl,
    if (lockedFields != null) 'locked_fields': lockedFields,
  };
}

/// Response data for the Username Generator API.

class UsernamegeneratorData {
  num? count;
  List<String>? suggestions;
  String? email;
  dynamic platform;
  dynamic maxLength;

  UsernamegeneratorData({
    this.count,
    this.suggestions,
    this.email,
    this.platform,
    this.maxLength,
  });

  factory UsernamegeneratorData.fromJson(Map<String, dynamic> json) => UsernamegeneratorData(
      count: json['count'],
      suggestions: (json['suggestions'] as List?)?.cast<String>(),
      email: json['email'],
      platform: json['platform'],
      maxLength: json['maxLength'],
    );
}

class UsernamegeneratorRequest {
  String email;
  int? count;
  String? platform;
  int? maxLength;

  UsernamegeneratorRequest({
    required this.email,
    this.count,
    this.platform,
    this.maxLength,
  });

  Map<String, dynamic> toJson() => {
      'email': email,
      if (count != null) 'count': count,
      if (platform != null) 'platform': platform,
      if (maxLength != null) 'maxLength': maxLength,
    };
}
