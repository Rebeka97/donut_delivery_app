import 'package:donut_repository/donut_repository.dart';
import 'package:donuts_app/components/donut/donut_card.dart';
import 'package:donuts_app/core/constants/app_assets.dart';
import 'package:donuts_app/core/constants/app_dimens.dart';
import 'package:donuts_app/core/constants/app_fonts.dart';
import 'package:donuts_app/core/constants/app_strings.dart';
import 'package:donuts_app/screens/auth/blocs/sing_in_bloc/sign_in_bloc.dart';
import 'package:donuts_app/screens/home/blocs/bloc/get_donut_bloc.dart';
import 'package:donuts_app/screens/home/views/details_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final surface = Theme.of(context).colorScheme.surface;

    return Scaffold(
      backgroundColor: surface,
      appBar: AppBar(
        backgroundColor: surface,
        title: Row(
          children: [
            Image.asset(AppAssets.logo, scale: AppDimens.logoScale),
            const SizedBox(width: AppDimens.spaceS),
            const Text(
              AppStrings.brandName,
              style: TextStyle(
                fontFamily: AppFonts.poiretOne,
                fontWeight: FontWeight.w900,
                fontSize: 30,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(CupertinoIcons.cart)),
          IconButton(
            onPressed: () => context.read<SignInBloc>().add(SignOutRequired()),
            icon: const Icon(CupertinoIcons.arrow_right_to_line),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppDimens.spaceL),
        child: BlocBuilder<GetDonutBloc, GetDonutState>(
          builder: (context, state) => switch (state) {
            GetDonutSuccess() => _DonutGrid(donuts: state.donuts),
            GetDonutFailure() => Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Text(state.message, textAlign: TextAlign.center),
              ),
            ),
            GetDonutLoading() => const Center(
              child: CircularProgressIndicator(),
            ),
            _ => const Center(child: Text(AppStrings.genericError)),
          },
        ),
      ),
    );
  }
}

class _DonutGrid extends StatelessWidget {
  final List<Donut> donuts;

  const _DonutGrid({required this.donuts});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final columns = width >= 1100
            ? 4
            : width >= 760
            ? 3
            : width >= 500
            ? 2
            : 1;
        final cardWidth =
            (width - AppDimens.gridSpacing * (columns - 1)) / columns;
        final nameFontSize = (cardWidth * 0.075)
            .clamp(17.0, 26.0)
            .toDouble();
        final descriptionFontSize = (cardWidth * 0.039)
            .clamp(10.0, 14.0)
            .toDouble();
        final textWidth = cardWidth - AppDimens.spaceM * 2;
        final textDirection = Directionality.of(context);
        final textScaler = MediaQuery.textScalerOf(context);
        final pictureHeight = (cardWidth * 0.68)
            .clamp(150.0, 230.0)
            .toDouble();

        double measureText(String text, TextStyle style, {int? maxLines}) {
          final painter = TextPainter(
            text: TextSpan(text: text, style: style),
            textDirection: textDirection,
            textScaler: textScaler,
            maxLines: maxLines,
            ellipsis: maxLines == null ? null : '\u2026',
          )..layout(maxWidth: textWidth);
          return painter.height;
        }

        var cardHeight = 1.0;
        for (final donut in donuts) {
          final nameHeight = measureText(
            donut.name,
            TextStyle(
              fontFamily: AppFonts.poiretOne,
              fontSize: nameFontSize,
              fontWeight: FontWeight.bold,
            ),
            maxLines: 2,
          );
          final descriptionHeight = measureText(
            donut.description,
            TextStyle(
              fontFamily: AppFonts.roboto,
              fontSize: descriptionFontSize,
              fontWeight: FontWeight.w300,
            ),
          );
          final contentHeight =
              pictureHeight +
              28 +
              AppDimens.spaceM +
              nameHeight +
              5 +
              descriptionHeight +
              AppDimens.spaceS +
              AppDimens.addButtonSize +
              AppDimens.spaceM +
              AppDimens.spaceHuge;
          if (contentHeight > cardHeight) cardHeight = contentHeight;
        }

        return GridView.builder(
          padding: const EdgeInsets.only(bottom: AppDimens.spaceS),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            crossAxisSpacing: AppDimens.gridSpacing,
            mainAxisSpacing: AppDimens.gridSpacing,
            mainAxisExtent: cardHeight,
          ),
          itemCount: donuts.length,
          itemBuilder: (context, index) {
            final donut = donuts[index];
            return DonutCard(
              donut: donut,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DetailsScreen(donut: donut),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
