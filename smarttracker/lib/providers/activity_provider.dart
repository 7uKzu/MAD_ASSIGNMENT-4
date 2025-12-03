import 'package:flutter/foundation.dart';

class ActivityProvider extends ChangeNotifier {
  final repo;
  List<Activity> items = [];
  bool loading = false;

  ActivityProvider(this.repo);

  Future<void> load() async {
    loading = true;
    notifyListeners();
    items = await repo.fetch();
    await repo.cache(items.take(5).toList());
    loading = false;
    notifyListeners();
  }

  Future<void> add(Activity a) async {
    await repo.add(a);
    await load();
  }

  Future<void> remove(String id) async {
    await repo.remove(id);
    await load();
  }
}
