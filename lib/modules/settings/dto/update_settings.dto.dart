import 'package:fincash/modules/settings/models/theme_preference.dart';
import 'package:fincash/modules/transaction/model/transaction_type.dart';

class UpdateSettingsDto {
  final TransactionType? defaultTransactionType;
  final ThemePreference? theme;

  UpdateSettingsDto({this.defaultTransactionType, this.theme});

  Map<String, dynamic> toJson() {
    return {
      if (defaultTransactionType != null)
        'defaultTransactionType': defaultTransactionType!.toApi(),

      if (theme != null) 'theme': theme!.toApi(),
    };
  }
}
