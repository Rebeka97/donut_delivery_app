import 'package:donut_repository/donut_repository.dart';
import 'package:donuts_app/components/donut/donut_macros.dart';
import 'package:donuts_app/components/donut/donut_price.dart';
import 'package:donuts_app/components/primary_button.dart';
import 'package:donuts_app/core/constants/app_colors.dart';
import 'package:donuts_app/core/constants/app_dimens.dart';
import 'package:donuts_app/core/constants/app_fonts.dart';
import 'package:donuts_app/core/constants/app_assets.dart';
import 'package:donuts_app/core/constants/app_strings.dart';
import 'package:flutter/material.dart';

class DetailsScreen extends StatelessWidget {
  final Donut donut;

  const DetailsScreen({super.key, required this.donut});

  static const List<BoxShadow> _shadow = [
    BoxShadow(color: AppColors.shadow, offset: Offset(3, 3), blurRadius: 5),
  ];

  @override
  Widget build(BuildContext context) {
    final surface = Theme.of(context).colorScheme.surface;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: surface,
      appBar: AppBar(backgroundColor: surface),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 800;
          final contentWidth = constraints.maxWidth > 1000
              ? 1000.0
              : constraints.maxWidth;
          final horizontalPadding = screenWidth < 600
              ? AppDimens.spaceM
              : AppDimens.pagePadding;

          final picture = Container(
            height: isWide ? 420 : 300,
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppColors.cardBackground,
              borderRadius: BorderRadius.circular(AppDimens.radiusLarge),
              boxShadow: _shadow,
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(AppDimens.radiusLarge),
              child: AppAssets.donutPicture(donut.picture) == null
                  ? Image.network(
                      donut.picture,
                      fit: BoxFit.contain,
                      webHtmlElementStrategy: WebHtmlElementStrategy.prefer,
                    )
                  : Image.asset(
                      AppAssets.donutPicture(donut.picture)!,
                      fit: BoxFit.contain,
                    ),
            ),
          );

          final details = Container(
            padding: const EdgeInsets.all(AppDimens.pagePadding),
            decoration: BoxDecoration(
              color: AppColors.cardBackground,
              borderRadius: BorderRadius.circular(AppDimens.radiusLarge),
              boxShadow: _shadow,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      flex: 2,
                      child: Text(
                        donut.name,
                        style: const TextStyle(
                          fontFamily: AppFonts.poiretOne,
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Expanded(
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: DonutPrice(
                          price: donut.price,
                          discount: donut.discount,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppDimens.spaceM),
                DonutMacros(macros: donut.macros),
                const SizedBox(height: AppDimens.spaceHuge),
                SizedBox(
                  height: AppDimens.detailsButtonHeight,
                  child: PrimaryButton(
                    label: AppStrings.buyNow,
                    onPressed: () {},
                    radius: AppDimens.radiusButton,
                    fontSize: 20,
                    backgroundColor: AppColors.pink,
                  ),
                ),
              ],
            ),
          );

          return SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: horizontalPadding,
              vertical: AppDimens.pagePadding,
            ),
            child: Center(
              child: SizedBox(
                width: contentWidth,
                child: isWide
                    ? Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(flex: 5, child: picture),
                          const SizedBox(width: AppDimens.spaceXxl),
                          Expanded(flex: 5, child: details),
                        ],
                      )
                    : Column(
                        children: [
                          picture,
                          const SizedBox(height: AppDimens.spaceXxl),
                          details,
                        ],
                      ),
              ),
            ),
          );
        },
      ),
    );
  }
}
