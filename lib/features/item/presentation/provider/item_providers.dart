import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/item_models.dart';
import '../../data/item_repository.dart';

final itemDetailProvider =
    FutureProvider.autoDispose.family<ItemDetail, int>((ref, id) {
  final repo = ref.watch(itemRepositoryProvider);
  return repo.detail(id);
});

final myItemsProvider = FutureProvider.autoDispose<ItemListPage>((ref) {
  final repo = ref.watch(itemRepositoryProvider);
  return repo.listMine();
});
