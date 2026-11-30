/// Response models for the Tax ID Validator API.

/// API Response wrapper.
class TaxidvalidatorResponse {
  final String status;
  final dynamic error;
  final TaxidvalidatorData? data;

  /// Set only when the current plan locks one or more fields; null otherwise.
  final PremiumInfo? premium;

  TaxidvalidatorResponse({
    required this.status,
    this.error,
    this.data,
    this.premium,
  });

  factory TaxidvalidatorResponse.fromJson(Map<String, dynamic> json) => TaxidvalidatorResponse(
    status: json['status'] as String? ?? '',
    error: json['error'],
    data: json['data'] != null ? TaxidvalidatorData.fromJson(json['data']) : null,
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

/// Response data for the Tax ID Validator API.

class TaxidvalidatorData {
  bool? valid;
  String? taxid;
  String? type;
  String? typeFull;
  String? format;
  String? normalized;
  String? digitsOnly;
  String? masked;
  String? last4;
  bool? isPlaceholder;
  TaxidvalidatorDataValidationDetails? validationDetails;
  num? riskScore;
  String? riskLevel;
  dynamic error;

  TaxidvalidatorData({
    this.valid,
    this.taxid,
    this.type,
    this.typeFull,
    this.format,
    this.normalized,
    this.digitsOnly,
    this.masked,
    this.last4,
    this.isPlaceholder,
    this.validationDetails,
    this.riskScore,
    this.riskLevel,
    this.error,
  });

  factory TaxidvalidatorData.fromJson(Map<String, dynamic> json) => TaxidvalidatorData(
      valid: json['valid'],
      taxid: json['taxid'],
      type: json['type'],
      typeFull: json['type_full'],
      format: json['format'],
      normalized: json['normalized'],
      digitsOnly: json['digits_only'],
      masked: json['masked'],
      last4: json['last4'],
      isPlaceholder: json['is_placeholder'],
      validationDetails: json['validation_details'] != null ? TaxidvalidatorDataValidationDetails.fromJson(json['validation_details']) : null,
      riskScore: json['risk_score'],
      riskLevel: json['risk_level'],
      error: json['error'],
    );
}

class TaxidvalidatorDataValidationDetails {
  bool? formatValid;
  bool? areaNumberValid;
  bool? groupNumberValid;
  bool? serialNumberValid;

  TaxidvalidatorDataValidationDetails({
    this.formatValid,
    this.areaNumberValid,
    this.groupNumberValid,
    this.serialNumberValid,
  });

  factory TaxidvalidatorDataValidationDetails.fromJson(Map<String, dynamic> json) => TaxidvalidatorDataValidationDetails(
      formatValid: json['format_valid'],
      areaNumberValid: json['area_number_valid'],
      groupNumberValid: json['group_number_valid'],
      serialNumberValid: json['serial_number_valid'],
    );
}

class TaxidvalidatorRequest {
  String taxid;
  String? type;

  TaxidvalidatorRequest({
    required this.taxid,
    this.type,
  });

  Map<String, dynamic> toJson() => {
      'taxid': taxid,
      if (type != null) 'type': type,
    };
}
