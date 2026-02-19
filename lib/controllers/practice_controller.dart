import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:get/get.dart';
import '../models/practice_model.dart';
import '../services/firebase_service.dart';
import '../services/notification_service.dart';

class PracticeController extends GetxController {
  final FirebaseService _firebaseService = FirebaseService();
  final NotificationService _notificationService = NotificationService();

  var title = ''.obs;
  var selectedTime = ''.obs;
  var audioFile = Rx<File?>(null);
  var isLoading = false.obs;

  var practiceList = <PracticeModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    fetchPractices();
  }

  void fetchPractices() {
    _firebaseService.getPractices().listen((data) {
      practiceList.value = data;
    });
  }

  Future<void> pickAudio() async {
    try {
      FilePickerResult? result =
      await FilePicker.platform.pickFiles(type: FileType.audio);

      if (result == null || result.files.single.path == null) {
        Get.snackbar("Info", "No audio selected");
        return;
      }

      final String path = result.files.single.path!;
      final File file = File(path);

      if (!await file.exists()) {
        Get.snackbar("Error", "Selected audio file not found");
        return;
      }

      int size = await file.length();
      if (size == 0) {
        Get.snackbar("Error", "Audio file is empty");
        return;
      }

      audioFile.value = file;

      print("Audio Path: $path");
      print("File Size: $size bytes");

      Get.snackbar("Success", "Audio selected successfully");
    } catch (e) {
      print("Pick Audio Error: $e");
      Get.snackbar("Error", "Failed to pick audio");
    }
  }

  Future<void> savePractice() async {
    try {
      if (title.value.trim().isEmpty) {
        Get.snackbar("Error", "Please enter title");
        return;
      }

      if (selectedTime.value.trim().isEmpty) {
        Get.snackbar("Error", "Please select time");
        return;
      }

      if (audioFile.value == null) {
        Get.snackbar("Error", "Please upload audio file");
        return;
      }

      final File file = audioFile.value!;

      if (!await file.exists()) {
        Get.snackbar("Error", "Audio file not found");
        return;
      }

      final int size = await file.length();
      if (size == 0) {
        Get.snackbar("Error", "Audio file is empty");
        return;
      }

      final String timeString = selectedTime.value;

      if (!timeString.contains(":")) {
        Get.snackbar("Error", "Invalid time format");
        return;
      }

      final List<String> parts = timeString.split(":");

      if (parts.length != 2) {
        Get.snackbar("Error", "Invalid time selected");
        return;
      }

      final int? hour = int.tryParse(parts[0]);
      final int? minute = int.tryParse(parts[1]);

      if (hour == null || minute == null) {
        Get.snackbar("Error", "Invalid time values");
        return;
      }

      isLoading.value = true;

      print("Title: ${title.value}");
      print("Time: $timeString");
      print("Uploading file: ${file.path}");

      final String audioUrl = await _firebaseService.uploadAudio(file);

      print("Audio Uploaded URL: $audioUrl");

      final PracticeModel model = PracticeModel(
        id: '',
        title: title.value.trim(),
        audioUrl: audioUrl,
        time: timeString,
      );

      await _firebaseService.savePractice(model);
      await _notificationService.scheduleDailyNotification(
        id: DateTime.now().millisecondsSinceEpoch ~/ 1000,
        title: "Practice Reminder",
        body: title.value.trim(),
        hour: hour,
        minute: minute,
        audioUrl: audioUrl,
      );

      Get.snackbar("Success", "Reminder saved successfully");


      Get.offAllNamed('/practice-list');

      clearFields();
    } catch (e, stack) {
      print("Save Practice Error: $e");
      print("Stack Trace: $stack");
      Get.snackbar("Error", "Failed to save reminder");
    } finally {
      isLoading.value = false;
    }
  }

  void clearFields() {
    title.value = '';
    selectedTime.value = '';
    audioFile.value = null;
  }
}
