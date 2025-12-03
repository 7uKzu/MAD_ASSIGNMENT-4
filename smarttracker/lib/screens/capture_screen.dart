class CaptureScreen extends StatefulWidget {
  @override
  State<CaptureScreen> createState() => _CaptureScreenState();
}

class _CaptureScreenState extends State<CaptureScreen> {
  late CameraController cam;
  bool ready = false;

  @override
  void initState() {
    super.initState();
    load();
  }

  void load() async {
    final cams = await availableCameras();
    cam = CameraController(cams.first, ResolutionPreset.medium);
    await cam.initialize();
    setState(() => ready = true);
  }

  @override
  Widget build(context) {
    if (!ready) return Container();

    return Scaffold(
      body: CameraPreview(cam),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.check),
        onPressed: () async {
          final img = await CameraService().captureImage(cam);
          final pos = await LocationService().getLiveLocation();
          final act = Activity(
            id: DateTime.now().millisecondsSinceEpoch.toString(),
            lat: pos.latitude,
            lng: pos.longitude,
            timestamp: DateTime.now().toIso8601String(),
            imageBase64: img,
          );
          context.read<ActivityProvider>().add(act);
          Navigator.pop(context);
        },
      ),
    );
  }
}
