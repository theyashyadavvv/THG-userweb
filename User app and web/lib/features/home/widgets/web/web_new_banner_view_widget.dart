import 'package:carousel_slider/carousel_slider.dart';
import 'package:sixam_mart/common/widgets/hover/text_hover.dart';
import 'package:sixam_mart/features/banner/controllers/banner_controller.dart';
import 'package:sixam_mart/features/item/controllers/item_controller.dart';
import 'package:sixam_mart/features/splash/controllers/splash_controller.dart';
import 'package:sixam_mart/features/item/domain/models/basic_campaign_model.dart';
import 'package:sixam_mart/features/item/domain/models/item_model.dart';
import 'package:sixam_mart/common/models/module_model.dart';
import 'package:sixam_mart/features/store/domain/models/store_model.dart';
import 'package:sixam_mart/helper/route_helper.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/util/styles.dart';
import 'package:sixam_mart/common/widgets/custom_image.dart';
import 'package:sixam_mart/common/widgets/custom_snackbar.dart';
import 'package:sixam_mart/features/store/screens/store_screen.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shimmer_animation/shimmer_animation.dart';
import 'package:url_launcher/url_launcher_string.dart';

class WebNewBannerViewWidget extends StatefulWidget {
  final bool isFeatured;
  const WebNewBannerViewWidget({super.key, required this.isFeatured});

  @override
  State<WebNewBannerViewWidget> createState() => _WebNewBannerViewWidgetState();
}

class _WebNewBannerViewWidgetState extends State<WebNewBannerViewWidget> {
  final CarouselSliderController _carouselController = CarouselSliderController();


  @override
  Widget build(BuildContext context) {

    return GetBuilder<BannerController>(builder: (bannerController) {
      List<String?>? bannerList = widget.isFeatured ? bannerController.featuredBannerList : bannerController.bannerImageList;
      List<dynamic>? bannerDataList = widget.isFeatured ? bannerController.featuredBannerDataList : bannerController.bannerDataList;

        return (bannerList != null && bannerList.isEmpty) ? const SizedBox() : Container(
          width: MediaQuery.of(context).size.width,
          height: GetPlatform.isDesktop ? 480 : MediaQuery.of(context).size.width * 0.45,
          child: bannerList != null ? Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: Stack(
                  children: [
                    CarouselSlider.builder(
                      carouselController: _carouselController,
                      options: CarouselOptions(
                        autoPlay: true,
                        enlargeCenterPage: true,
                        disableCenter: true,
                        viewportFraction: 1,
                        autoPlayInterval: const Duration(seconds: 7),
                        onPageChanged: (index, reason) {
                          bannerController.setCurrentIndex(index, true);
                        },
                      ),
                      itemCount: bannerList.isEmpty ? 1 : bannerList.length,
                      itemBuilder: (context, index, _) {

                        return InkWell(
                          onTap: () async {
                            if(bannerDataList![index] is Item) {
                              Item? item = bannerDataList[index];
                              Get.find<ItemController>().navigateToItemPage(item, context);
                            }else if(bannerDataList[index] is Store) {
                              Store? store = bannerDataList[index];
                              if(widget.isFeatured && Get.find<SplashController>().moduleList != null) {
                                for(ModuleModel module in Get.find<SplashController>().moduleList!) {
                                  if(module.id == store!.moduleId) {
                                    Get.find<SplashController>().setModule(module);
                                    break;
                                  }
                                }
                              }
                              Get.toNamed(
                                RouteHelper.getStoreRoute(id: store!.id, page: widget.isFeatured ? 'module' : 'banner'),
                                arguments: StoreScreen(store: store, fromModule: widget.isFeatured),
                              );
                            }else if(bannerDataList[index] is BasicCampaignModel) {
                              BasicCampaignModel campaign = bannerDataList[index];
                              Get.toNamed(RouteHelper.getBasicCampaignRoute(campaign));
                            }else {
                              String url = bannerDataList[index];
                              if (await canLaunchUrlString(url)) {
                                await launchUrlString(url, mode: LaunchMode.externalApplication);
                              }else {
                                showCustomSnackBar('unable_to_found_url'.tr);
                              }
                            }
                          },
                          child: TextHover(
                            builder: (hovered) {
                              return Container(
                                decoration: BoxDecoration(
                                  color: Theme.of(context).cardColor,
                                  borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                                  boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 5, spreadRadius: 1)],
                                ),
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
                                  child: GetBuilder<SplashController>(builder: (splashController) {
                                    return CustomImage(
                                      isHovered: hovered,
                                      image: '${bannerList[index]}',
                                      fit: BoxFit.cover,
                                    );
                                  }),
                                ),
                              );
                            }
                          ),
                        );
                      },
                    ),
                    
                    // Left Arrow (Previous)
                    Positioned(
                      left: 10,
                      top: 0,
                      bottom: 0,
                      child: Center(
                        child: InkWell(
                          onTap: () => _carouselController.previousPage(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          ),
                          child: Container(
                            width: 45,
                            height: 90,
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.9),
                              borderRadius: BorderRadius.circular(4),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.2),
                                  blurRadius: 4,
                                  spreadRadius: 1,
                                ),
                              ],
                            ),
                            child: Icon(
                              Icons.chevron_left,
                              color: Colors.black87,
                              size: 40,
                            ),
                          ),
                        ),
                      ),
                    ),
                    
                    // Right Arrow (Next)
                    Positioned(
                      right: 10,
                      top: 0,
                      bottom: 0,
                      child: Center(
                        child: InkWell(
                          onTap: () => _carouselController.nextPage(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          ),
                          child: Container(
                            width: 45,
                            height: 90,
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.9),
                              borderRadius: BorderRadius.circular(4),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.2),
                                  blurRadius: 4,
                                  spreadRadius: 1,
                                ),
                              ],
                            ),
                            child: Icon(
                              Icons.chevron_right,
                              color: Colors.black87,
                              size: 40,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: Dimensions.paddingSizeExtraSmall),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: bannerController.bannerImageList!.map((bnr) {
                  int index = bannerController.bannerImageList!.indexOf(bnr);
                  int totalBanner = bannerController.bannerImageList!.length;
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 3),
                    child: index == bannerController.currentIndex ? Container(
                      decoration: BoxDecoration(color: Theme.of(context).primaryColor, borderRadius: BorderRadius.circular(Dimensions.radiusDefault)),
                      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
                      child: Text('${(index) + 1}/$totalBanner', style: robotoRegular.copyWith(color: Theme.of(context).cardColor, fontSize: 12)),
                    ) : Container(
                      height: 5, width: 6,
                      decoration: BoxDecoration(color: Theme.of(context).primaryColor.withValues(alpha: 0.5), borderRadius: BorderRadius.circular(Dimensions.radiusDefault)),
                    ),
                  );
                }).toList(),
              ),
            ],
          ) : Shimmer(
            duration: const Duration(seconds: 2),
            enabled: bannerList == null,
            child: Container(margin: const EdgeInsets.only(bottom: 20), decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
              color: Theme.of(context).shadowColor,
            )),
          ),
        );
    });
  }
}