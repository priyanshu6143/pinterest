import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import '../models/pin_model.dart';
import '../widgets/pin_class.dart';
import 'package:get/get.dart';
import 'create_pin_screen.dart';

class Homepage extends StatelessWidget {
  Homepage({super.key});
  final List<PinModel> pins = [
    PinModel(
      imageUrl: 'assets/img1.jpg',
      title: 'Wallpaper',
      description: 'Krishna Wallpaper',
    ),
    PinModel(
      imageUrl: 'assets/img2.jpg',
      title: 'New Year',
      description: 'Motivation',
    ),
    PinModel(
      imageUrl: 'assets/img3.png',
      title: 'Cake',
      description: 'Aesthetic Birthday Cakes',
    ),
    PinModel(
      imageUrl: 'assets/img4.jpg',
      title: 'Mountains',
      description: 'Outdoor Poses',
    ),
    PinModel(
      imageUrl: 'assets/img5.jpg',
      title: 'Flower',
      description: 'Mobile Wallpaper',
    ),
    PinModel(
      imageUrl: 'assets/img6.jpg',
      title: 'Lehenga',
      description: 'Red Wedding Outfits Bridal',
    ),
    PinModel(
      imageUrl: 'assets/img7.jpg',
      title: 'Ethnic Fits',
      description: 'Pastel Wedding Guest Fits',
    ),
    PinModel(
      imageUrl: 'assets/img8.jpg',
      title: 'Cartoon',
      description: 'Cute',
    ),
    PinModel(
      imageUrl: 'assets/img9.jpg',
      title: 'Blouse Designs',
      description: 'Backless Dori Blouse Designs',
    ),
    PinModel(
      imageUrl: 'assets/img10.jpg',
      title: 'Moon',
      description: 'Story Captions',
    ),
    PinModel(
      imageUrl: 'assets/img11.jpg',
      title: 'Formal Fits',
      description: 'Black Formal Outfit for Women',
    ),
    PinModel(
      imageUrl: 'assets/img12.jpg',
      title: 'Skin',
      description: 'Brown Skin Inspo',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        leadingWidth: 50,
        titleSpacing: 0,
        //actionsPadding: EdgeInsets.all(10),
        leading: Padding(
          padding: EdgeInsetsGeometry.all(10),
          child: CircleAvatar(
            radius: 20.0,
            child: Image.asset(
                'assets/pinterest_b&w.png'
            ),
          ),
        ),
        title: Text(
            "Pinterest",
          style: GoogleFonts.archivoBlack(
            fontSize: 30,
            color: Colors.black,
          ),
        ),
        actions: [
          IconButton(onPressed:(){
            Get.to(
                () => CreatePinScreen()
            );
          },
            icon: Icon(Icons.add, color: Colors.black, size : 30),),
          Stack(
              children: [
                IconButton(onPressed:(){}, icon: Icon(Icons.chat_bubble_outline, color: Colors.black,size : 30),),
                IconButton(onPressed: (){}, icon: Icon(Icons.more_horiz, color: Colors.black, size: 15,))
              ]
          ),
        ],
      ),
      body: SafeArea(
          child: MasonryGridView.count(
            crossAxisCount: 2,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            padding: const EdgeInsets.all(10),

            itemCount: pins.length,

            itemBuilder: (context, index) {
              return PinCard(pin: pins[index]);
            },
          )
      ),
    );
  }
}
