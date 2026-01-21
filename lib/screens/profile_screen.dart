//import 'dart:ui_web';

import 'package:flutter/material.dart';
import 'package:flutter_iconly/flutter_iconly.dart';
import 'package:provider/provider.dart';
import 'package:skriptarnica/consts/app_colours.dart';
import 'package:skriptarnica/providers/theme_provider.dart';
import 'package:skriptarnica/screens/inner_screen/orders/orders_screen.dart';
import 'package:skriptarnica/screens/inner_screen/viewed_recently.dart';
import 'package:skriptarnica/screens/inner_screen/wishlist.dart';
import 'package:skriptarnica/services/assets_manager.dart';
import 'package:skriptarnica/services/my_app_functions.dart';
import 'package:skriptarnica/wigets/subtitle_text.dart';
import 'package:skriptarnica/wigets/title_text.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.asset("${AssetsManager.imagesPath}/logo.png"),
        ),
        title: const Text("Profile screen"),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Visibility(
              visible: false,
              child: Padding(
                padding: EdgeInsets.all(18.0),
                child: TitleText(
                  label: "please login to have unlimited access",
                ),
              ),
            ),
            Visibility(
              visible: true,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                child: Row(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        width: 60,
                        height: 60,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Theme.of(context).cardColor,
                          border: Border.all(
                            color: Theme.of(context).colorScheme.surface,
                            width: 3,
                          ),
                          image: const DecorationImage(
                            image: NetworkImage(
                              "https://cdn.pixabay.com/photo/2017/11/10/05/48/user-2935527_1280.png",
                            ),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TitleText(label: "Damjana Pupovac"),
                        SizedBox(height: 4),
                        SubtitleText(label: "damjana.pupovac04@gmail.com"),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 15),
            Padding(
              padding: const EdgeInsets.all(14.0),
              child: Column(
                children: [
                  const Divider(thickness: 6),
                  const SizedBox(height: 10),
                  const TitleText(label: "General"),
                  const SizedBox(height: 10),
                  CustomListTile(
                    imagePath: "${AssetsManager.imagesPath}/bag/checkout.png",
                    text: "All orders",
                    function: () {
                      Navigator.pushNamed(context, OrdersScreen.routeName);
                    },
                  ),
                  CustomListTile(
                    imagePath: "${AssetsManager.imagesPath}/bag/wishlist.png",
                    text: "Wishlist",
                    function: () {
                      Navigator.pushNamed(context, WishlistScreen.routName);
                    },
                  ),
                  CustomListTile(
                    imagePath: "${AssetsManager.imagesPath}/profile/repeat.png",
                    text: "Viewed recently",
                    function: () {
                      Navigator.pushNamed(
                        context,
                        ViewedRecentlyScreen.routName,
                      );
                    },
                  ),
                  CustomListTile(
                    imagePath: "${AssetsManager.imagesPath}/address.png",
                    text: "Address",
                    function: () {},
                  ),
                  const SizedBox(height: 10),
                  const Divider(thickness: 6),
                  const TitleText(label: "Setting"),
                  const SizedBox(height: 10),
                  SwitchListTile(
                    secondary: Image.asset(
                      "${AssetsManager.imagesPath}/profile/night-mode.png",
                      height: 34,
                    ),
                    title: Text(
                      themeProvider.getIsDarkTheme
                          ? "Dark Theme"
                          : "Light Theme",
                    ),
                    value: themeProvider.getIsDarkTheme,
                    onChanged: (value) {
                      themeProvider.setDarkTheme(themeValue: value);
                    },
                  ),
                ],
              ),
            ),
            Center(
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColours.darkPrimary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.0),
                  ),
                ),
                icon: const Icon(Icons.login),
                label: const Text(
                  "Login",
                  style: TextStyle(color:Colors.white),
                  ),
                onPressed: () async{
                  await MyAppFunctions.showErrorOrWarningDialog(
                    context: context,
                    subtitle: "Are u sure u want to sign out",
                    isError: false,
                    fct: () {},
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CustomListTile extends StatelessWidget {
  const CustomListTile({
    super.key,
    required this.imagePath,
    required this.text,
    required this.function,
  });
  final String imagePath, text;
  final Function function;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: () {
        function();
      },
      title: SubtitleText(label: text),
      leading: Image.asset(imagePath, height: 30),
      trailing: const Icon(IconlyLight.arrowRight2),
    );
  }
}
