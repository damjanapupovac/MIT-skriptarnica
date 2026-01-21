import 'package:flutter/material.dart';
import 'package:skriptarnica/consts/app_colours.dart';
import 'package:skriptarnica/wigets/subtitle_text.dart';
import 'package:skriptarnica/wigets/title_text.dart';

class EmptyBagWidget extends StatelessWidget {
  const EmptyBagWidget({
    super.key,
    this.imagePath,
    this.title,
    this.subtitle,
    this.buttonText
  });

final imagePath, title, subtitle, buttonText;


  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Column(
    children: [
    const SizedBox(
    height: 230,
    ),
    Image.asset(
    imagePath,
    width: double.infinity,
    height: size.height * 0.20,
    ),
    const SizedBox(
    height: 20,
    ),
    TitleText(
    label: title,
    ),
    const SizedBox(
    height: 20,
    ),
    Padding(
    padding: const EdgeInsets.all(8.0),
    child: Center(
    child: SubtitleText(
    label: subtitle,
    ),
    ),
    ),
    const SizedBox(
    height: 20,
    ),
    ElevatedButton(
    style: ElevatedButton.styleFrom(
    elevation: 0, backgroundColor: AppColours.darkPrimary),
    onPressed: () {},
    child: Text(
    buttonText,
    style: const TextStyle(color: Colors.white),
    ),
    ),
    ],
    );
  }
}