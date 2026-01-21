import 'package:card_swiper/card_swiper.dart';
import 'package:flutter/material.dart';
import 'package:skriptarnica/consts/app_colours.dart';
import 'package:skriptarnica/consts/app_consts.dart';
import 'package:skriptarnica/services/assets_manager.dart';
import 'package:skriptarnica/wigets/products/ctg_rounded_widget.dart';
import 'package:skriptarnica/wigets/products/latest_arrival.dart';
import 'package:skriptarnica/wigets/title_text.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Image.asset("${AssetsManager.imagesPath}/logo.png"),
        ),
        title: const Text("FTN Script Store"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 15),
              SizedBox(
                height: size.height * 0.25,
                child: ClipRRect(
                  // borderRadius: BorderRadius.circular(50),
                  child: Swiper(
                    autoplay: true,
                    itemBuilder: (BuildContext context, int index) {
                      return Image.asset(
                        AppConstants.bannerImages[index],
                        fit: BoxFit.fill,
                      );
                    },
                    itemCount: AppConstants.bannerImages.length,
                    pagination: const SwiperPagination(
                      // alignment: Alignment.center,
                      builder: DotSwiperPaginationBuilder(
                        activeColor: AppColours.darkPrimary,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 15.0),
              const TitleText(label: "Latest arrival"),
              const SizedBox(height: 15.0),
              SizedBox(
                height: size.height * 0.2,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: 10,
                  itemBuilder: (context, index) {
                    return const LatestArrivalProductsWidget();
                  },
                ),
              ),
              const TitleText(label: "Categories"),
              const SizedBox(height: 15.0),
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 4,
                children: List.generate(AppConstants.categorieList.length, (
                  index,
                ) {
                  return CategoryRoundedWidget(
                    image: AppConstants.categorieList[index].image,
                    name: AppConstants.categorieList[index].name,
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
