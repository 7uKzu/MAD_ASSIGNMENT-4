class ActivityRepository {
  final api;
  final storage;

  ActivityRepository(this.api, this.storage);

  Future<List<Activity>> fetch() async {
    final list = await api.getActivities();
    return list.map((e) => Activity.fromJson(e)).toList();
  }

  Future<void> add(Activity a) async {
    await api.createActivity(a.toJson());
  }

  Future<void> remove(String id) async {
    await api.deleteActivity(id);
  }

  Future<void> cache(List<Activity> list) async {
    await storage.saveRecent(list.map((e) => e.toJson()).toList());
  }

  Future<List<Activity>> loadCache() async {
    final data = await storage.loadRecent();
    return data.map((e) => Activity.fromJson(e)).toList();
  }
}
