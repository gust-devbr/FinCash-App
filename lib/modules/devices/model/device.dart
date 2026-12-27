class Device {
  final String id;
  final String sessionId;
  final String? deviceName;
  final String? platform;
  final String? appName;
  final String? appVersion;
  final String? deviceType;
  final String? browser;
  final String? operatingSystem;
  final String? ipAddress;
  final DateTime lastActiveAt;
  final DateTime? expiresAt;
  final DateTime? revokedAt;
  final DateTime createdAt;
  final bool isCurrent;
  final bool isActive;

  Device({
    required this.id,
    required this.sessionId,
    this.appName,
    this.appVersion,
    this.platform,
    this.deviceName,
    this.deviceType,
    this.browser,
    this.operatingSystem,
    this.ipAddress,
    required this.lastActiveAt,
    this.expiresAt,
    this.revokedAt,
    required this.createdAt,
    required this.isCurrent,
    required this.isActive,
  });

  factory Device.fromJson(Map<String, dynamic> json) {
    return Device(
      id: json['id'],
      sessionId: json['sessionId'],
      platform: json['platform'],
      appName: json['appName'],
      appVersion: json['appVersion'],
      deviceName: json['deviceName'],
      deviceType: json['deviceType'],
      browser: json['browser'],
      operatingSystem: json['operatingSystem'],
      ipAddress: json['ipAddress'],
      lastActiveAt: DateTime.parse(json['lastActiveAt']),
      expiresAt: json['expiresAt'] != null
          ? DateTime.parse(json['expiresAt'])
          : null,
      revokedAt: json['revokedAt'] != null
          ? DateTime.parse(json['revokedAt'])
          : null,
      createdAt: DateTime.parse(json['createdAt']),
      isCurrent: json['isCurrent'],
      isActive: json['isActive'],
    );
  }

  // Map<String, dynamic> toJson() {
  //   return {
  //     'id': id,
  //     'sessionId': sessionId,
  //     'deviceName': deviceName,
  //     'deviceType': deviceType,
  //     'browser': browser,
  //     'operatingSystem': operatingSystem,
  //     'ipAddress': ipAddress,
  //     'lastActiveAt': lastActiveAt.toIso8601String(),
  //     'expiresAt': expiresAt?.toIso8601String(),
  //     'revokedAt': revokedAt?.toIso8601String(),
  //     'createdAt': createdAt.toIso8601String(),
  //     'isCurrent': isCurrent,
  //     'isActive': isActive,
  //   };
  // }
}
