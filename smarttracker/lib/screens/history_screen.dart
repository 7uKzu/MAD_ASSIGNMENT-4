class HistoryScreen extends StatelessWidget {
  @override
  Widget build(context) {
    final p = context.watch<ActivityProvider>();

    return Scaffold(
      appBar: AppBar(title: Text("History")),
      body: p.loading
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: p.items.length,
              itemBuilder: (_, i) {
                final a = p.items[i];
                return ListTile(
                  title: Text(a.timestamp),
                  subtitle: Text("${a.lat}, ${a.lng}"),
                  trailing: IconButton(
                    icon: Icon(Icons.delete),
                    onPressed: () => p.remove(a.id),
                  ),
                );
              },
            ),
    );
  }
}
