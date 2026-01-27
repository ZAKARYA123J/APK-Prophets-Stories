import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:histoires_prophetes/widgets/CustomButton.dart';
import 'package:histoires_prophetes/widgets/textField.dart';
import 'package:histoires_prophetes/constants/colors.dart';

class UpdateProfilePage extends StatefulWidget {
  const UpdateProfilePage({super.key});

  @override
  State<UpdateProfilePage> createState() => _UpdateProfilePageState();
}

class _UpdateProfilePageState extends State<UpdateProfilePage> {
  final fullNameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final countryController = TextEditingController();
  String? selectedGender;


  File? profileImage;
  final ImagePicker _picker = ImagePicker();

  bool isFormValid = false;

  void checkForm() {
    setState(() {
      isFormValid = fullNameController.text.isNotEmpty &&
          emailController.text.isNotEmpty &&
          phoneController.text.isNotEmpty &&
          countryController.text.isNotEmpty;
    });
  }

  Future<void> pickImage() async {
    final XFile? pickedFile =
        await _picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      setState(() {
        profileImage = File(pickedFile.path);
      });
    }
  }

  @override
  void initState() {
    super.initState();
    fullNameController.addListener(checkForm);
    emailController.addListener(checkForm);
    phoneController.addListener(checkForm);
    countryController.addListener(checkForm);
  }

  @override
  void dispose() {
    fullNameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    countryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const BackButton(color: Colors.black),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 12),

            GestureDetector(
              onTap: pickImage,
              child: Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border:
                      Border.all(color: AppColors.greyColor, width: 2),
                  image: profileImage != null
                      ? DecorationImage(
                          image: FileImage(profileImage!),
                          fit: BoxFit.cover,
                        )
                      : null,
                ),
                child: profileImage == null
                    ? const Center(
                        child: Icon(
                          Icons.add_a_photo,
                          color: AppColors.greyColor,
                          size: 28,
                        ),
                      )
                    : null,
              ),
            ),

            const SizedBox(height: 40),

            textField( label: "Full Name", icon: Icons.person, controller: fullNameController ),
            const SizedBox(height: 12),

            textField(label: "Email", icon: Icons.email, controller: emailController),
            const SizedBox(height: 12),

            textField(label: "Phone Number", icon: Icons.phone,controller: phoneController),
            const SizedBox(height: 12),

            textField(label: "Country", icon: Icons.location_on, controller: countryController ),
            const SizedBox(height: 12),

            Container(
  padding: const EdgeInsets.symmetric(horizontal: 12),
  decoration: BoxDecoration(
    border: Border.all(color: AppColors.greyColor),
    borderRadius: BorderRadius.circular(12),
  ),
  child: DropdownButtonHideUnderline(
    child: DropdownButton<String>(
      value: selectedGender,
      hint: const Text("Gender (Optional)"),
      icon: const Icon(Icons.arrow_drop_down),
      isExpanded: true,
      items: const [
        DropdownMenuItem(
          value: "Male",
          child: Text("Male"),
        ),
        DropdownMenuItem(
          value: "Female",
          child: Text("Female"),
        ),
        DropdownMenuItem(
          value: "Other",
          child: Text("Other"),
        ),
      ],
      onChanged: (value) {
        setState(() {
          selectedGender = value;
        });
      },
    ),
  ),
),


            const SizedBox(height: 40),

            Opacity(
              opacity: isFormValid ? 1 : 0.4,
              child: AbsorbPointer(
                absorbing: !isFormValid,
                child: CustomButton(
                  text: "Save",
                  onPressed: () {
                    // Ici : upload image + données
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
