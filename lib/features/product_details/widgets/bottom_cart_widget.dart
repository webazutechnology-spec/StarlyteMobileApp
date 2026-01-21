import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sixvalley_ecommerce/common/basewidget/custom_directionality_widget.dart';
import 'package:flutter_sixvalley_ecommerce/data/model/api_response.dart';
import 'package:flutter_sixvalley_ecommerce/features/checkout/screens/checkout_screen.dart';
import 'package:flutter_sixvalley_ecommerce/features/product_details/domain/models/product_details_model.dart';
//import 'package:flutter_sixvalley_ecommerce/features/product_details/widgets/cart_bottom_sheet_widget.dart';
import 'package:flutter_sixvalley_ecommerce/features/product_details/widgets/shipping_method_dialog.dart';
import 'package:flutter_sixvalley_ecommerce/features/shipping/domain/models/shipping_method_model.dart';
import 'package:flutter_sixvalley_ecommerce/features/splash/controllers/splash_controller.dart';
import 'package:flutter_sixvalley_ecommerce/helper/price_converter.dart';
import 'package:flutter_sixvalley_ecommerce/helper/responsive_helper.dart';
import 'package:flutter_sixvalley_ecommerce/helper/shop_helper.dart';
import 'package:flutter_sixvalley_ecommerce/localization/language_constrants.dart';
import 'package:flutter_sixvalley_ecommerce/features/cart/controllers/cart_controller.dart';
import 'package:flutter_sixvalley_ecommerce/features/product_details/controllers/product_details_controller.dart';
import 'package:flutter_sixvalley_ecommerce/features/auth/controllers/auth_controller.dart';
import 'package:flutter_sixvalley_ecommerce/features/cart/domain/models/cart_model.dart';
import 'package:flutter_sixvalley_ecommerce/features/product/domain/models/product_model.dart';
import 'package:flutter_sixvalley_ecommerce/common/basewidget/not_logged_in_bottom_sheet_widget.dart';
import 'package:flutter_sixvalley_ecommerce/common/basewidget/custom_button_widget.dart';
import 'package:flutter_sixvalley_ecommerce/main.dart';
//import 'package:flutter_sixvalley_ecommerce/theme/controllers/theme_controller.dart';
import 'package:flutter_sixvalley_ecommerce/utill/custom_themes.dart';
import 'package:flutter_sixvalley_ecommerce/utill/dimensions.dart';
import 'package:flutter_sixvalley_ecommerce/utill/images.dart';
import 'package:flutter_sixvalley_ecommerce/common/basewidget/show_custom_snakbar_widget.dart';
import 'package:flutter_sixvalley_ecommerce/features/cart/screens/cart_screen.dart';
import 'package:provider/provider.dart';

class BottomCartWidget extends StatefulWidget {
  final ProductDetailsModel? product;
  const BottomCartWidget({super.key, required this.product});

  @override
  State<BottomCartWidget> createState() => _BottomCartWidgetState();
}

class _BottomCartWidgetState extends State<BottomCartWidget> {
  bool vacationIsOn = false;
  bool temporaryClose = false;

  int _getVariationIndex(int choiceIndex, int optionIndex) {
    int totalIndex = 0;
    for (int i = 0; i < choiceIndex; i++) {
      totalIndex += widget.product!.choiceOptions![i].options!.length;
    }
    return totalIndex + optionIndex;
  }

  @override
  void initState() {
    super.initState();

    vacationIsOn = ShopHelper.isVacationActive(
      context,
      startDate: widget.product?.seller?.shop?.vacationStartDate,
      endDate: widget.product?.seller?.shop?.vacationEndDate,
      vacationDurationType: widget.product?.seller?.shop?.vacationDurationType,
      vacationStatus: widget.product?.seller?.shop?.vacationStatus,
      isInHouseSeller: widget.product?.addedBy == 'admin',
    );

    if (widget.product?.addedBy == 'admin') {
      if (widget.product != null &&
          (Provider.of<SplashController>(context, listen: false)
                  .configModel
                  ?.inhouseTemporaryClose
                  ?.status ??
              false)) {
        temporaryClose = true;
      } else {
        temporaryClose = false;
      }
    } else {
      if (widget.product != null &&
          widget.product!.seller != null &&
          widget.product!.seller!.shop!.temporaryClose!) {
        temporaryClose = true;
      } else {
        temporaryClose = false;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
        Consumer<ProductDetailsController>(
          builder: (context, productDetailsController, _) {
            double? price = widget.product!.unitPrice;
            int? stock = widget.product!.currentStock;

            List<String> variationList = [];
            if (widget.product?.choiceOptions != null) {
              for (int index = 0;
                  index < widget.product!.choiceOptions!.length;
                  index++) {
                if (productDetailsController.variationIndex != null &&
                    index < productDetailsController.variationIndex!.length) {
                  variationList.add(widget.product!.choiceOptions![index]
                      .options![productDetailsController.variationIndex![index]]
                      .trim());
                }
              }
            }
            String variationType = variationList.join('-').replaceAll(' ', '');

            for (Variation variation in widget.product!.variation!) {
              if (variation.type == variationType) {
                price = variation.price;
                stock = variation.qty;
                break;
              }
            }

            double priceWithDiscount = PriceConverter.convertWithDiscount(
                context,
                price,
                (widget.product?.clearanceSale?.discountAmount ?? 0) > 0
                    ? widget.product?.clearanceSale?.discountAmount
                    : widget.product!.discount,
                (widget.product?.clearanceSale?.discountAmount ?? 0) > 0
                    ? widget.product?.clearanceSale?.discountType
                    : widget.product!.discountType)!;

            double priceWithQuantity = widget.product!.choiceOptions!.fold<int>(
                        0,
                        (sum, choice) => sum + (choice.options?.length ?? 0)) >
                    1
                ? priceWithDiscount *
                    (productDetailsController
                            .multiVariationQuantities.isNotEmpty
                        ? productDetailsController.multiVariationQuantities
                            .reduce((a, b) => a + b)
                        : 0)
                : priceWithDiscount * (productDetailsController.quantity ?? 1);

            return Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: Dimensions.paddingSizeDefault,
                  vertical: Dimensions.paddingSizeSmall),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(getTranslated('total_price', context)!,
                      style: robotoBold.copyWith(
                          color: Theme.of(context).textTheme.bodyLarge?.color)),
                  const SizedBox(width: Dimensions.paddingSizeSmall),
                  CustomDirectionalityWidget(
                    child: Text(
                        PriceConverter.convertPrice(context, priceWithQuantity),
                        style: titilliumBold.copyWith(
                            color:
                                Theme.of(context).textTheme.bodyMedium?.color,
                            fontSize: Dimensions.fontSizeLarge)),
                  ),
                  (widget.product?.taxModel == 'exclude')
                      ? Padding(
                          padding: const EdgeInsets.only(
                              top: Dimensions.paddingSizeExtraSmall),
                          child: Row(
                            children: [
                              Text('(',
                                  style: titilliumRegular.copyWith(
                                    color: Theme.of(context).hintColor,
                                    fontSize: Dimensions.fontSizeDefault,
                                  )),
                              Text('${getTranslated('tax', context)} : ',
                                  style: titilliumRegular.copyWith(
                                    color: Theme.of(context).hintColor,
                                    fontSize: Dimensions.fontSizeDefault,
                                  )),
                              Text('${widget.product?.tax}%',
                                  style: titilliumRegular.copyWith(
                                    color: Theme.of(context).hintColor,
                                    fontSize: Dimensions.fontSizeDefault,
                                  )),
                              Text(')',
                                  style: titilliumRegular.copyWith(
                                    color: Theme.of(context).hintColor,
                                    fontSize: Dimensions.fontSizeDefault,
                                  )),
                            ],
                          ),
                        )
                      : Padding(
                          padding: const EdgeInsets.only(
                              top: Dimensions.paddingSizeExtraSmall),
                          child: Text(
                              '(${getTranslated('tax', context)} ${widget.product?.tax})',
                              style: titilliumRegular.copyWith(
                                  color: Theme.of(context).hintColor,
                                  fontSize: Dimensions.fontSizeDefault)))
                ],
              ),
            );
          },
        ),
        Container(
            height: 70,
            padding: const EdgeInsets.all(Dimensions.paddingSizeDefault),
            decoration: BoxDecoration(
                color: Theme.of(context).highlightColor,
                borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(10),
                    topRight: Radius.circular(10)),
                boxShadow: [
                  BoxShadow(
                      color: Theme.of(context).hintColor,
                      blurRadius: .5,
                      spreadRadius: .1)
                ]),
            child: Row(children: [
              Padding(
                  padding:
                      const EdgeInsets.all(Dimensions.paddingSizeExtraSmall),
                  child: Stack(children: [
                    InkWell(
                      onTap: () => Navigator.of(context).push(MaterialPageRoute(
                          builder: (context) => const CartScreen())),
                      child: Image.asset(Images.cartArrowDownImage,
                          color: Theme.of(context).textTheme.bodyMedium?.color),
                    ),
                    Positioned.fill(
                        child: Container(
                      transform: Matrix4.translationValues(10, -3, 0),
                      child: Align(
                        alignment: Alignment.topRight,
                        child: Consumer<CartController>(
                            builder: (context, cart, child) {
                          return Container(
                            height: ResponsiveHelper.isTab(context) ? 25 : 20,
                            width: ResponsiveHelper.isTab(context) ? 25 : 20,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.color),
                            child: Center(
                              child: Text(cart.cartList.length.toString(),
                                  style: textRegular.copyWith(
                                      fontSize: Dimensions.fontSizeSmall,
                                      color: Theme.of(context).highlightColor)),
                            ),
                          );
                        }),
                      ),
                    ))
                  ])),
              const SizedBox(width: Dimensions.paddingSizeDefaultAddress),
              // Expanded(child: InkWell(
              //   onTap: () {
              //     if (vacationIsOn || temporaryClose) {
              //       showCustomSnackBar(
              //           getTranslated('this_shop_is_close_now', context), context,
              //           isToaster: true);
              //     } else {
              //       showModalBottomSheet(
              //           context: context,
              //           isScrollControlled: true,
              //           backgroundColor:
              //               Theme.of(context).primaryColor.withValues(alpha: 0),
              //           builder: (con) => CartBottomSheetWidget(
              //                 product: widget.product,
              //                 callback: () {
              //                   showCustomSnackBar(
              //                       getTranslated('added_to_cart', context), context,
              //                       isError: false);
              //                 },
              //               ));
              //     }
              //   },
              //   child: Container(
              //     margin: const EdgeInsets.symmetric(
              //         horizontal: Dimensions.paddingSizeExtraSmall),
              //     alignment: Alignment.center,
              //     decoration: BoxDecoration(
              //         borderRadius: BorderRadius.circular(10),
              //         color: Theme.of(context).primaryColor),
              //     child: Text(
              //       getTranslated('add_to_cart', context)!,
              //       style: titilliumSemiBold.copyWith(
              //           fontSize: Dimensions.fontSizeLarge,
              //           color: Provider.of<ThemeController>(context, listen: false)
              //                   .darkTheme
              //               ? Theme.of(context).hintColor
              //               : Theme.of(context).highlightColor),
              //     ),
              //   ),
              // )),

              //add_to_cart_section - bottomsheet code from CartBottomSheetWidget
              Expanded(
                child: Consumer<ProductDetailsController>(
                  builder: (context, productDetailsController, _) {
                    int? stock = widget.product!.currentStock;

                    CartModelBody cart = CartModelBody(
                      productId: widget.product!.id,
                      variant: '',
                      color: '',
                      variation: null,
                      quantity: productDetailsController.quantity,
                      variantKey: null,
                      digitalVariantPrice: null,
                    );

                    return (stock! <= 0 &&
                            widget.product!.productType == "physical")
                        ? Provider.of<AuthController>(context, listen: false)
                                .isLoggedIn()
                            ? CustomButton(
                                isLoading: Provider.of<CartController>(context)
                                    .addToCartLoading,
                                backgroundColor: Colors.white,
                                textColor: Theme.of(context).primaryColor,
                                isBorder: true,
                                borderColor: Theme.of(context).primaryColor,
                                loadingColor: Theme.of(context).primaryColor,
                                radius: Dimensions.radiusDefault,
                                buttonText:
                                    getTranslated('request_restock', context),
                                onTap: () {},
                              )
                            : CustomButton(
                                textColor: Colors.white,
                                buttonText:
                                    getTranslated('request_restock', context),
                                onTap: () {
                                  showCustomSnackBar(
                                    getTranslated(
                                        'to_request_the_restock', context),
                                    context,
                                  );
                                },
                              )
                        : Provider.of<CartController>(context).addToCartLoading
                            ? const Center(child: CircularProgressIndicator())
                            : Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Expanded(
                                    child: Consumer<SplashController>(
                                      builder: (context, configProvider, _) {
                                        return CustomButton(
                                          isBuy: true,
                                          radius: 6,
                                          buttonText: getTranslated(
                                            stock == 0 &&
                                                    widget.product!
                                                            .productType ==
                                                        "physical"
                                                ? 'out_of_stock'
                                                : 'buy_now',
                                            context,
                                          ),
                                          onTap: () async {
                                            final bool isLoggedIn =
                                                Provider.of<AuthController>(
                                                        context,
                                                        listen: false)
                                                    .isLoggedIn();

                                            if (configProvider.configModel
                                                        ?.guestCheckOut ==
                                                    0 &&
                                                !isLoggedIn) {
                                              showModalBottomSheet(
                                                backgroundColor:
                                                    Colors.transparent,
                                                context: context,
                                                builder: (_) =>
                                                    const NotLoggedInBottomSheetWidget(),
                                              );
                                            } else if (stock <
                                                    widget.product!
                                                        .minimumOrderQty! &&
                                                widget.product!.productType ==
                                                    "physical") {
                                              showCustomSnackBar(
                                                  getTranslated(
                                                      'out_of_stock', context),
                                                  context);
                                            } else if (stock >=
                                                    widget.product!
                                                        .minimumOrderQty! ||
                                                widget.product!.productType ==
                                                    "digital") {
                                              if (widget.product!
                                                          .choiceOptions !=
                                                      null &&
                                                  widget.product!.choiceOptions!
                                                      .isNotEmpty) {
                                                _addMultipleVariationsToCart(
                                                    productDetailsController,
                                                    context,
                                                    buyNow: true);
                                              } else {
                                                if ((productDetailsController
                                                            .quantity ??
                                                        0) <
                                                    (widget.product
                                                            ?.minimumOrderQty ??
                                                        1)) {
                                                  showCustomSnackBar(
                                                    '${getTranslated('to_order_this_item_minimum_order_quantity_is', context)} ${widget.product?.minimumOrderQty}',
                                                    context,
                                                  );
                                                  return;
                                                }

                                                await Provider.of<
                                                            CartController>(
                                                        context,
                                                        listen: false)
                                                    .addToCartAPI(
                                                  cart,
                                                  context,
                                                  widget
                                                      .product!.choiceOptions!,
                                                  productDetailsController
                                                      .variationIndex,
                                                  buyNow: 1,
                                                );
                                              }
                                            }
                                          },
                                        );
                                      },
                                    ),
                                  ),
                                  const SizedBox(
                                      width: Dimensions.paddingSizeDefault),
                                  Expanded(
                                    child: CustomButton(
                                      radius: 6,
                                      buttonText: getTranslated(
                                        stock == 0 &&
                                                widget.product!.productType ==
                                                    "physical"
                                            ? 'out_of_stock'
                                            : 'add_to_cart',
                                        context,
                                      ),
                                      onTap: () {
                                        if (widget.product!.choiceOptions !=
                                                null &&
                                            widget.product!.choiceOptions!
                                                .isNotEmpty) {
                                          _addMultipleVariationsToCart(
                                              productDetailsController,
                                              context);
                                        } else {
                                          if ((productDetailsController
                                                      .quantity ??
                                                  0) <
                                              (widget.product
                                                      ?.minimumOrderQty ??
                                                  1)) {
                                            showCustomSnackBar(
                                              '${getTranslated('to_order_this_item_minimum_order_quantity_is', context)} ${widget.product?.minimumOrderQty}',
                                              context,
                                            );
                                            return;
                                          }

                                          if (stock <
                                                  widget.product!
                                                      .minimumOrderQty! &&
                                              widget.product!.productType ==
                                                  "physical") {
                                            showCustomSnackBar(
                                                getTranslated(
                                                    'out_of_stock', context),
                                                context);
                                          } else if (stock >=
                                                  widget.product!
                                                      .minimumOrderQty! ||
                                              widget.product!.productType ==
                                                  "digital") {
                                            Provider.of<CartController>(context,
                                                    listen: false)
                                                .addToCartAPI(
                                              cart,
                                              context,
                                              widget.product!.choiceOptions!,
                                              productDetailsController
                                                  .variationIndex,
                                            );
                                          }
                                        }
                                      },
                                    ),
                                  ),
                                ],
                              );
                  },
                ),
              ),
            ])),
      ],
      ),
    );
  }

  void _onTapBuyNow(
      CartModelBody cart,
      BuildContext context,
      List<ChoiceOptions> choices,
      List<int>? variationIndexes,
      Response<dynamic>? response) {
    if (_isSelectShippingMethod(response)) {
      List<ShippingMethodModel>? shippingMethodList = [];

      response?.data['shipping_method_list'].forEach((element) {
        shippingMethodList.add(ShippingMethodModel.fromJson(element));
      });

      showDialog(
          context: Get.context!,
          builder: (context) => Dialog(
                backgroundColor: Colors.transparent,
                child: ChooseShippingMethodDialog(shippingMethodList, cart,
                    choices, variationIndexes, _navigateToCheckoutScreen),
              ));
    } else {
      CartModel cart = CartModel.fromJson(response?.data['cart']);
      _navigateToCheckoutScreen(context, cart, 0);
    }
  }

  bool _isSelectShippingMethod(Response<dynamic>? response) =>
      response?.data['status'] == 2;

  void _navigateToCheckoutScreen(
      BuildContext context, CartModel cart, double shippingCost) {
    final double discount = cart.discount! * cart.quantity!;
    final double amount = (cart.price! - cart.discount!) * cart.quantity!;
    final int totalQuantity = cart.quantity ?? 0;
    final bool hasPhysical = cart.productType == "physical";
    double tax = 0.0;
    double shippingAmount = (shippingCost + cart.shippingCost!);

    if (cart.taxModel == "exclude") {
      tax += cart.tax! * cart.quantity!;
    }

    if (cart.freeDeliveryOrderAmount != null) {
      shippingAmount =
          shippingAmount - cart.freeDeliveryOrderAmount!.shippingCostSaved!;
    }

    Navigator.of(Get.context!).push(MaterialPageRoute(
        builder: (context) => CheckoutScreen(
            cartList: [cart],
            discount: discount,
            tax: tax,
            totalOrderAmount: amount,
            shippingFee: shippingAmount,
            quantity: totalQuantity,
            onlyDigital: !hasPhysical,
            hasPhysical: hasPhysical)));
  }

  void _addMultipleVariationsToCart(
      ProductDetailsController controller, BuildContext context,
      {bool buyNow = false}) async {
    List<Map<String, dynamic>> items = [];

    for (int choiceIndex = 0;
        choiceIndex < widget.product!.choiceOptions!.length;
        choiceIndex++) {
      for (int optionIndex = 0;
          optionIndex <
              widget.product!.choiceOptions![choiceIndex].options!.length;
          optionIndex++) {
        int variationIndex = _getVariationIndex(choiceIndex, optionIndex);
        int quantity = controller.multiVariationQuantities.isNotEmpty &&
                variationIndex < controller.multiVariationQuantities.length
            ? controller.multiVariationQuantities[variationIndex]
            : 0;

        if (quantity > 0) {
          List<int> variationIndexes = [];
          for (int index = 0;
              index < widget.product!.choiceOptions!.length;
              index++) {
            variationIndexes.add(index == choiceIndex
                ? optionIndex
                : controller.variationIndex![index]);
          }

          List<String> variationList = [];
          Map<String?, dynamic> choice = {};

          for (int index = 0;
              index < widget.product!.choiceOptions!.length;
              index++) {
            variationList.add(widget.product!.choiceOptions![index]
                .options![variationIndexes[index]]
                .trim());
            choice.addAll({
              widget.product!.choiceOptions![index].name: widget.product!
                  .choiceOptions![index].options![variationIndexes[index]]
            });
          }

          String variationType = variationList.join('-').replaceAll(' ', '');

          Variation? matchingVariation = widget.product!.variation?.firstWhere(
            (v) => v.type == variationType,
            orElse: () => Variation(type: variationType),
          );

          Map<String?, dynamic> item = {
            'id': widget.product!.id,
            'quantity': quantity,
            'variant': matchingVariation?.type,
          };

          item.addAll(choice);
          items.add(Map<String, dynamic>.from(item));
        }
      }
    }

    if (items.isEmpty) {
      showCustomSnackBar(
          getTranslated('please_select_at_least_one_variation', context) ??
              'Please select at least one variation',
          context);
      return;
    }

    final ApiResponseModel apiResponse =
        await Provider.of<CartController>(context, listen: false)
            .addMultipleItemsToCartAPI(
                widget.product!.id!, items, context, buyNow ? 1 : 0);

    print('=== ADD MULTIPLE ITEMS RESPONSE ===');
    print('Status Code: ${apiResponse.response?.statusCode}');
    print('Response Data: ${apiResponse.response?.data}');
    print('Buy Now: $buyNow');
    print('===================================');

    if (buyNow && apiResponse.response?.statusCode == 200) {
      List<dynamic> responseList = apiResponse.response!.data;
      if (responseList.isNotEmpty && responseList[0]['status'] == 1) {
        CartModelBody cart = CartModelBody(
            productId: widget.product!.id,
            variant: '',
            color: '',
            variation: null,
            quantity: controller.quantity,
            variantKey: null,
            digitalVariantPrice: null);
        _onTapBuyNow(cart, Get.context!, widget.product!.choiceOptions!,
            controller.variationIndex, apiResponse.response);
      }
    }
  }
}
