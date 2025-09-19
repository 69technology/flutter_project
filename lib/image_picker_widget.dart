// image_picker_widget.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ImagePickerWidget extends StatelessWidget {
  final Function(File?) onImagePicked;
  final String? currentImagePath;

  const ImagePickerWidget({
    Key? key,
    required this.onImagePicked,
    this.currentImagePath,
  }) : super(key: key);

  Future<void> _pickImage(ImageSource source, BuildContext context) async {
    try {
      final pickedFile = await ImagePicker().pickImage(source: source);
      if (pickedFile != null) {
        onImagePicked(File(pickedFile.path));
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to pick image: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        CircleAvatar(
          radius: 50,
          backgroundImage: _getImageProvider(),
          child: currentImagePath == null
              ? Icon(Icons.person, size: 40, color: Colors.white)
              : null,
        ),
        Positioned(
          bottom: 0,
          right: 0,
          child: Container(
            decoration: BoxDecoration(
              color: Colors.deepPurple,
              shape: BoxShape.circle,
            ),
            child: IconButton(
              icon: Icon(Icons.camera_alt, color: Colors.white, size: 20),
              onPressed: () => showModalBottomSheet(
                context: context,
                builder: (ctx) => SafeArea(
                  child: Wrap(
                    children: [
                      ListTile(
                        leading: Icon(Icons.photo_library),
                        title: Text('Gallery'),
                        onTap: () {
                          _pickImage(ImageSource.gallery, context);
                          Navigator.pop(context);
                        },
                      ),
                      ListTile(
                        leading: Icon(Icons.photo_camera),
                        title: Text('Camera'),
                        onTap: () {
                          _pickImage(ImageSource.camera, context);
                          Navigator.pop(context);
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  ImageProvider _getImageProvider() {
    if (currentImagePath != null && currentImagePath!.isNotEmpty) {
      try {
        return FileImage(File(currentImagePath!));
      } catch (e) {
        print('Error loading image: $e');
        return const AssetImage('assets/default_avatar.png');
      }
    }
    return const AssetImage('assets/default_avatar.png');
  }
}