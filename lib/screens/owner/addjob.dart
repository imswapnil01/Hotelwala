import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class AddJobPage extends StatefulWidget {
  const AddJobPage({super.key});

  @override
  State<AddJobPage> createState() => _AddJobPageState();
}

class _AddJobPageState extends State<AddJobPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController jobTitleController = TextEditingController();
  final TextEditingController salaryController = TextEditingController();
  final TextEditingController hotelNameController = TextEditingController();
  final TextEditingController locationController = TextEditingController();
  final TextEditingController workingHoursController = TextEditingController();
  final TextEditingController daysOffController = TextEditingController();
  final TextEditingController totalVacancyController = TextEditingController();

  String? selectedJobType;
  File? pickedFile;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F9FC),
      appBar: AppBar(
        title: const Text("Add Job"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 2,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Container(
            width: 360,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  _buildField("Job Title*", "Enter Job Title", jobTitleController),
                  _buildDropdown("Job Type*", ["Full Time", "Part Time", "Contract"]),
                  _buildField("Salary Range*", "eg: 5000-10000", salaryController),
                  _buildField("Hotel Name*", "Enter Hotel Name", hotelNameController),
                  _buildField("Location*", "Enter Location", locationController),
                  _buildField("Working Hours*", "Enter Working Hours", workingHoursController),
                  _buildField("Days Off*", "2", daysOffController),
                  _buildField("Total Vacancy*", "2", totalVacancyController),
                  const SizedBox(height: 10),
                  _buildFilePicker("Upload Hotel Image"),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        _submitForm();
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Job Posted!")),
                        );
                        Navigator.pop(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.orange,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: const Text("Save Changes", style: TextStyle(fontSize: 16,color: Colors.white)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildField(String label, String hint, TextEditingController controller) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextFormField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          hintStyle: const TextStyle(color: Colors.grey),
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Colors.grey),
          ),
        ),
      ),
    );
  }

  Widget _buildDropdown(String label, List<String> items) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: DropdownButtonFormField<String>(
        value: selectedJobType,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Colors.grey),
          ),
        ),
        hint: const Text("Select"),
        items: items.map((item) {
          return DropdownMenuItem(value: item, child: Text(item));
        }).toList(),
        onChanged: (value) {
          setState(() {
            selectedJobType = value!;
          });
        },
      ),
    );
  }

  Widget _buildFilePicker(String label) {
    return GestureDetector(
      onTap: _pickFile,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            const Icon(Icons.insert_drive_file, color: Colors.orange),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                pickedFile != null ? pickedFile!.path.split("/").last : label,
                style: TextStyle(
                  color: pickedFile != null ? Colors.black : Colors.grey,
                  fontSize: 14,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  Future<void> _pickFile() async {
    final picker = ImagePicker();
    final XFile? file = await picker.pickImage(source: ImageSource.gallery);

    if (file != null) {
      setState(() {
        pickedFile = File(file.path);
      });
    }
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      print("Job Title: ${jobTitleController.text}");
      print("Job Type: $selectedJobType");
      print("Salary: ${salaryController.text}");
      print("Hotel Name: ${hotelNameController.text}");
      print("Location: ${locationController.text}");
      print("Working Hours: ${workingHoursController.text}");
      print("Days Off: ${daysOffController.text}");
      print("Total Vacancy: ${totalVacancyController.text}");
      print("Picked Image: ${pickedFile?.path ?? "None"}");
    }
  }
}
