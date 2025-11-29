import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:sixam_mart/features/item/controllers/item_controller.dart';
import 'package:sixam_mart/features/item/domain/models/item_model.dart';
import 'package:sixam_mart/helper/responsive_helper.dart';
import 'package:sixam_mart/helper/route_helper.dart';
import 'package:sixam_mart/util/dimensions.dart';
import 'package:sixam_mart/common/widgets/custom_image.dart';
import 'package:video_player/video_player.dart';

class ItemImageViewWidget extends StatefulWidget {
  final Item? item;
  final bool isCampaign;
  const ItemImageViewWidget({super.key, required this.item, this.isCampaign = false});

  @override
  State<ItemImageViewWidget> createState() => _ItemImageViewWidgetState();
}

class _ItemImageViewWidgetState extends State<ItemImageViewWidget> {
  final PageController _controller = PageController();

  @override
  Widget build(BuildContext context) {

    List<String?> imageList = [];
    List<String?> imageListForCampaign = [];

    if(widget.isCampaign){
      imageListForCampaign.add(widget.item!.imageFullUrl);
    }else{
      imageList.add(widget.item!.imageFullUrl);
      imageList.addAll(widget.item!.imagesFullUrl!);
      // Always add video as 4th slide
      imageList.add('video'); // Placeholder to indicate video slide
      print('🎥 DEBUG: Total images including video: ${imageList.length}');
      print('🎥 DEBUG: Image list: $imageList');
    }

    return GetBuilder<ItemController>(builder: (itemController) {

      return Column(mainAxisSize: MainAxisSize.min, children: [

          InkWell(
            onTap: widget.isCampaign ? null : () {
              if(!widget.isCampaign) {
                Navigator.of(context).pushNamed(RouteHelper.getItemImagesRoute(widget.item!), arguments: ItemImageViewWidget(item: widget.item));
              }
            },
            child: Stack(children: [
              SizedBox(
                height: ResponsiveHelper.isDesktop(context)? 350: MediaQuery.of(context).size.width * 0.7,
                child: PageView.builder(
                  controller: _controller,
                  itemCount: widget.isCampaign ? imageListForCampaign.length : imageList.length,
                  itemBuilder: (context, index) {
                    // Check if this is the video slide
                    bool isVideoSlide = !widget.isCampaign && index == imageList.length - 1 && imageList[index] == 'video';
                    
                    if (isVideoSlide) {
                      print('🎥 DEBUG: Rendering video slide at index $index');
                      return ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                Theme.of(context).primaryColor.withOpacity(0.8),
                                Theme.of(context).primaryColor.withOpacity(0.6),
                              ],
                            ),
                          ),
                          child: Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  width: 80,
                                  height: 80,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    shape: BoxShape.circle,
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.3),
                                        blurRadius: 10,
                                        spreadRadius: 2,
                                      ),
                                    ],
                                  ),
                                  child: Icon(
                                    Icons.play_arrow_rounded,
                                    color: Theme.of(context).primaryColor,
                                    size: 50,
                                  ),
                                ),
                                SizedBox(height: 16),
                                Text(
                                  'Product Video',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                SizedBox(height: 8),
                                Text(
                                  'Tap to play',
                                  style: TextStyle(
                                    color: Colors.white.withOpacity(0.9),
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    }
                    
                    return ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: CustomImage(
                        image: '${widget.isCampaign ? imageListForCampaign[index] : imageList[index]}',
                        height: 200,
                        width: MediaQuery.of(context).size.width,
                      ),
                    );
                  },
                  onPageChanged: (index) {
                    itemController.setImageSliderIndex(index);
                  },
                ),
              ),
              Positioned(
                left: 0, right: 0, bottom: 0,
                child: Padding(
                  padding: const EdgeInsets.only(bottom: Dimensions.paddingSizeSmall),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: _indicators(context, itemController, widget.isCampaign ? imageListForCampaign : imageList),
                  ),
                ),
              ),

            ]),
          ),

      ]);
    });
  }

  List<Widget> _indicators(BuildContext context, ItemController itemController, List<String?> imageList) {
    List<Widget> indicators = [];
    for (int index = 0; index < imageList.length; index++) {
      indicators.add(TabPageSelectorIndicator(
        backgroundColor: index == itemController.imageSliderIndex ? Theme.of(context).primaryColor : Colors.white,
        borderColor: Colors.white,
        size: 10,
      ));
    }
    return indicators;
  }

}
