import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class HotelVisitFormPage extends StatefulWidget {
  const HotelVisitFormPage({super.key});

  @override
  State<HotelVisitFormPage> createState() => _HotelVisitFormPageState();
}

class _HotelVisitFormPageState extends State<HotelVisitFormPage> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  final TextEditingController hotelNameController = TextEditingController();
  final TextEditingController ownerNameController = TextEditingController();
  final TextEditingController contactNumberController = TextEditingController();
  final TextEditingController alternateContactController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController googleMapController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController numberOfRoomsController = TextEditingController();
  final TextEditingController jobRolesController = TextEditingController();
  final TextEditingController experienceController = TextEditingController();
  final TextEditingController salaryController = TextEditingController();
  final TextEditingController dutyHoursController = TextEditingController();
  final TextEditingController commentsController = TextEditingController();
  final TextEditingController followUpDateController = TextEditingController();
  final TextEditingController visitDateController = TextEditingController();
  final TextEditingController agentNameController = TextEditingController();

  String? selectedCategory;
  String? selectedLocationType;
  bool isHiring = false;
  bool stayProvided = false;
  bool foodProvided = false;
  String? interestLevel;
  List<String> selectedFacilities = [];

  final List<String> hotelCategories = ["Budget", "Mid-Range", "Luxury"];
  final List<String> locationTypes = ["Urban", "Semi-Urban", "Rural"];
  final List<String> facilitiesOptions = ["Wi-Fi", "Parking", "Restaurant", "Laundry", "Room Service"];
  final List<String> interestOptions = ["Interested", "Not Interested", "Follow Up Needed"];

  File? hotelImages;
  File? visitingCardImage;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F9FC),
      appBar: AppBar(
        title: const Text("Hotel Visit Form"),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 2,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _buildSectionCard("Hotel Information", [
                _buildField("Hotel Name*", "Enter Hotel Name", hotelNameController),
                _buildField("Owner/Manager Name*", "Enter Name", ownerNameController),
                _buildField("Contact Number*", "Enter Contact", contactNumberController),
                _buildField("Alternate Contact", "Optional", alternateContactController),
                _buildField("Hotel Address*", "Enter Full Address", addressController, maxLines: 3),
                // _buildDropdown("Location Type", locationTypes, (v) => selectedLocationType = v),
                // _buildField("Google Location Link", "Paste Link", googleMapController),
                _buildField("Email Address", "example@domain.com", emailController),
                _buildDropdown("Hotel Category", hotelCategories, (v) => selectedCategory = v),
                // _buildField("Number of Rooms", "e.g. 20", numberOfRoomsController),
                // _buildFacilitiesMultiSelect(),
              ]),

              _buildSectionCard("Hiring / Staff Requirements", [
                SwitchListTile(
                  title: const Text("Is the hotel hiring?", style: TextStyle(fontWeight: FontWeight.bold)),
                  activeColor: Colors.green,
                  inactiveThumbColor: Colors.redAccent,
                  value: isHiring,
                  onChanged: (val) => setState(() => isHiring = val),
                ),
                if (isHiring) ...[
                  _buildField("Job Role(s) Needed", "e.g. Chef - 2, Cleaner - 1", jobRolesController, maxLines: 2),
                  _buildField("Experience Required", "e.g. 1+ year", experienceController),
                  _buildField("Salary Offered", "e.g. 10,000 - 15,000", salaryController),
                  SwitchListTile(
                    title: const Text("Stay Provided?"),
                    activeColor: Colors.green,
                    value: stayProvided,
                    onChanged: (val) => setState(() => stayProvided = val),
                  ),
                  SwitchListTile(
                    title: const Text("Food Provided?"),
                    activeColor: Colors.green,
                    value: foodProvided,
                    onChanged: (val) => setState(() => foodProvided = val),
                  ),
                  _buildField("Duty Hours", "e.g. 9 AM - 6 PM", dutyHoursController),
                ],
              ]),

              _buildSectionCard("Media", [
                _buildImagePicker("Upload Hotel Photos", true),
                _buildImagePicker("Upload Visiting Card (optional)", false),
              ]),

              _buildSectionCard("Visit Feedback", [
                _buildDropdown("Interested in Platform?*", interestOptions, (v) => interestLevel = v),
                _buildField("Comments/Remarks", "Enter feedback or observations", commentsController, maxLines: 3),
                _buildField("Next Follow-Up Date", "YYYY-MM-DD", followUpDateController),
              ]),

              _buildSectionCard("Visit Meta Info", [
                _buildField("Visit Date", "YYYY-MM-DD", visitDateController),
                _buildField("Agent Name / ID", "Auto-filled", agentNameController),
              ]),

              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _submitForm,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  ),
                  child: const Text("Submit Form", style: TextStyle(color: Colors.white, fontSize: 16)),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionCard(String title, List<Widget> children) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 12),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildField(String label, String hint, TextEditingController controller, {int maxLines = 1}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextFormField(
        controller: controller,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          filled: true,
          floatingLabelStyle: const TextStyle(color: Colors.orange),
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade400),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Colors.orange, width: 2),
          ),
        ),
      ),
    );
  }

  Widget _buildDropdown(String label, List<String> items, Function(String?) onChanged) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: DropdownButtonFormField<String>(
        decoration: InputDecoration(
          labelText: label,
          floatingLabelStyle: const TextStyle(color: Colors.orange),
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade400),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Colors.orange, width: 2),
          ),
        ),
        items: items.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
        onChanged: onChanged,
      ),
    );
  }

  Widget _buildFacilitiesMultiSelect() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 8),
          child: Text("Facilities Available", style: TextStyle(fontSize: 16)),
        ),
        Wrap(
          spacing: 10,
          runSpacing: 6,
          children: facilitiesOptions.map((facility) {
            return FilterChip(
              label: Text(facility),
              selected: selectedFacilities.contains(facility),
              selectedColor: Colors.orange.shade100,
              onSelected: (selected) => setState(() {
                selected
                    ? selectedFacilities.add(facility)
                    : selectedFacilities.remove(facility);
              }),
            );
          }).toList(),
        ),
        const SizedBox(height: 8),
      ],
    );
  }

  Widget _buildImagePicker(String label, bool isMultiple) {
    return GestureDetector(
      onTap: () async {
        final picker = ImagePicker();
        if (isMultiple) {
          final files = await picker.pickImage(source: ImageSource.gallery);
          if (files != null) {
            // setState(() => hotelImages = files.map((f) => File(f.path)).toList());
            setState(() => hotelImages =File(files.path));
          }
        } else {
          final file = await picker.pickImage(source: ImageSource.gallery);
          if (file != null) setState(() => visitingCardImage = File(file.path));
        }
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            const Icon(Icons.photo_library, color: Colors.orange),
            const SizedBox(width: 10),
            Expanded(child: Text(label, style: const TextStyle(fontSize: 14))),
            const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.orange),
          ],
        ),
      ),
    );
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      // Implement submission logic
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Form submitted successfully!")),
      );
    }
  }
}
