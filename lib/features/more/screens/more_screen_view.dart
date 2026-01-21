import 'package:flutter/material.dart';
import 'package:flutter_sixvalley_ecommerce/features/auth/screens/login_screen.dart';
import 'package:flutter_sixvalley_ecommerce/features/blog/screens/blog_screen.dart';
import 'package:flutter_sixvalley_ecommerce/features/order_details/screens/guest_track_order_screen.dart';
import 'package:flutter_sixvalley_ecommerce/features/profile/controllers/profile_contrroller.dart';
import 'package:flutter_sixvalley_ecommerce/features/profile/screens/profile_screen1.dart';
import 'package:flutter_sixvalley_ecommerce/features/restock/screens/restock_list_screen.dart';
import 'package:flutter_sixvalley_ecommerce/features/splash/domain/models/business_pages_model.dart';
import 'package:flutter_sixvalley_ecommerce/features/support/screens/support_ticket_screen.dart';
import 'package:flutter_sixvalley_ecommerce/utill/app_constants.dart';
import 'package:flutter_sixvalley_ecommerce/features/more/widgets/logout_confirm_bottom_sheet_widget.dart';
import 'package:flutter_sixvalley_ecommerce/features/chat/screens/inbox_screen.dart';
import 'package:flutter_sixvalley_ecommerce/localization/language_constrants.dart';
import 'package:flutter_sixvalley_ecommerce/features/auth/controllers/auth_controller.dart';
import 'package:flutter_sixvalley_ecommerce/features/splash/controllers/splash_controller.dart';
//import 'package:flutter_sixvalley_ecommerce/theme/controllers/theme_controller.dart';
import 'package:flutter_sixvalley_ecommerce/utill/custom_themes.dart';
import 'package:flutter_sixvalley_ecommerce/utill/dimensions.dart';
import 'package:flutter_sixvalley_ecommerce/utill/images.dart';
import 'package:flutter_sixvalley_ecommerce/features/category/screens/category_screen.dart';
import 'package:flutter_sixvalley_ecommerce/features/compare/screens/compare_product_screen.dart';
import 'package:flutter_sixvalley_ecommerce/features/contact_us/screens/contact_us_screen.dart';
import 'package:flutter_sixvalley_ecommerce/features/coupon/screens/coupon_screen.dart';
import 'package:flutter_sixvalley_ecommerce/features/more/screens/html_screen_view.dart';
import 'package:flutter_sixvalley_ecommerce/features/more/widgets/profile_info_section_widget.dart';
//import 'package:flutter_sixvalley_ecommerce/features/more/widgets/more_horizontal_section_widget.dart';
import 'package:flutter_sixvalley_ecommerce/features/notification/screens/notification_screen.dart';
import 'package:flutter_sixvalley_ecommerce/features/address/screens/address_list_screen.dart';
import 'package:flutter_sixvalley_ecommerce/features/refer_and_earn/screens/refer_and_earn_screen.dart';
import 'package:flutter_sixvalley_ecommerce/features/setting/screens/settings_screen.dart';
import 'package:flutter_sixvalley_ecommerce/features/banner/screens/offers_product_list_screen.dart';
import 'package:flutter_sixvalley_ecommerce/features/wishlist/screens/wishlist_screen.dart';
import 'package:provider/provider.dart';
import 'faq_screen_view.dart';
import 'package:flutter_sixvalley_ecommerce/features/more/widgets/title_button_widget.dart';


class MoreScreen extends StatefulWidget {
  const MoreScreen({super.key});
  @override
  State<MoreScreen> createState() => _MoreScreenState();
}

class _MoreScreenState extends State<MoreScreen> {
  String? version;
  bool singleVendor = false;


  @override
  void initState() {

    if(Provider.of<AuthController>(context, listen: false).isLoggedIn()) {
      version = Provider.of<SplashController>(context,listen: false).configModel!.softwareVersion ?? 'version';
      Provider.of<ProfileController>(context, listen: false).getUserInfo(context);

    }
    singleVendor = Provider.of<SplashController>(context, listen: false).configModel!.businessMode == "single";

    super.initState();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Consumer<AuthController>(
            builder: (ctx, authController, _) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Profile Header Section
                  Padding(
                    padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          getTranslated('profile', context) ?? '',
                          style: titilliumSemiBold.copyWith(
                            fontSize: 22,
                            color: Theme.of(context).colorScheme.onPrimary,
                            letterSpacing: 0.5,
                          ),
                        ),
                        const SizedBox(height: Dimensions.paddingSizeDefault),
                        // Profile Info Card
                        Container(
                          height: 150,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(
                              Theme.of(context).brightness == Brightness.dark ? 40 : 40,
                            ),
                            color: Theme.of(context).cardColor,
                            border: Border.all(
                              color: Theme.of(context).primaryColor.withValues(alpha: 0.1),
                              width: 1.5,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: Theme.of(context).primaryColor.withValues(alpha: .12),
                                blurRadius: 12,
                                spreadRadius: 2,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(
                              Theme.of(context).brightness == Brightness.dark ? 20 : 20,
                            ),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(vertical: 0.0),
                              child: const ProfileInfoSectionWidget(),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // General Section with Grid Layout
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      Dimensions.paddingSizeDefault,
                      Dimensions.paddingSizeLarge,
                      Dimensions.paddingSizeDefault,
                      Dimensions.paddingSizeSmall,
                    ),
                    child: Text(
                      getTranslated('general', context) ?? '',
                      style: titilliumSemiBold.copyWith(
                        fontSize: 18,
                        color: Theme.of(context).colorScheme.onPrimary,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: Dimensions.paddingSizeDefault,
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: Theme.of(context).primaryColor.withValues(alpha: 0.1),
                          width: 1.5,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Theme.of(context).primaryColor.withValues(alpha: .12),
                            blurRadius: 12,
                            spreadRadius: 2,
                            offset: const Offset(0, 4),
                          ),
                        ],
                        color: Theme.of(context).cardColor,
                      ),
                      child: Consumer<SplashController>(
                        builder: (context, splashController, _) {
                          return Column(
                            children: [
                              MenuButtonWidget(
                                image: Images.trackOrderIcon,
                                title: getTranslated('TRACK_ORDER', context),
                                navigateTo: const GuestTrackOrderScreen(),
                              ),
                              if (authController.isLoggedIn())
                                MenuButtonWidget(
                                  image: Images.user,
                                  title: getTranslated('profile', context),
                                  navigateTo: const ProfileScreen1(),
                                ),
                              MenuButtonWidget(
                                image: Images.address,
                                title: getTranslated('addresses', context),
                                navigateTo: const AddressListScreen(),
                              ),
                              MenuButtonWidget(
                                image: Images.coupon,
                                title: getTranslated('coupons', context),
                                navigateTo: const CouponList(),
                              ),
                              MenuButtonWidget(
                                image: Images.offerIcon,
                                title: getTranslated('offers', context),
                                navigateTo: const OfferProductListScreen(),
                              ),
                              if (authController.isLoggedIn())
                                MenuButtonWidget(
                                  image: Images.wishlist,
                                  title: getTranslated('wishlist', context),
                                  navigateTo: const WishListScreen(),
                                ),
                              if (authController.isLoggedIn())
                                if (splashController.configModel?.refEarningStatus == "1")
                                  MenuButtonWidget(
                                    image: Images.refIcon,
                                    title: getTranslated('refer_and_earn', context),
                                    isProfile: true,
                                    navigateTo: const ReferAndEarnScreen(),
                                  ),
                              MenuButtonWidget(
                                image: Images.category,
                                title: getTranslated('CATEGORY', context),
                                navigateTo: const CategoryScreen(),
                              ),
                              if (authController.isLoggedIn())
                                MenuButtonWidget(
                                  image: Images.restockIcon,
                                  title: getTranslated('restock_requests', context),
                                  navigateTo: const RestockListScreen(),
                                ),
                              if (splashController.configModel!.activeTheme != "default" && authController.isLoggedIn())
                                MenuButtonWidget(
                                  image: Images.compare,
                                  title: getTranslated('compare_products', context),
                                  navigateTo: const CompareProductScreen(),
                                ),
                              MenuButtonWidget(
                                image: Images.notification,
                                title: getTranslated('notification', context),
                                isNotification: true,
                                navigateTo: const NotificationScreen(),
                              ),
                              MenuButtonWidget(
                                image: Images.settings,
                                title: getTranslated('settings', context),
                                navigateTo: const SettingsScreen(),
                                showDivider: false,
                              ),
                              if (splashController.configModel?.blogUrl?.isNotEmpty ?? false)
                                MenuButtonWidget(
                                  image: Images.blogIcon,
                                  title: getTranslated('blog', context),
                                  navigateTo: BlogScreen(
                                    url: splashController.configModel?.blogUrl ?? '',
                                  ),
                                  showDivider: false,
                                ),
                            ],
                          );
                        },
                      ),
                    ),
                  ),

                  // Help & Support Section
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      Dimensions.paddingSizeDefault,
                      Dimensions.paddingSizeLarge,
                      Dimensions.paddingSizeDefault,
                      Dimensions.paddingSizeSmall,
                    ),
                    child: Text(
                      getTranslated('help_and_support', context) ?? '',
                      style: titilliumSemiBold.copyWith(
                        fontSize: 18,
                        color: Theme.of(context).colorScheme.onPrimary,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: Dimensions.paddingSizeDefault,
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: Theme.of(context).primaryColor.withValues(alpha: 0.1),
                          width: 1.5,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Theme.of(context).primaryColor.withValues(alpha: .12),
                            blurRadius: 12,
                            spreadRadius: 2,
                            offset: const Offset(0, 4),
                          ),
                        ],
                        color: Theme.of(context).cardColor,
                      ),
                      child: Consumer<SplashController>(
                        builder: (context, splashController, _) {
                          return Column(
                            children: [
                              if (!singleVendor)
                                MenuButtonWidget(
                                  image: Images.chats,
                                  title: getTranslated('inbox', context),
                                  navigateTo: const InboxScreen(),
                                ),
                              MenuButtonWidget(
                                image: Images.callIcon,
                                title: getTranslated('contact_us', context),
                                navigateTo: const ContactUsScreen(),
                              ),
                              MenuButtonWidget(
                                image: Images.preference,
                                title: getTranslated('support_ticket', context),
                                navigateTo: const SupportTicketScreen(),
                              ),
                              if (splashController.defaultBusinessPages != null && splashController.defaultBusinessPages!.isNotEmpty) ...[
                                if (getPageBySlug('terms-and-conditions', splashController.defaultBusinessPages) != null)
                                  MenuButtonWidget(
                                    image: Images.termCondition,
                                    title: getTranslated('terms_condition', context),
                                    navigateTo: HtmlViewScreen(
                                      page: getPageBySlug('terms-and-conditions', splashController.defaultBusinessPages),
                                    ),
                                  ),
                                if (getPageBySlug('privacy-policy', splashController.defaultBusinessPages) != null)
                                  MenuButtonWidget(
                                    image: Images.privacyPolicy,
                                    title: getTranslated('privacy_policy', context),
                                    navigateTo: HtmlViewScreen(
                                      page: getPageBySlug('privacy-policy', splashController.defaultBusinessPages),
                                    ),
                                  ),
                                if (getPageBySlug('refund-policy', splashController.defaultBusinessPages) != null)
                                  MenuButtonWidget(
                                    image: Images.termCondition,
                                    title: getTranslated('refund_policy', context),
                                    navigateTo: HtmlViewScreen(
                                      page: getPageBySlug('refund-policy', splashController.defaultBusinessPages),
                                    ),
                                  ),
                                if (getPageBySlug('return-policy', splashController.defaultBusinessPages) != null)
                                  MenuButtonWidget(
                                    image: Images.termCondition,
                                    title: getTranslated('return_policy', context),
                                    navigateTo: HtmlViewScreen(
                                      page: getPageBySlug('return-policy', splashController.defaultBusinessPages),
                                    ),
                                  ),
                                if (getPageBySlug('cancellation-policy', splashController.defaultBusinessPages) != null)
                                  MenuButtonWidget(
                                    image: Images.termCondition,
                                    title: getTranslated('cancellation_policy', context),
                                    navigateTo: HtmlViewScreen(
                                      page: getPageBySlug('cancellation-policy', splashController.defaultBusinessPages),
                                    ),
                                  ),
                                if (getPageBySlug('shipping-policy', splashController.defaultBusinessPages) != null)
                                  MenuButtonWidget(
                                    image: Images.termCondition,
                                    title: getTranslated('shipping_policy', context),
                                    navigateTo: HtmlViewScreen(
                                      page: getPageBySlug('shipping-policy', splashController.defaultBusinessPages),
                                    ),
                                  ),
                              ],
                              MenuButtonWidget(
                                image: Images.faq,
                                title: getTranslated('faq', context),
                                navigateTo: FaqScreen(title: getTranslated('faq', context)),
                              ),
                              if (getPageBySlug('about-us', splashController.defaultBusinessPages) != null)
                                MenuButtonWidget(
                                  image: Images.user,
                                  title: getTranslated('about_us', context),
                                  navigateTo: HtmlViewScreen(
                                    page: getPageBySlug('about-us', splashController.defaultBusinessPages),
                                  ),
                                  showDivider: false,
                                ),
                              if (splashController.businessPages != null && splashController.businessPages!.isNotEmpty)
                                ListView.builder(
                                  itemCount: splashController.businessPages?.length,
                                  shrinkWrap: true,
                                  padding: EdgeInsets.zero,
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemBuilder: (context, index) {
                                    final isLast = index == (splashController.businessPages?.length ?? 0) - 1;
                                    return MenuButtonWidget(
                                      image: Images.termCondition,
                                      title: splashController.businessPages?[index].title,
                                      navigateTo: HtmlViewScreen(
                                        page: splashController.businessPages?[index],
                                      ),
                                      showDivider: !isLast,
                                    );
                                  },
                                )
                                else
                                  const SizedBox(),
                            ],
                          );
                        },
                      ),
                    ),
                  ),

                  // Sign In/Out Button
                  Padding(
                    padding: const EdgeInsets.fromLTRB(
                      Dimensions.paddingSizeDefault,
                      Dimensions.paddingSizeLarge,
                      Dimensions.paddingSizeDefault,
                      Dimensions.paddingSizeSmall,
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: Theme.of(context).primaryColor.withValues(alpha: 0.1),
                      ),
                      child: ListTile(
                        leading: SizedBox(
                          width: 30,
                          child: Image.asset(
                            Images.logOut,
                            color: Theme.of(context).primaryColor,
                          ),
                        ),
                        title: Text(
                          !authController.isLoggedIn()
                              ? getTranslated('sign_in', context) ?? ''
                              : getTranslated('sign_out', context) ?? '',
                          style: titilliumSemiBold.copyWith(
                            fontSize: 16,
                            color: Theme.of(context).primaryColor,
                          ),
                        ),
                        onTap: () {
                          if (!authController.isLoggedIn()) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const LoginScreen(),
                              ),
                            );
                          } else {
                            showModalBottomSheet(
                              backgroundColor: Colors.transparent,
                              context: context,
                              builder: (_) => const LogoutCustomBottomSheetWidget(),
                            );
                          }
                        },
                      ),
                    ),
                  ),

                  // Version Info
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: Dimensions.paddingSizeLarge,
                      horizontal: Dimensions.paddingSizeDefault,
                    ),
                    child: Center(
                      child: Text(
                        '${getTranslated('version', context)} ${AppConstants.appVersion}',
                        style: textRegular.copyWith(
                          fontSize: 12,
                          color: Theme.of(context).hintColor,
                          letterSpacing: 0.3,
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }


  BusinessPageModel? getPageBySlug(String slug, List<BusinessPageModel>? pagesList) {
    BusinessPageModel? pageModel;
    if(pagesList != null && pagesList.isNotEmpty){
      for (var page in pagesList) {
        if(page.slug == slug) {
          pageModel = page;
        }
      }
    }
    return pageModel;
  }

}




