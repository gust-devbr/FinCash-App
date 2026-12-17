import 'package:fincash/core/auth/auth_controller.dart';
import 'package:fincash/core/auth/auth_storage.dart';

final authStorage = AuthStorage();
final authController = AuthController(authStorage);
