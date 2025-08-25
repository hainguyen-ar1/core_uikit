import 'dart:io';

import 'package:com_uikit/uikit.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

class GridPhotoGallery extends StatelessWidget {
  final List<String> images;
  const GridPhotoGallery({super.key, required this.images});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
        height: 200.w,
        child: GridView.custom(
          shrinkWrap: false,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: SliverQuiltedGridDelegate(
            crossAxisCount: 4,
            mainAxisSpacing: 4,
            crossAxisSpacing: 4,
            repeatPattern: QuiltedGridRepeatPattern.inverted,
            pattern: getPattern(),
          ),
          childrenDelegate: SliverChildBuilderDelegate(
              (context, index) => Stack(
                    fit: StackFit.expand,
                    alignment: Alignment.center,
                    children: [
                      if (index == 3)
                        Center(
                            child: Text(
                          '${images.length}+',
                          style: ThemeProvider.instance.textStyleMed18,
                        )),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(5.r),
                        child: Opacity(
                          opacity: index == 3 ? 0.5 : 1,
                          child: Image.file(
                            File(images[index]),
                            // height: 60.w,
                            // width: 60.w,
                            fit: BoxFit.cover,
                          ),
                        ),
                      )
                    ],
                  ),
              childCount: images.length),
        ));
  }

  List<QuiltedGridTile> getPattern() {
    switch (images.length) {
      case 1:
        return [
          const QuiltedGridTile(4, 4),
        ];

      case 2:
        return [
          const QuiltedGridTile(2, 2),
          const QuiltedGridTile(2, 2),
        ];

      case 3:
        return [
          const QuiltedGridTile(2, 2),
          const QuiltedGridTile(1, 2),
          const QuiltedGridTile(1, 2),
        ];

      default:
        return [
          const QuiltedGridTile(2, 2),
          const QuiltedGridTile(1, 2),
          const QuiltedGridTile(1, 1),
          const QuiltedGridTile(1, 1),
        ];
    }
  }
}
