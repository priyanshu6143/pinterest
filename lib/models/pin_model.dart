import '../services/pin_service.dart';
class PinModel{
  String imageUrl;
  String title;
  String description;

  PinModel({
    required this.imageUrl,
    required this.title,
    required this.description,
  });

  Map<String, dynamic> toMap() {
    return {
      'imageUrl': imageUrl,
      'title': title,
      'description': description,
    };
  }


}