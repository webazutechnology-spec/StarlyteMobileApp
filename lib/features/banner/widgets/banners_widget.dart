import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sixvalley_ecommerce/features/banner/controllers/banner_controller.dart';
import 'package:flutter_sixvalley_ecommerce/features/banner/widgets/banner_shimmer.dart';
import 'package:flutter_sixvalley_ecommerce/theme/controllers/theme_controller.dart';
import 'package:flutter_sixvalley_ecommerce/utill/dimensions.dart';
import 'package:flutter_sixvalley_ecommerce/common/basewidget/custom_image_widget.dart';
import 'package:provider/provider.dart';

class BannersWidget extends StatelessWidget {
  const BannersWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Consumer<BannerController>(
        builder: (context, bannerProvider, child) {

          double width = MediaQuery.of(context).size.width;
          return Stack(children: [
            bannerProvider.mainBannerList != null ? bannerProvider.mainBannerList!.isNotEmpty ?
            SizedBox(height: width * 0.55,width: width,
              child: Column(children: [
                SizedBox(height: width * 0.50, width: width,
                  child: CarouselSlider.builder(
                    options: CarouselOptions(
                        aspectRatio: 4/1,
                        viewportFraction: 1.0,
                        autoPlay: true,
                        pauseAutoPlayOnTouch: true,
                        pauseAutoPlayOnManualNavigate: true,
                        pauseAutoPlayInFiniteScroll: true,
                        enlargeFactor: .2,
                        enlargeCenterPage: true,
                        disableCenter: true,
                        onPageChanged: (index, reason) {
                          Provider.of<BannerController>(context, listen: false).setCurrentIndex(index);}),
                    itemCount: bannerProvider.mainBannerList!.isEmpty ? 1 : bannerProvider.mainBannerList?.length,
                    itemBuilder: (context, index, _) {

                      return InkWell(
                        onTap: () {
                          if(bannerProvider.mainBannerList![index].resourceId != null || bannerProvider.mainBannerList![index].url != null) {
                            bannerProvider.clickBannerRedirect(context,
                                bannerProvider.mainBannerList![index].resourceId,
                                bannerProvider.mainBannerList![index].resourceType == 'product' ?
                                bannerProvider.mainBannerList![index].product : null,
                                bannerProvider.mainBannerList![index].resourceType,
                                url: bannerProvider.mainBannerList![index].url);
                          }
                        },
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(Dimensions.paddingSizeSmall),
                          child: Container(decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(Dimensions.paddingSizeSmall),
                              color: Provider.of<ThemeController>(context, listen: false).darkTheme?
                              Theme.of(context).primaryColor.withValues(alpha:.1) :
                              Theme.of(context).primaryColor.withValues(alpha:.05)),
                              child: CustomImageWidget(image: '${bannerProvider.mainBannerList?[index].photoFullUrl?.path}')
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
              ),
            ) : const SizedBox() : const BannerShimmer(),
          ],
          );
        },
      ),
      const SizedBox(height: 5),
    ],
    );
  }


}

