import 'package:flutter/material.dart';
import 'package:flutter_sixvalley_ecommerce/common/basewidget/title_row_widget.dart';
import 'package:flutter_sixvalley_ecommerce/features/address/controllers/address_controller.dart';
import 'package:flutter_sixvalley_ecommerce/features/auth/controllers/auth_controller.dart';
import 'package:flutter_sixvalley_ecommerce/features/banner/controllers/banner_controller.dart';
import 'package:flutter_sixvalley_ecommerce/features/banner/widgets/banners_widget.dart';
import 'package:flutter_sixvalley_ecommerce/features/banner/widgets/footer_banner_slider_widget.dart';
import 'package:flutter_sixvalley_ecommerce/features/banner/widgets/single_banner_widget.dart';
import 'package:flutter_sixvalley_ecommerce/features/brand/controllers/brand_controller.dart';
import 'package:flutter_sixvalley_ecommerce/features/brand/screens/brands_screen.dart';
import 'package:flutter_sixvalley_ecommerce/features/brand/widgets/brand_list_widget.dart';
import 'package:flutter_sixvalley_ecommerce/features/cart/controllers/cart_controller.dart';
import 'package:flutter_sixvalley_ecommerce/features/cart/screens/cart_screen.dart';
import 'package:flutter_sixvalley_ecommerce/features/category/controllers/category_controller.dart';
import 'package:flutter_sixvalley_ecommerce/features/category/widgets/category_list_widget.dart';
import 'package:flutter_sixvalley_ecommerce/features/clearance_sale/widgets/clearance_sale_list_widget.dart';
import 'package:flutter_sixvalley_ecommerce/features/deal/controllers/featured_deal_controller.dart';
import 'package:flutter_sixvalley_ecommerce/features/deal/controllers/flash_deal_controller.dart';
import 'package:flutter_sixvalley_ecommerce/features/deal/screens/featured_deal_screen_view.dart';
import 'package:flutter_sixvalley_ecommerce/features/deal/screens/flash_deal_screen_view.dart';
import 'package:flutter_sixvalley_ecommerce/features/deal/widgets/featured_deal_list_widget.dart';
import 'package:flutter_sixvalley_ecommerce/features/deal/widgets/flash_deals_list_widget.dart';
import 'package:flutter_sixvalley_ecommerce/features/home/shimmers/flash_deal_shimmer.dart';
import 'package:flutter_sixvalley_ecommerce/features/home/widgets/announcement_widget.dart';
import 'package:flutter_sixvalley_ecommerce/features/home/widgets/aster_theme/find_what_you_need_shimmer.dart';
import 'package:flutter_sixvalley_ecommerce/features/home/widgets/featured_product_widget.dart';
import 'package:flutter_sixvalley_ecommerce/features/home/widgets/product_list_widget.dart';
import 'package:flutter_sixvalley_ecommerce/features/home/widgets/product_type_popup_menu_widget.dart';
import 'package:flutter_sixvalley_ecommerce/features/home/widgets/search_home_page_widget.dart';
import 'package:flutter_sixvalley_ecommerce/features/notification/controllers/notification_controller.dart';
import 'package:flutter_sixvalley_ecommerce/features/product/controllers/product_controller.dart';
import 'package:flutter_sixvalley_ecommerce/features/product/widgets/home_category_product_widget.dart';
import 'package:flutter_sixvalley_ecommerce/features/product/widgets/latest_product_list_widget.dart';
import 'package:flutter_sixvalley_ecommerce/features/product/widgets/recommended_product_widget.dart';
import 'package:flutter_sixvalley_ecommerce/features/profile/controllers/profile_contrroller.dart';
import 'package:flutter_sixvalley_ecommerce/features/search_product/screens/search_product_screen.dart';
import 'package:flutter_sixvalley_ecommerce/features/shop/controllers/shop_controller.dart';
import 'package:flutter_sixvalley_ecommerce/features/shop/screens/all_shop_screen.dart';
import 'package:flutter_sixvalley_ecommerce/features/home/widgets/top_seller_widget.dart';
import 'package:flutter_sixvalley_ecommerce/features/splash/controllers/splash_controller.dart';
import 'package:flutter_sixvalley_ecommerce/features/splash/domain/models/config_model.dart';
import 'package:flutter_sixvalley_ecommerce/helper/responsive_helper.dart';
import 'package:flutter_sixvalley_ecommerce/localization/language_constrants.dart';
import 'package:flutter_sixvalley_ecommerce/main.dart';
import 'package:flutter_sixvalley_ecommerce/theme/controllers/theme_controller.dart';
import 'package:flutter_sixvalley_ecommerce/utill/custom_themes.dart';
import 'package:flutter_sixvalley_ecommerce/utill/dimensions.dart';
import 'package:flutter_sixvalley_ecommerce/utill/images.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();

  static Future<void> loadData(bool reload) async {
    final flashDealController =
        Provider.of<FlashDealController>(Get.context!, listen: false);
    final shopController =
        Provider.of<ShopController>(Get.context!, listen: false);
    final categoryController =
        Provider.of<CategoryController>(Get.context!, listen: false);
    final bannerController =
        Provider.of<BannerController>(Get.context!, listen: false);
    final addressController =
        Provider.of<AddressController>(Get.context!, listen: false);
    final productController =
        Provider.of<ProductController>(Get.context!, listen: false);
    final brandController =
        Provider.of<BrandController>(Get.context!, listen: false);
    final featuredDealController =
        Provider.of<FeaturedDealController>(Get.context!, listen: false);
    final notificationController =
        Provider.of<NotificationController>(Get.context!, listen: false);
    final cartController =
        Provider.of<CartController>(Get.context!, listen: false);
    final profileController =
        Provider.of<ProfileController>(Get.context!, listen: false);
    final splashController =
        Provider.of<SplashController>(Get.context!, listen: false);

    if (flashDealController.flashDealList.isEmpty || reload) {
      // await flashDealController.getFlashDealList(reload, false);
    }

    splashController.initConfig(Get.context!, null, null);

    categoryController.getCategoryList(reload);

    bannerController.getBannerList();

    shopController.getAllSellerList(offset: 1, isUpdate: reload);
    shopController.getTopSellerList(offset: 1, isUpdate: reload);

    if (addressController.addressList == null ||
        (addressController.addressList != null &&
            addressController.addressList!.isEmpty) ||
        reload) {
      addressController.getAddressList();
    }

    cartController.getCartData(Get.context!);

    productController.getHomeCategoryProductList(reload);

    brandController.getBrandList(offset: 1, isUpdate: reload);

    featuredDealController.getFeaturedDealList();

    // productController.getLProductList('1', reload: reload);

    productController.getLatestProductList(1, isUpdate: reload);
    productController.getSelectedProductModel(1, isUpdate: reload);

    productController.getFeaturedProductModel(1, isUpdate: reload);

    productController.getRecommendedProduct();

    productController.getClearanceAllProductList(1, isUpdate: reload);

    if (notificationController.notificationModel == null ||
        (notificationController.notificationModel != null &&
            notificationController.notificationModel!.notification!.isEmpty) ||
        reload) {
      notificationController.getNotificationList(1);
    }

    if (Provider.of<AuthController>(Get.context!, listen: false).isLoggedIn() &&
        profileController.userInfoModel == null) {
      await profileController.getUserInfo(Get.context!);
    }
  }
}

class _HomePageState extends State<HomePage> {
  final ScrollController _scrollController = ScrollController();

  void passData(int index, String title) {
    index = index;
    title = title;
  }

  bool singleVendor = false;
  @override
  void initState() {
    super.initState();

    singleVendor = Provider.of<SplashController>(context, listen: false)
            .configModel!
            .businessMode ==
        "single";
  }

  @override
  Widget build(BuildContext context) {
    final ConfigModel? configModel =
        Provider.of<SplashController>(context, listen: false).configModel;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            await HomePage.loadData(true);
          },
          child: CustomScrollView(
            controller: _scrollController,
            slivers: [
              SliverAppBar(
                floating: true,
                elevation: 0,
                centerTitle: false,
                automaticallyImplyLeading: false,
                backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                toolbarHeight: 60,
                title: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Image.asset(
                    Provider.of<ThemeController>(context, listen: false).darkTheme
                        ? Images.starlyteLogoWithName
                        : Images.starlyteLogoDark,
                    height: 50,
                    fit: BoxFit.contain,
                  ),
                ),
                actions: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(8.0, 8.0, 16.0, 8.0),
                    child: InkWell(
                      onTap: () {
                        Navigator.push(context, MaterialPageRoute(builder: (_) => const CartScreen(showBackButton: true)));
                      },
                      child: Center(
                        child: Stack(
                          children: [
                            Image.asset(
                              Images.cartArrowDownImage,
                              width: 30,
                              height: 30,
                              color: Theme.of(context).primaryColor,
                            ),
                            Positioned.fill(
                              child: Consumer<CartController>(
                                builder: (context, cartController, child) {
                                  return cartController.cartList.isNotEmpty
                                      ? Align(
                                          alignment: Alignment.topRight,
                                          child: CircleAvatar(
                                            radius: 7,
                                            backgroundColor: Theme.of(context).colorScheme.error,
                                            child: Text(
                                              cartController.cartList.length.toString(),
                                              style: titilliumSemiBold.copyWith(
                                                color: Theme.of(context).colorScheme.secondaryContainer,
                                                fontSize: Dimensions.fontSizeExtraSmall,
                                              ),
                                            ),
                                          ),
                                        )
                                      : const SizedBox();
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SliverToBoxAdapter(
                  child: Provider.of<SplashController>(context, listen: false)
                              .configModel!
                              .announcement!
                              .status ==
                          '1'
                      ? Consumer<SplashController>(
                          builder: (context, announcement, _) {
                          return (announcement.configModel!.announcement!
                                          .announcement !=
                                      null &&
                                  announcement.onOff)
                              ? AnnouncementWidget(
                                  announcement:
                                      announcement.configModel!.announcement)
                              : const SizedBox();
                        })
                      : const SizedBox()),
              SliverPersistentHeader(
                  pinned: true,
                  delegate: SliverDelegate(
                    child: InkWell(
                      onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const SearchScreen())),
                      child: const Hero(
                          tag: 'search',
                          child: Material(child: SearchHomePageWidget())),
                    ),
                  )),
              SliverToBoxAdapter(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Main Banners - Full Width with Increased Height
                      Container(
                        width: double.infinity,
                        constraints: const BoxConstraints(
                          minHeight: 250,
                        ),
                        child: const BannersWidget(),
                      ),
                      const SizedBox(height: 0),
                      Container(
                        color: const Color.fromARGB(0, 255, 254, 254),
                        child: const CategoryListWidget(isHomePage: true),
                      ),
                      const SizedBox(height: 4),
                      Consumer<FlashDealController>(
                          builder: (context, megaDeal, child) {
                        return megaDeal.flashDeal == null
                            ? const FlashDealShimmer()
                            : megaDeal.flashDealList.isNotEmpty
                                ? Column(children: [
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal:
                                              Dimensions.paddingSizeDefault),
                                      child: TitleRowWidget(
                                        title:
                                            getTranslated('flash_deal', context)
                                                ?.toUpperCase(),
                                        eventDuration:
                                            megaDeal.flashDeal != null
                                                ? megaDeal.duration
                                                : null,
                                        onTap: () {
                                          Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                  builder: (_) =>
                                                      const FlashDealScreenView()));
                                        },
                                        isFlash: true,
                                      ),
                                    ),
                                    const SizedBox(
                                        height: Dimensions.paddingSizeSmall),
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal:
                                              Dimensions.paddingSizeDefault),
                                      child: Text(
                                        getTranslated(
                                                'hurry_up_the_offer_is_limited_grab_while_it_lasts',
                                                context) ??
                                            '',
                                        style: textRegular.copyWith(
                                            color: Theme.of(context).hintColor,
                                            fontSize:
                                                Dimensions.fontSizeSmall),
                                        textAlign: TextAlign.center,
                                      ),
                                    ),
                                    const SizedBox(
                                        height: Dimensions.paddingSizeSmall),
                                    const Padding(  
                                      padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeSmall),
                                      child: FlashDealsListWidget(),
                                    ),
                                  ])
                                : const SizedBox.shrink();
                      }),
                      const SizedBox(height: Dimensions.paddingSizeSmall),
                      
                      // Featured Deals - Clean Design
                      Consumer<FeaturedDealController>(
                          builder: (context, featuredDealProvider, child) {
                        return featuredDealProvider.featuredDealProductList !=
                                null
                            ? featuredDealProvider
                                    .featuredDealProductList!.isNotEmpty
                                ? Column(
                                    children: [
                                      Container(
                                        width:
                                            MediaQuery.of(context).size.width,
                                        decoration: BoxDecoration(
                                          color: Theme.of(context)
                                              .scaffoldBackgroundColor,
                                        ),
                                        child: Column(children: [
                                          Padding(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: Dimensions.paddingSizeDefault,
                                                vertical: Dimensions.paddingSizeSmall),
                                            child: TitleRowWidget(
                                              title:
                                                  '${getTranslated('featured_deals', context)}',
                                              onTap: () => Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                      builder: (_) =>
                                                          const FeaturedDealScreenView())),
                                            ),
                                          ),
                                          const Padding(
                                            padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeSmall),
                                            child: FeaturedDealsListWidget(),
                                          ),
                                        ]),
                                      ),
                                      const SizedBox(
                                          height:
                                              Dimensions.paddingSizeLarge),
                                    ],
                                  )
                                : const SizedBox.shrink()
                            : const FindWhatYouNeedShimmer();
                      }),
                      
                      // Clearance Sale - Minimalist
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeSmall),
                        child: const ClearanceListWidget(),
                      ),
                      const SizedBox(height: Dimensions.paddingSizeSmall),
                      
                      // Featured Products
                      const FeaturedProductWidget(),
                      const SizedBox(height: Dimensions.paddingSizeLarge),
                      
                      // Promotional Banner
                      Consumer<BannerController>(
                          builder: (context, footerBannerProvider, child) {
                        return footerBannerProvider.footerBannerList != null &&
                                footerBannerProvider
                                    .footerBannerList!.isNotEmpty
                            ? Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: Dimensions.paddingSizeSmall),
                                child: SingleBannersWidget(
                                    bannerModel: footerBannerProvider
                                        .footerBannerList?[0]))
                            : const SizedBox();
                      }),
                      const SizedBox(height: Dimensions.paddingSizeLarge),
                      
                      // Top Sellers - Minimal Style
                      singleVendor
                          ? const SizedBox()
                          : Consumer<ShopController>(
                              builder: (context, topSellerProvider, child) {
                              return (topSellerProvider.topSellerModel !=
                                          null &&
                                      (topSellerProvider
                                                  .topSellerModel!.sellers !=
                                              null &&
                                          topSellerProvider.topSellerModel!
                                              .sellers!.isNotEmpty))
                                  ? Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal:
                                              Dimensions.paddingSizeDefault),
                                      child: TitleRowWidget(
                                        title:
                                            getTranslated('top_seller', context),
                                        onTap: () => Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                builder: (_) =>
                                                    const AllTopSellerScreen(
                                                      title: 'top_stores',
                                                    )))))
                                  : const SizedBox();
                            }),
                      singleVendor
                          ? const SizedBox(height: 0)
                          : const SizedBox(height: Dimensions.paddingSizeSmall),
                      singleVendor
                          ? const SizedBox()
                          : Consumer<ShopController>(
                              builder: (context, topSellerProvider, child) {
                              return (topSellerProvider.topSellerModel !=
                                          null &&
                                      (topSellerProvider
                                                  .topSellerModel!.sellers !=
                                              null &&
                                          topSellerProvider.topSellerModel!
                                              .sellers!.isNotEmpty))
                                  ? Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeSmall),
                                      child: SizedBox(
                                          height:
                                              ResponsiveHelper.isTab(context)
                                                  ? 170
                                                  : 165,
                                          child: const TopSellerWidget()))
                                  : const SizedBox();
                            }),
                      const SizedBox(height: Dimensions.paddingSizeLarge),
                      
                      // Recommended Products
                      const Padding(
                          padding: EdgeInsets.only(
                              bottom: Dimensions.paddingSizeLarge),
                          child: RecommendedProductWidget()),
                      
                      // Latest Products
                      const Padding(
                          padding: EdgeInsets.only(
                              bottom: Dimensions.paddingSizeLarge),
                          child: LatestProductListWidget()),
                      
                      // Brands Section
                      if (configModel?.brandSetting == "1")
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeDefault),
                          child: TitleRowWidget(
                            title: getTranslated('brand', context),
                            onTap: () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (_) => const BrandsView())),
                          ),
                        ),
                      SizedBox(
                          height: configModel?.brandSetting == "1"
                              ? Dimensions.paddingSizeSmall
                              : 0),
                      if (configModel!.brandSetting == "1") ...[
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeSmall),
                          child: const BrandListWidget(isHomePage: true),
                        ),
                        const SizedBox(height: Dimensions.paddingSizeLarge),
                      ],
                      
                      // Category Products
                      const HomeCategoryProductWidget(isHomePage: true),
                      const SizedBox(height: Dimensions.paddingSizeLarge),
                      
                      // Footer Banner
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeSmall),
                        child: const FooterBannerSliderWidget(),
                      ),
                      const SizedBox(height: Dimensions.paddingSizeLarge),
                    ]),
              ),
              SliverPersistentHeader(
                  pinned: true,
                  delegate: SliverDelegate(
                    child: Align(
                      alignment: Alignment.topLeft,
                      child: Container(
                          color: Theme.of(context).scaffoldBackgroundColor,
                          child: const ProductPopupFilterWidget()),
                    ),
                  )),
              HomeProductListWidget(scrollController: _scrollController),
            ],
          ),
        ),
      ),
      // ),
    );
  }
}

class SliverDelegate extends SliverPersistentHeaderDelegate {
  Widget child;
  double height;
  SliverDelegate({required this.child, this.height = 70});

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return child;
  }

  @override
  double get maxExtent => height;

  @override
  double get minExtent => height;

  @override
  bool shouldRebuild(SliverDelegate oldDelegate) {
    return oldDelegate.maxExtent != height ||
        oldDelegate.minExtent != height ||
        child != oldDelegate.child;
  }
}
