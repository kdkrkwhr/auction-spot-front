import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/user_models.dart';
import '../../data/user_repository.dart';

final meProvider = FutureProvider<UserMe>((ref) async {
  final repo = ref.watch(userRepositoryProvider);
  return repo.getMe();
});
