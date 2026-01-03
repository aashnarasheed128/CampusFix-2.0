import 'dart:io';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:image_picker/image_picker.dart';

class ReportIssueScreen extends StatefulWidget {
  const ReportIssueScreen({super.key});

  @override
  State<ReportIssueScreen> createState() => _ReportIssueScreenState();
}

class _ReportIssueScreenState extends State<ReportIssueScreen> {
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();

  String selectedCategory = "Infrastructure";
  bool isLoading = false;
  File? selectedImage;

  final picker = ImagePicker();

  final categories = [
    "Infrastructure",
    "Cleanliness",
    "Electricity",
    "Water",
    "Internet",
    "Other",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F8),
      appBar: AppBar(
        title: const Text("Report Issue"),
        backgroundColor: Colors.blue.shade700,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            inputLabel("Issue Title"),
            textField(
              controller: titleController,
              hint: "Broken classroom fan",
              icon: Icons.title,
            ),

            inputLabel("Category"),
            dropdown(),

            inputLabel("Description"),
            textField(
              controller: descriptionController,
              hint: "Explain the issue in detail",
              icon: Icons.description,
              maxLines: 4,
            ),

            inputLabel("Add Image (optional)"),
            imagePicker(),

            const SizedBox(height: 30),

            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: isLoading ? null : submitIssue,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue.shade700,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text(
                        "Submit Issue",
                        style: TextStyle(fontSize: 16),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 🔹 LABEL
  Widget inputLabel(String text) => Padding(
        padding: const EdgeInsets.only(bottom: 8, top: 20),
        child: Text(
          text,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
      );

  /// 🔹 TEXT FIELD WITH ICON
  Widget textField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    int maxLines = 1,
  }) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      decoration: InputDecoration(
        prefixIcon: Icon(icon),
        hintText: hint,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  /// 🔹 CATEGORY DROPDOWN
  Widget dropdown() => Container(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(14),
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            value: selectedCategory,
            isExpanded: true,
            items: categories
                .map(
                  (e) => DropdownMenuItem(
                    value: e,
                    child: Text(e),
                  ),
                )
                .toList(),
            onChanged: (v) => setState(() => selectedCategory = v!),
          ),
        ),
      );

  /// 🔹 IMAGE PICKER (LOCAL)
  Widget imagePicker() => GestureDetector(
        onTap: pickImage,
        child: Container(
          height: 150,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.grey.shade300),
          ),
          child: selectedImage == null
              ? const Center(
                  child: Icon(Icons.camera_alt, size: 40, color: Colors.grey),
                )
              : ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: Image.file(
                    selectedImage!,
                    fit: BoxFit.cover,
                  ),
                ),
        ),
      );

  /// 📷 PICK IMAGE
  Future<void> pickImage() async {
    final image = await picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() => selectedImage = File(image.path));
    }
  }

  /// 🔥 SUBMIT ISSUE
  Future<void> submitIssue() async {
    if (titleController.text.isEmpty ||
        descriptionController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill all fields")),
      );
      return;
    }

    setState(() => isLoading = true);

    final user = FirebaseAuth.instance.currentUser;

    await FirebaseFirestore.instance.collection("issues").add({
      "title": titleController.text.trim(),
      "description": descriptionController.text.trim(),
      "category": selectedCategory,
      "userEmail": user?.email,
      "status": "Pending",
      "createdAt": Timestamp.now(),
      "hasImage": selectedImage != null,
    });

    Navigator.pop(context);
  }
}
