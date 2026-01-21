import 'package:flutter/material.dart';
import 'package:skriptarnica/consts/app_colours.dart';
import 'package:skriptarnica/wigets/subtitle_text.dart';
import 'package:skriptarnica/wigets/title_text.dart';

class CartBottomSheetWidget extends StatelessWidget {
  const CartBottomSheetWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
decoration: BoxDecoration(
color: Theme.of(context).scaffoldBackgroundColor,
border: const Border(
top: BorderSide(width: 1, color: Colors.grey),
),
),
child: Padding(
padding: const EdgeInsets.all(8.0),
child: SizedBox(
height: kBottomNavigationBarHeight + 10,
child: Row(
mainAxisAlignment: MainAxisAlignment.spaceBetween,
children: [
const Flexible(
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
FittedBox(
child: TitleText(
label: "Total (5 products/10 items)")),
SubtitleText(
label: "2200 RSD",
color: AppColours.darkPrimary,
),
],
),
),
ElevatedButton(
onPressed: () {},
child: const Text("Checkout"),
),
],
),
),
),
);
  }
}