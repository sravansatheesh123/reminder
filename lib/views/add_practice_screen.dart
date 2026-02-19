import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/practice_controller.dart';

class AddPracticeScreen extends StatelessWidget {
  AddPracticeScreen({super.key});

  final PracticeController controller = Get.find();
  final TextEditingController titleController = TextEditingController();

  Future<void> pickTime(BuildContext context) async {
    final TimeOfDay? picked =
    await showTimePicker(context: context, initialTime: TimeOfDay.now());

    if (picked != null) {
      controller.selectedTime.value =
      "${picked.hour}:${picked.minute.toString().padLeft(2, '0')}";
    }
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final height = size.height;
    double padding = width * 0.05;
    double fontSize = width * 0.042;
    double buttonHeight = height * 0.065;
    double borderRadius = width * 0.03;

    const Color darkBlue = Color(0xFF0D47A1);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: darkBlue,
        elevation: 0,
        centerTitle: true,
        title: Text(
          "Add Daily Practice",
          style: TextStyle(
            color: Colors.white,
            fontSize: fontSize + 2,
            fontWeight: FontWeight.bold,
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(padding),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title TextField
              Text(
                "Title",
                style: TextStyle(
                  fontSize: fontSize,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: height * 0.01),
              TextField(
                controller: titleController,
                onChanged: (value) => controller.title.value = value,
                style: TextStyle(fontSize: fontSize),
                decoration: InputDecoration(
                  hintText: "Enter practice title",
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: EdgeInsets.symmetric(
                    horizontal: width * 0.04,
                    vertical: height * 0.02,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(borderRadius),
                    borderSide: BorderSide(color: Colors.grey.shade300),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(borderRadius),
                    borderSide: BorderSide(color: Colors.grey.shade300),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(borderRadius),
                    borderSide: const BorderSide(color: darkBlue, width: 1.5),
                  ),
                ),
              ),

              SizedBox(height: height * 0.03),
              Text(
                "Time",
                style: TextStyle(
                  fontSize: fontSize,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: height * 0.01),
              Obx(() => GestureDetector(
                onTap: () => pickTime(context),
                child: AbsorbPointer(
                  child: TextField(
                    style: TextStyle(fontSize: fontSize),
                    decoration: InputDecoration(
                      hintText: controller.selectedTime.value.isEmpty
                          ? "Pick Time"
                          : controller.selectedTime.value,
                      suffixIcon: Icon(
                        Icons.access_time,
                        color: darkBlue,
                        size: width * 0.06,
                      ),
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: width * 0.04,
                        vertical: height * 0.02,
                      ),
                      border: OutlineInputBorder(
                        borderRadius:
                        BorderRadius.circular(borderRadius),
                        borderSide:
                        BorderSide(color: Colors.grey.shade300),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius:
                        BorderRadius.circular(borderRadius),
                        borderSide:
                        BorderSide(color: Colors.grey.shade300),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius:
                        BorderRadius.circular(borderRadius),
                        borderSide:
                        const BorderSide(color: darkBlue, width: 1.5),
                      ),
                    ),
                  ),
                ),
              )),

              SizedBox(height: height * 0.05),
              Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      height: buttonHeight,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: darkBlue,
                          shape: RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius.circular(borderRadius),
                          ),
                        ),
                        onPressed: controller.pickAudio,
                        child: Text(
                          "Upload Audio",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: fontSize,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: width * 0.04),
                  Expanded(
                    child: Obx(() => SizedBox(
                      height: buttonHeight,
                      child: controller.isLoading.value
                          ? const Center(
                          child: CircularProgressIndicator())
                          : ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: darkBlue,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                                borderRadius),
                          ),
                        ),
                        onPressed: controller.savePractice,
                        child: Text(
                          "Save Reminder",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: fontSize,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    )),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
