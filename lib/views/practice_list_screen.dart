import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/practice_controller.dart';
import 'add_practice_screen.dart';

class PracticeListScreen extends StatelessWidget {
  final PracticeController controller = Get.put(PracticeController());

  PracticeListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final height = size.height;

    double titleFont = width * 0.045;
    double subtitleFont = width * 0.035;
    double iconSize = width * 0.06;
    double padding = width * 0.04;

    const Color darkBlue = Color(0xFF0D47A1);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: darkBlue,
        elevation: 0,
        centerTitle: true,
        title: Center(
          child: Text(
            "Daily Practices",
            style: TextStyle(
              color: Colors.white,
              fontSize: titleFont,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      floatingActionButton: SizedBox(
        width: width * 0.15,
        height: width * 0.15,
        child: FloatingActionButton(
          backgroundColor: darkBlue,
          onPressed: () => Get.to(() => AddPracticeScreen()),
          child: Icon(
            Icons.add,
            color: Colors.white,
            size: iconSize,
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: padding),
        child: Obx(() {
          if (controller.practiceList.isEmpty) {
            return Center(
              child: Text(
                "No Practices Added",
                style: TextStyle(
                  fontSize: titleFont,
                  color: Colors.black87,
                  fontWeight: FontWeight.w500,
                ),
              ),
            );
          }

          return ListView.builder(
            itemCount: controller.practiceList.length,
            itemBuilder: (context, index) {
              final item = controller.practiceList[index];

              return Container(
                margin: EdgeInsets.only(bottom: height * 0.015),
                padding: EdgeInsets.all(padding),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(width * 0.03),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: width * 0.02,
                      offset: const Offset(0, 2),
                    ),
                  ],
                  border: Border.all(color: Colors.grey.shade200),
                ),
                child: ListTile(
                  contentPadding: EdgeInsets.zero,
                  leading: Icon(
                    Icons.music_note,
                    color: darkBlue,
                    size: iconSize,
                  ),
                  title: Text(
                    item.title,
                    style: TextStyle(
                      fontSize: titleFont,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ),
                  subtitle: Text(
                    "Time: ${item.time}",
                    style: TextStyle(
                      fontSize: subtitleFont,
                      color: Colors.grey[700],
                    ),
                  ),
                ),
              );
            },
          );
        }),
      ),
    );
  }
}
