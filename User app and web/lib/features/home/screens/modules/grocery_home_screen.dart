import 'package:flutter/material.dart';
import 'package:sixam_mart/features/flash_sale/widgets/flash_sale_view_widget.dart';
import 'package:sixam_mart/features/home/widgets/highlight_widget.dart';
import 'package:sixam_mart/features/home/widgets/views/banner_view.dart';
import 'package:sixam_mart/features/home/widgets/views/best_reviewed_item_view.dart';
import 'package:sixam_mart/features/home/widgets/views/best_store_nearby_view.dart';
import 'package:sixam_mart/features/home/widgets/views/category_view.dart';
import 'package:sixam_mart/features/home/widgets/views/promo_code_banner_view.dart';
import 'package:sixam_mart/features/home/widgets/views/item_that_you_love_view.dart';
import 'package:sixam_mart/features/home/widgets/views/just_for_you_view.dart';
import 'package:sixam_mart/features/home/widgets/views/most_popular_item_view.dart';
import 'package:sixam_mart/features/home/widgets/views/new_on_mart_view.dart';
import 'package:sixam_mart/features/home/widgets/views/middle_section_banner_view.dart';
import 'package:sixam_mart/features/home/widgets/views/recommended_store_view.dart';
import 'package:sixam_mart/features/home/widgets/views/special_offer_view.dart';
import 'package:sixam_mart/features/home/widgets/views/promotional_banner_view.dart';
import 'package:sixam_mart/features/home/widgets/views/top_offers_near_me.dart';
import 'package:sixam_mart/features/home/widgets/views/visit_again_view.dart';
import 'package:sixam_mart/helper/auth_helper.dart';

class GroceryHomeScreen extends StatelessWidget {
  const GroceryHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    bool isLoggedIn = AuthHelper.isLoggedIn();
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [

      // Banner
      const BannerView(isFeatured: false),
      
      // Categories
      const CategoryView(),
      
      // Visit Again
      if(isLoggedIn) const VisitAgainView(),
      
      // Recommended Stores
      // const RecommendedStoreView(),
      
      // Special Offers
      const SpecialOfferView(isFood: false, isShop: false),
      
      // Highlights
      const HighlightWidget(),
      
      // Flash Sale
      const FlashSaleViewWidget(),
      
      // Best Stores
      const BestStoreNearbyView(),
      
      // Most Popular
      const MostPopularItemView(isFood: false, isShop: false),
      
      // Middle Banner
      const MiddleSectionBannerView(),
      
      // Best Reviewed
      const BestReviewItemView(),
      
      // Just For You
      const JustForYouView(),
      
      // Top Offers
      const TopOffersNearMe(),
      
      // Items You Love
      const ItemThatYouLoveView(forShop: false),
      
      // Promo Code
      if(isLoggedIn) const PromoCodeBannerView(),
      
      // New on Mart
      const NewOnMartView(isPharmacy: false, isShop: false),
      
      // Promotional Banner
      const PromotionalBannerView(),

    ]);
  }
}
