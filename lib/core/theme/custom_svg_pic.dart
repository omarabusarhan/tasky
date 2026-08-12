import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CustomSvgPic extends StatelessWidget {
  const CustomSvgPic({
    super.key,
    required this.path,

    this.withColorFiltter = true,
     this.height,
     this.width,
  });

  const CustomSvgPic.withoutColor({super.key, required this.path,
  this.height
    ,this.width
  })
    : withColorFiltter = false;
  final String path;
  final double? height;
  final double? width;

  final bool withColorFiltter;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      path,
      height: height,
      width: width,

      colorFilter: withColorFiltter
          ? ColorFilter.mode(
              Theme.of(context).colorScheme.secondary,
              BlendMode.srcIn,
            )
          : null,
    );
  }
}
