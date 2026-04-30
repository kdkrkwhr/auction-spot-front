import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/report_models.dart';
import '../../data/report_repository.dart';

final myReportsProvider = FutureProvider.autoDispose<List<ReportRow>>((ref) {
  final repo = ref.watch(reportRepositoryProvider);
  return repo.mine();
});
