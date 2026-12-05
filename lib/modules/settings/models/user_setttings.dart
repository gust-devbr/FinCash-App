import 'package:fincash/modules/settings/models/theme_preference.dart';
import 'package:fincash/modules/transaction/model/transaction_type.dart';

class UserSettings {
  final String id;
  final TransactionType defaultTransactionType;
  final ThemePreference theme;

  UserSettings({
    required this.id,
    required this.defaultTransactionType,
    required this.theme,
  });

  factory UserSettings.fromJson(Map<String, dynamic> json) {
    return UserSettings(
      id: json['id'] as String,
      defaultTransactionType: TransactionType.fromApi(
        json['defaultTransactionType'] as String,
      ),
      theme: ThemePreference.fromApi(json['theme'] as String),
    );
  }
}
