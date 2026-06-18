import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class AppShimmer extends StatelessWidget {

  final double height;
  final double width;
  final BorderRadius? borderRadius;
  final EdgeInsets? margin;

  final Color? baseColor;
  final Color? highlightColor;

  const AppShimmer({

    super.key,

    this.height = 100,

    this.width = double.infinity,

    this.borderRadius,

    this.margin,

    this.baseColor,

    this.highlightColor,
  });

  @override
  Widget build(BuildContext context) {

    final isDark =
        Theme.of(context).brightness ==
            Brightness.dark;

    final shimmerBaseColor =

        baseColor ??

            (isDark

                ? Colors.grey.shade800

                : Colors.grey.shade300);

    final shimmerHighlightColor =

        highlightColor ??

            (isDark

                ? Colors.grey.shade700

                : Colors.grey.shade100);

    final boxColor =

    isDark

        ? Colors.grey.shade900

        : Colors.white;

    return Container(

      margin: margin,

      child: Shimmer.fromColors(

        baseColor: shimmerBaseColor,

        highlightColor:
        shimmerHighlightColor,

        child: Container(

          height: height,

          width: width,

          decoration: BoxDecoration(

            color: boxColor,

            borderRadius:

            borderRadius ??

                BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }
}

class AppShimmerList extends StatelessWidget {

  final int itemCount;

  final double height;

  final double width;

  final Axis scrollDirection;

  final Color? baseColor;
  final Color? highlightColor;

  const AppShimmerList({

    super.key,

    required this.itemCount,

    required this.height,

    this.width = double.infinity,

    this.scrollDirection = Axis.vertical,

    this.baseColor,
    this.highlightColor,
  });

  @override
  Widget build(BuildContext context) {



    return ListView.builder(

      shrinkWrap: true,

      scrollDirection: scrollDirection,

      physics:
      const NeverScrollableScrollPhysics(),

      itemCount: itemCount,

      itemBuilder: (_, index) {

        return AppShimmer(

          height: height,

          width: width,

          margin: const EdgeInsets.only(
            bottom: 15,
            right: 15,
          ),

          baseColor: baseColor,

          highlightColor:
          highlightColor,
        );

      },
    );
  }
}