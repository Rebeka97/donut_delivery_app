import 'package:donut_repository/donut_repository.dart';
import 'package:donuts_app/components/donut/donut_chip.dart';
import 'package:donuts_app/components/donut/donut_description_dialog.dart';
import 'package:donuts_app/components/donut/donut_price.dart';
import 'package:donuts_app/core/constants/app_colors.dart';
import 'package:donuts_app/core/constants/app_assets.dart';
import 'package:donuts_app/core/constants/app_dimens.dart';
import 'package:donuts_app/core/constants/app_fonts.dart';
import 'package:donuts_app/core/constants/app_strings.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class DonutCard extends StatelessWidget {
  final Donut donut;
  final VoidCallback onTap;
  final VoidCallback? onAdd;

  const DonutCard({
    super.key,
    required this.donut,
    required this.onTap,
    this.onAdd,
  });

  static const EdgeInsets _horizontalPadding = EdgeInsets.symmetric(
    horizontal: AppDimens.spaceM,
  );

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(AppDimens.radiusCard);

    return LayoutBuilder(
      builder: (context, constraints) {
        final cardWidth = constraints.maxWidth;
        final pictureHeight = (cardWidth * 0.68).clamp(150.0, 230.0);
        final nameSize = cardWidth >= 280
            ? 24.0
            : cardWidth >= 220
            ? 20.0
            : 17.0;
        final descriptionSize = cardWidth >= 280
            ? 12.5
            : cardWidth >= 220
            ? 11.5
            : 10.0;
        final descriptionLines = cardWidth >= 280 ? 4 : 3;

        return Material(
          elevation: AppDimens.elevation,
          color: AppColors.cardBackground,
          shape: RoundedRectangleBorder(borderRadius: borderRadius),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            borderRadius: borderRadius,
            onTap: onTap,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _Picture(url: donut.picture, height: pictureHeight),
                Padding(
                  padding: _horizontalPadding,
                  child: Row(
                    children: [
                      DonutChip(
                        label: donut.isFilled
                            ? AppStrings.filled
                            : AppStrings.notFilled,
                        active: donut.isFilled,
                        activeColor: AppColors.pink,
                      ),
                      const SizedBox(width: AppDimens.spaceS),
                      DonutChip(
                        label: donut.isGlazed
                            ? AppStrings.glazed
                            : AppStrings.notGlazed,
                        active: donut.isGlazed,
                        activeColor: AppColors.blue,
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppDimens.spaceM),
                Padding(
                  padding: _horizontalPadding,
                  child: Text(
                    donut.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: nameSize,
                      fontFamily: AppFonts.poiretOne,
                    ),
                  ),
                ),
                InkWell(
                  onTap: () => showDonutDescriptionDialog(context, donut),
                  child: Padding(
                    padding: _horizontalPadding,
                    child: Text(
                      donut.description,
                      maxLines: descriptionLines,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontWeight: FontWeight.w300,
                        fontSize: descriptionSize,
                        fontFamily: AppFonts.roboto,
                        color: AppColors.mutedText,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: AppDimens.spaceS),
                Padding(
                  padding: EdgeInsets.only(
                    left: AppDimens.spaceM,
                    right: AppDimens.spaceM,
                    bottom: AppDimens.spaceM,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.centerLeft,
                          child: DonutPrice(
                            price: donut.price,
                            discount: donut.discount,
                            fontFamily: AppFonts.roboto,
                            direction: Axis.horizontal,
                            alignment: CrossAxisAlignment.center,
                          ),
                        ),
                      ),
                      _AddButton(onPressed: onAdd ?? () {}),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _Picture extends StatelessWidget {
  final String url;
  final double height;

  const _Picture({required this.url, required this.height});

  @override
  Widget build(BuildContext context) {
    final asset = AppAssets.donutPicture(url);

    final image = asset == null
        ? Image.network(
            url,
            fit: BoxFit.contain,
            webHtmlElementStrategy: WebHtmlElementStrategy.prefer,
          )
        : Image.asset(asset, fit: BoxFit.contain);

    return SizedBox(
      width: double.infinity,
      height: height,
      child: ClipRRect(
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppDimens.radiusCard),
        ),
        child: Padding(
          padding: const EdgeInsets.all(AppDimens.spaceS),
          child: Transform.scale(scale: 1.25, child: image),
        ),
      ),
    );
  }
}

class _AddButton extends StatelessWidget {
  final VoidCallback onPressed;

  const _AddButton({required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return IconButton.filled(
      onPressed: onPressed,
      padding: EdgeInsets.zero,
      constraints: BoxConstraints.tight(
        const Size.square(AppDimens.addButtonSize),
      ),
      iconSize: AppDimens.addButtonIconSize,
      style: IconButton.styleFrom(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        shape: const CircleBorder(),
      ),
      icon: const Icon(CupertinoIcons.add),
    );
  }
}
