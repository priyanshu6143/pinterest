import 'package:image_picker/image_picker.dart';
import 'dart:io';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/pin_model.dart';

class PinService {

  final ImagePicker picker = ImagePicker();

  Future<XFile?> pickImage() async {

  final XFile? image = await picker.pickImage(
    source: ImageSource.gallery,
  );

  return image;
  }

  Future<String> uploadImage(XFile image) async {

    File imageFile = File(image.path);

    final storageRef = FirebaseStorage.instance
        .ref()
        .child('pins/${DateTime.now().millisecondsSinceEpoch}');

    await storageRef.putFile(imageFile);

    String imageUrl = await storageRef.getDownloadURL();

    return imageUrl;
  }

  Future<void> createPin(PinModel pin) async {
    await FirebaseFirestore.instance
        .collection('pins')
        .add(pin.toMap());
  }
}

