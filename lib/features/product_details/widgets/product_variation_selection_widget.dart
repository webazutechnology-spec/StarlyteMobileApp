import 'package:flutter/material.dart';
//import 'package:flutter_sixvalley_ecommerce/features/product/domain/models/product_model.dart';
import 'package:flutter_sixvalley_ecommerce/features/product_details/controllers/product_details_controller.dart';
import 'package:flutter_sixvalley_ecommerce/features/product_details/domain/models/product_details_model.dart';
import 'package:flutter_sixvalley_ecommerce/features/product_details/widgets/color_selection_widget.dart';
import 'package:flutter_sixvalley_ecommerce/features/product_details/widgets/min_order_quanty_widget.dart';
import 'package:flutter_sixvalley_ecommerce/localization/language_constrants.dart';
import 'package:flutter_sixvalley_ecommerce/theme/controllers/theme_controller.dart';
import 'package:flutter_sixvalley_ecommerce/utill/custom_themes.dart';
import 'package:flutter_sixvalley_ecommerce/utill/dimensions.dart';
import 'package:provider/provider.dart';

class ProductVariationSelectionWidget extends StatefulWidget {
  final ProductDetailsModel? product;

  const ProductVariationSelectionWidget({super.key, required this.product});

  @override
  State<ProductVariationSelectionWidget> createState() =>
      _ProductVariationSelectionWidgetState();
}

class _ProductVariationSelectionWidgetState
    extends State<ProductVariationSelectionWidget> {
  final Map<int, TextEditingController> _textControllers = {};

  @override
  void initState() {
    super.initState();
    // Check if multiVariationQuantities is already initialized
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final controller =
          Provider.of<ProductDetailsController>(context, listen: false);
      if (controller.multiVariationQuantities.isEmpty &&
          widget.product!.choiceOptions != null &&
          widget.product!.choiceOptions!.isNotEmpty) {
        controller.initData(
            widget.product!, widget.product!.minimumOrderQty ?? 1, context);
      }
    });
  }

  @override
  void dispose() {
    _textControllers.forEach((key, controller) => controller.dispose());
    super.dispose();
  }

  TextEditingController _getController(int index, int currentQuantity) {
    if (!_textControllers.containsKey(index)) {
      _textControllers[index] =
          TextEditingController(text: currentQuantity.toString());
    } else if (_textControllers[index]!.text != currentQuantity.toString()) {
      _textControllers[index]!.text = currentQuantity.toString();
    }
    return _textControllers[index]!;
  }

  int _getVariationIndex(int choiceIndex, int optionIndex) {
    int totalIndex = 0;
    for (int i = 0; i < choiceIndex; i++) {
      totalIndex += widget.product!.choiceOptions![i].options!.length;
    }
    return totalIndex + optionIndex;
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ProductDetailsController>(
      builder: (ctx, productDetailsController, child) {
        int? stock = widget.product!.currentStock;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (widget.product!.colors != null &&
                widget.product!.colors!.isNotEmpty)
              ColorSelectionWidget(
                  product: widget.product!,
                  detailsController: productDetailsController),
            if (widget.product!.colors != null &&
                widget.product!.colors!.isNotEmpty)
              const SizedBox(height: Dimensions.paddingSizeSmall),
            if (widget.product!.choiceOptions != null &&
                widget.product!.choiceOptions!.isNotEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: Dimensions.homePagePadding),
                child: ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: widget.product!.choiceOptions!.length,
                  itemBuilder: (ctx, index) {
                    if (widget.product!.choiceOptions![index].options == null ||
                        widget
                            .product!.choiceOptions![index].options!.isEmpty) {
                      return const SizedBox();
                    }
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (widget.product!.productType != "digital")
                          Text(
                            '$stock ${getTranslated('in_stock', context)}',
                            style: titilliumRegular.copyWith(
                                fontSize: Dimensions.fontSizeLarge,
                                color: Theme.of(context)
                                    .textTheme
                                    .bodyLarge
                                    ?.color),
                            maxLines: 1,
                          ),
                        const SizedBox(height: Dimensions.paddingSizeSmall),
                        Text(
                          '${getTranslated('available', context)}  ${widget.product!.choiceOptions![index].title} : ',
                          style: titilliumRegular.copyWith(
                              fontSize: Dimensions.fontSizeDefault),
                        ),
                        const SizedBox(height: Dimensions.paddingSizeSmall),
                        ListView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          itemCount: widget
                              .product!.choiceOptions![index].options!.length,
                          itemBuilder: (context, i) {
                            return Container(
                              decoration: BoxDecoration(
                                  color: Theme.of(context).highlightColor,
                                  borderRadius: BorderRadius.circular(5)),
                              padding: const EdgeInsets.all(
                                  Dimensions.paddingSizeExtraSmall),
                              margin: const EdgeInsets.only(
                                  bottom: Dimensions.paddingSizeSmall),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(5),
                                        color: Provider.of<ThemeController>(
                                                    context,
                                                    listen: false)
                                                .darkTheme
                                            ? Color(
                                                0x00FFFFFF) // Dark theme color
                                            : Theme.of(context)
                                                .colorScheme
                                                .secondary
                                                .withValues(alpha: 0.08),
                                        // border: Border.all(
                                        //     width: 2,
                                        //     color: Theme.of(context)
                                        //         .colorScheme
                                        //         .secondary),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal:
                                              Dimensions.paddingSizeDefault,
                                          vertical: Dimensions.paddingSizeSmall,
                                        ),
                                        child: Text(
                                          widget.product!.choiceOptions![index]
                                              .options![i]
                                              .trim(),
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: titilliumRegular.copyWith(
                                            fontSize:
                                                Dimensions.fontSizeDefault,
                                            color:
                                                Theme.of(context).primaryColor,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(
                                      width: Dimensions.paddingSizeExtraLarge),
                                  QuantityButton(
                                    isIncrement: false,
                                    quantity: productDetailsController
                                            .multiVariationQuantities.isNotEmpty
                                        ? productDetailsController
                                                .multiVariationQuantities[
                                            _getVariationIndex(index, i)]
                                        : 0,
                                    stock: stock,
                                    minimumOrderQuantity:
                                        widget.product!.minimumOrderQty,
                                    digitalProduct:
                                        widget.product!.productType ==
                                            "digital",
                                    multiVariationIndex:
                                        _getVariationIndex(index, i),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal:
                                            Dimensions.paddingSizeSmall),
                                    child: SizedBox(
                                      width: 40,
                                      child: TextField(
                                        textAlign: TextAlign.center,
                                        keyboardType: TextInputType.number,
                                        controller: _getController(
                                          _getVariationIndex(index, i),
                                          productDetailsController
                                                      .multiVariationQuantities
                                                      .isNotEmpty &&
                                                  _getVariationIndex(index, i) <
                                                      productDetailsController
                                                          .multiVariationQuantities
                                                          .length
                                              ? productDetailsController
                                                      .multiVariationQuantities[
                                                  _getVariationIndex(index, i)]
                                              : 0,
                                        ),
                                        style: textMedium.copyWith(
                                            fontSize: Dimensions.fontSizeLarge),
                                        decoration: const InputDecoration(
                                          border: InputBorder.none,
                                          contentPadding: EdgeInsets.zero,
                                          isDense: true,
                                        ),
                                        onChanged: (value) {
                                          int? newQuantity =
                                              int.tryParse(value);
                                          if (newQuantity != null &&
                                              newQuantity >= 0) {
                                            int varIndex =
                                                _getVariationIndex(index, i);
                                            if (varIndex <
                                                productDetailsController
                                                    .multiVariationQuantities
                                                    .length) {
                                              productDetailsController
                                                  .setMultiVariationQuantity(
                                                varIndex,
                                                newQuantity,
                                                notify: false,
                                              );
                                            }
                                          }
                                        },
                                      ),
                                    ),
                                  ),
                                  QuantityButton(
                                    isIncrement: true,
                                    quantity: productDetailsController
                                            .multiVariationQuantities.isNotEmpty
                                        ? productDetailsController
                                                .multiVariationQuantities[
                                            _getVariationIndex(index, i)]
                                        : 0,
                                    stock: stock,
                                    minimumOrderQuantity:
                                        widget.product!.minimumOrderQty,
                                    digitalProduct:
                                        widget.product!.productType ==
                                            "digital",
                                    multiVariationIndex:
                                        _getVariationIndex(index, i),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                      ],
                    );
                  },
                ),
              )
            else
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: Dimensions.homePagePadding),
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: widget.product!.choiceOptions!.length,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (ctx, index) {
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          '${getTranslated('available', context)}  ${widget.product!.choiceOptions![index].title} : ',
                          style: titilliumRegular.copyWith(
                              fontSize: Dimensions.fontSizeDefault),
                        ),
                        const SizedBox(width: Dimensions.paddingSizeExtraSmall),
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 5.0),
                            child: SizedBox(
                              height: 40,
                              child: RepaintBoundary(
                                child: ListView.builder(
                                  shrinkWrap: true,
                                  padding: EdgeInsets.zero,
                                  scrollDirection: Axis.horizontal,
                                  itemCount: widget.product!
                                      .choiceOptions![index].options!.length,
                                  itemBuilder: (ctx, i) {
                                    return Padding(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal:
                                              Dimensions.paddingSizeExtraSmall),
                                      child: InkWell(
                                        onTap: () => productDetailsController
                                            .setCartVariationIndex(
                                                1, index, i, context),
                                        child: Container(
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(5),
                                            color: productDetailsController
                                                            .variationIndex![
                                                        index] ==
                                                    i
                                                ? Theme.of(context).primaryColor
                                                : Theme.of(context)
                                                    .colorScheme
                                                    .onTertiary,
                                          ),
                                          child: Container(
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(5),
                                              border: Border.all(
                                                width: 2,
                                                color: productDetailsController
                                                                .variationIndex![
                                                            index] ==
                                                        i
                                                    ? Theme.of(context)
                                                        .cardColor
                                                    : const Color(0x00FFFFFF),
                                              ),
                                            ),
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: Dimensions
                                                          .paddingSizeDefault),
                                              child: Center(
                                                child: Text(
                                                  widget
                                                      .product!
                                                      .choiceOptions![index]
                                                      .options![i]
                                                      .trim(),
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style:
                                                      titilliumRegular.copyWith(
                                                    fontSize: Dimensions
                                                        .fontSizeDefault,
                                                    color: (productDetailsController.variationIndex![
                                                                    index] !=
                                                                i &&
                                                            !Provider.of<
                                                                        ThemeController>(
                                                                    context,
                                                                    listen:
                                                                        false)
                                                                .darkTheme)
                                                        ? Theme.of(context)
                                                            .primaryColor
                                                        : const Color(
                                                            0xFFFFFFFF),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            const SizedBox(height: Dimensions.paddingSizeSmall),
            if (widget.product!.choiceOptions == null ||
                widget.product!.choiceOptions!.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: Dimensions.homePagePadding),
                child: Row(
                  children: [
                    Text(
                      getTranslated('quantity', context)!,
                      style: textMedium.copyWith(
                        fontSize: Dimensions.fontSizeLarge,
                        color: Theme.of(context).textTheme.bodyLarge?.color,
                      ),
                    ),
                    const SizedBox(width: Dimensions.paddingSizeSmall),
                    QuantityButton(
                      isIncrement: false,
                      quantity: productDetailsController.quantity,
                      stock: stock,
                      minimumOrderQuantity: widget.product!.minimumOrderQty,
                      digitalProduct: widget.product!.productType == "digital",
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: Dimensions.paddingSizeSmall),
                      child: Text(
                        (productDetailsController.quantity ?? 1).toString(),
                        style: textMedium.copyWith(
                            fontSize: Dimensions.fontSizeLarge),
                      ),
                    ),
                    QuantityButton(
                      isIncrement: true,
                      quantity: productDetailsController.quantity,
                      stock: stock,
                      minimumOrderQuantity: widget.product!.minimumOrderQty,
                      digitalProduct: widget.product!.productType == "digital",
                    ),
                  ],
                ),
              ),
            const SizedBox(height: Dimensions.paddingSizeSmall),
            Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: Dimensions.homePagePadding),
              child: MinOrderQuantityWidget(
                  minOrderQty: widget.product?.minimumOrderQty),
            ),
          ],
        );
      },
    );
  }
}

class QuantityButton extends StatelessWidget {
  final bool isIncrement;
  final int? quantity;
  final bool isCartWidget;
  final int? stock;
  final int? minimumOrderQuantity;
  final bool digitalProduct;
  final int? multiVariationIndex;

  const QuantityButton({
    super.key,
    required this.isIncrement,
    required this.quantity,
    required this.stock,
    this.isCartWidget = false,
    required this.minimumOrderQuantity,
    required this.digitalProduct,
    this.multiVariationIndex,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        final controller =
            Provider.of<ProductDetailsController>(context, listen: false);
        if (multiVariationIndex != null) {
          if (isIncrement) {
            if (quantity! < stock! || digitalProduct) {
              controller.addMultiVariationQuantity(
                  multiVariationIndex!, stock!);
            }
          } else {
            if (quantity! > 0) {
              controller.subtractMultiVariationQuantity(
                  multiVariationIndex!, 0);
            }
          }
        } else {
          if (!isIncrement && quantity! > 1) {
            if (quantity! > minimumOrderQuantity!) {
              controller.setQuantity(quantity! - 1);
            }
          } else if (isIncrement && quantity! >= stock! && !digitalProduct) {
          } else if (isIncrement && quantity! < stock! || digitalProduct) {
            controller.setQuantity(quantity! + 1);
          }
        }
      },
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          border: Border.all(width: 1, color: Theme.of(context).primaryColor),
        ),
        child: Icon(
          isIncrement ? Icons.add : Icons.remove,
          color: Theme.of(context).textTheme.bodyMedium?.color,
          size: 20,
        ),
      ),
    );
  }
}
