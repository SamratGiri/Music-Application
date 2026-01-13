import 'package:client/features/auth/models/auth_mode.dart';
import 'package:riverpod/legacy.dart';

final authModeProvider = StateProvider<AuthMode>((ref) => AuthMode.signup);
