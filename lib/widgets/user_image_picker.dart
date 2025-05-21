import 'dart:io';
import 'package:flutter/material.dart';
import 'package:futsal_arena_vendor/utils/constants.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import '../utils/size_config.dart';

class UserImagePicker extends StatefulWidget {
  UserImagePicker(
      {super.key, required this.onPickImage, required this.label, this.image});
  final void Function(File pickedImage) onPickImage;
  final String label;
  File? image;

  @override
  State<UserImagePicker> createState() => _UserImagePickerState();
}

class _UserImagePickerState extends State<UserImagePicker> {
  File? imgFile;
  final imgPicker = ImagePicker();

  void openCamera() async {
    var imgCamera = await imgPicker.pickImage(source: ImageSource.camera);
    setState(() {
      imgFile = File(imgCamera!.path);
    });
  }

  void openGallery() async {
    var imgGallery = await imgPicker.pickImage(source: ImageSource.gallery);
    setState(() {
      imgFile = File(imgGallery!.path);
    });
  }

  Future<void> showOptionsDialog(BuildContext context) {
    return showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            content: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextButton.icon(
                    label: Text(
                      "Camera",
                      style: GoogleFonts.poppins(
                          fontSize: 18, color: Colors.black),
                    ),
                    icon: const Icon(
                      Icons.camera_alt,
                      color: primaryOrange,
                    ),
                    onPressed: () {
                      openCamera();
                      Navigator.pop(context);
                    },
                  ),
                  const Padding(padding: EdgeInsets.all(10)),
                  TextButton.icon(
                    label: Text(
                      "Gallery",
                      style: GoogleFonts.poppins(
                          fontSize: 18, color: Colors.black),
                    ),
                    icon: const Icon(
                      Icons.image,
                      color: primaryOrange,
                    ),
                    onPressed: () {
                      openGallery();
                      Navigator.pop(context);
                    },
                  ),
                ],
              ),
            ),
          );
        });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: SizeConfig.screenHeight * 0.07,
          backgroundColor: Colors.grey,
          foregroundImage: widget.image != null
              ? FileImage(widget.image!)
              : imgFile != null
                  ? FileImage(imgFile!)
                  : null,
        ),
        TextButton.icon(
          onPressed: () {
            showOptionsDialog(context);
          },
          icon: const Icon(Icons.image, color: primaryOrange),
          label: Text(
            widget.label,
            style: GoogleFonts.poppins(
                color: primaryOrange,
                fontSize: 12,
                decoration: TextDecoration.underline,
                decorationColor: primaryOrange,
                fontWeight: FontWeight.w600),
          ),
        )
      ],
    );
  }
}
