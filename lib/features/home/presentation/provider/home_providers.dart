import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../item/data/item_models.dart';
import '../../../item/data/item_repository.dart';

final selectedCategoryProvider = StateProvider<String>((_) => '전체');

final neighborhoodItemsProvider =
    FutureProvider.autoDispose.family<ItemListPage, int?>((ref, categoryId) {
  final repo = ref.watch(itemRepositoryProvider);
  return repo.listNeighborhood(categoryId: categoryId);
});
