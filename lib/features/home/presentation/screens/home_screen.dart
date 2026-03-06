import 'package:flutter/material.dart';
import 'package:partshub/core/widgets/custom_alert.dart';
import 'package:partshub/core/widgets/custom_text_field.dart';
import 'package:partshub/core/widgets/custom_card.dart';
import 'package:partshub/core/widgets/custom_checkbox.dart';
import 'package:partshub/core/widgets/custom_chip.dart';
import 'package:partshub/core/widgets/custom_dropdown.dart';
import 'package:partshub/core/widgets/custom_button.dart';
import 'package:partshub/core/widgets/custom_icon_button.dart';
import 'package:partshub/core/widgets/custom_search_input.dart';
import 'package:partshub/shared/widgets/camera_photo_widget.dart';
import 'package:partshub/shared/widgets/gallery_upload_widget.dart';
import 'package:partshub/shared/widgets/video_record_widget.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => HomeScreenState();
}

class HomeScreenState extends State<Home> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController _searchController = TextEditingController();
  bool isChecked = false;
  bool isChipSelected = false;
  String? selectedValue;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Design System Test")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// TEXT FIELD
              CustomTextField(
                controller: nameController,
                hintText: "Enter Name",
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Name required";
                  }
                  return null;
                },
              ),

              const SizedBox(height: 20),

              /// DROPDOWN
              CustomDropdown<String>(
                value: selectedValue,
                items: ["Option 1", "Option 2", "Option 3"],
                hintText: "Select Option",
                itemLabel: (item) => item,
                onChanged: (value) {
                  setState(() {
                    selectedValue = value;
                  });
                },
              ),

              const SizedBox(height: 20),

              /// CHECKBOX
              CustomCheckbox(
                value: isChecked,
                label: "Accept Terms",
                onChanged: (value) {
                  setState(() {
                    isChecked = value ?? false;
                  });
                },
              ),

              const SizedBox(height: 20),

              /// CHIP
              CustomChip(
                label: "Selectable Chip",
                isSelected: isChipSelected,
                onTap: () {
                  setState(() {
                    isChipSelected = !isChipSelected;
                  });
                },
              ),

              const SizedBox(height: 20),

              /// CARD
              CustomCard(child: const Text("This is a reusable AppCard")),

              const SizedBox(height: 30),
              CustomIconButton(
                icon: Icons.shopping_cart,
                badgeCount: 3,
                onTap: () {},
              ),
              const SizedBox(height: 30),
              CustomSearchInput(
                controller: _searchController,
                hintText: "Search orders...",
                onChanged: (value) {
                  print("Searching: $value");
                },
              ),
              const SizedBox(height: 30),

 CameraPhotoWidget(
      onPhotoCaptured: (file) {
        print("Photo Path: ${file.path}");
      },
    ),

    const SizedBox(height: 20),

    VideoRecordWidget(
      onVideoRecorded: (file) {
        print("Video Path: ${file.path}");
      },
    ),

    const SizedBox(height: 20),

    GalleryUploadWidget(
      onFileSelected: (file, type) {
        print("Selected $type: ${file.path}");
      },
    ),
const SizedBox(height: 30),


              /// BUTTON
              CustomButton(
                title: "Submit",
                onTap: () {
                  if (_formKey.currentState!.validate()) {
                    showDialog(
                      context: context,
                      builder: (_) => const CustomAlertDialog(
                        title: "Success",
                        message: "Form Submitted Successfully",
                      ),
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
