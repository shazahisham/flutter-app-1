import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'recognition_result_screen.dart'; // 👈 ADD THIS

class AttendanceCaptureScreen extends StatefulWidget {
  const AttendanceCaptureScreen({super.key});

  @override
  State<AttendanceCaptureScreen> createState() =>
      _AttendanceCaptureScreenState();
}

class _AttendanceCaptureScreenState extends State<AttendanceCaptureScreen> {
  CameraController? _controller;
  Future<void>? _initializeControllerFuture;
  XFile? _capturedImage;
  bool _isRearCameraSelected = true;

  @override
  void initState() {
    super.initState();
    _setupCamera();
  }

  Future<void> _setupCamera() async {
    try {
      final cameras = await availableCameras();

      if (cameras.isEmpty) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('No camera found on this device/browser.'),
            behavior: SnackBarBehavior.floating,
          ),
        );
        return;
      }

      CameraDescription selectedCamera = cameras.first;

      if (cameras.length > 1) {
        try {
          selectedCamera = cameras.firstWhere(
            (camera) => _isRearCameraSelected
                ? camera.lensDirection == CameraLensDirection.back
                : camera.lensDirection == CameraLensDirection.front,
            orElse: () => cameras.first,
          );
        } catch (_) {
          selectedCamera = cameras.first;
        }
      }

      final controller = CameraController(
        selectedCamera,
        ResolutionPreset.medium,
        enableAudio: false,
      );

      final initializeFuture = controller.initialize();

      setState(() {
        _controller = controller;
        _initializeControllerFuture = initializeFuture;
        _capturedImage = null;
      });

      await initializeFuture;

      if (mounted) {
        setState(() {});
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Camera error: $e'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  Future<void> _switchCamera() async {
    _isRearCameraSelected = !_isRearCameraSelected;
    await _controller?.dispose();
    _controller = null;
    _initializeControllerFuture = null;
    if (mounted) setState(() {});
    await _setupCamera();
  }

  Future<void> _capturePhoto() async {
    try {
      if (_controller == null || _initializeControllerFuture == null) return;

      await _initializeControllerFuture;
      final image = await _controller!.takePicture();

      if (!mounted) return;

      setState(() {
        _capturedImage = image;
      });
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Failed to capture photo: $e')));
    }
  }

  void _clearPhoto() {
    setState(() {
      _capturedImage = null;
    });
  }

  // 🔥 UPDATED FUNCTION (IMPORTANT)
  void _useThisPhoto() {
    if (_capturedImage == null) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const RecognitionResultScreen(
          studentName: 'Sarah Johnson',
          studentId: 'CS-2021-001',
          status: 'Present',
          confidence: 0.96,
          warningMessage: '',
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  Widget _buildTopSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 40, 20, 28),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF2563EB), Color(0xFF1D4ED8)],
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(28)),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
          ),
          const Expanded(
            child: Text(
              'Attendance Capture',
              style: TextStyle(color: Colors.white, fontSize: 22),
            ),
          ),
          IconButton(
            onPressed: _switchCamera,
            icon: const Icon(Icons.flip_camera_android, color: Colors.white),
          ),
        ],
      ),
    );
  }

  Widget _buildCameraCard() {
    return Container(
      height: 350,
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(20),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: _capturedImage != null
            ? Image.network(_capturedImage!.path, fit: BoxFit.cover)
            : FutureBuilder(
                future: _initializeControllerFuture,
                builder: (context, snapshot) {
                  if (_controller == null) {
                    return const Center(child: Text('No camera'));
                  }
                  if (snapshot.connectionState == ConnectionState.done) {
                    return CameraPreview(_controller!);
                  }
                  return const Center(child: CircularProgressIndicator());
                },
              ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final hasPhoto = _capturedImage != null;

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildTopSection(),
            const SizedBox(height: 20),
            _buildCameraCard(),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: hasPhoto ? _clearPhoto : _capturePhoto,
              child: Text(hasPhoto ? 'Retake' : 'Capture'),
            ),
            if (hasPhoto)
              ElevatedButton(
                onPressed: _useThisPhoto,
                child: const Text('Use This Photo'),
              ),
          ],
        ),
      ),
    );
  }
}
