import 'package:com_uikit/popup_menu/src/menu_layout.dart';
import 'package:flutter/material.dart';

import 'popup_menu.dart';

/// list menu layout
class ListMenuLayout implements MenuLayout {
  final MenuConfig config;
  final List<MenuItemProvider> items;
  final VoidCallback onDismiss;
  final BuildContext context;
  final MenuClickCallback? onClickMenu;

  ListMenuLayout({
    required this.config,
    required this.items,
    required this.onDismiss,
    required this.context,
    this.onClickMenu,
  });

  @override
  Widget build() {
    return SizedBox(
      width: width,
      height: height,
      child: Column(
        children: <Widget>[
          ClipRRect(
              borderRadius: BorderRadius.circular(10.0),
              child: Container(
                width: width,
                height: height,
                // margin: EdgeInsets.only(top: 4, left: 4, right: 4),
                decoration: BoxDecoration(
                    color: config.backgroundColor,
                    borderRadius: BorderRadius.circular(10.0)),
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  itemCount: items.length,
                  itemBuilder: (BuildContext context, int index) {
                    // return items[index].build(context, onClickMenu);
                    final item = items[index];
                    if (config.animationController == null) {
                      return _item(item);
                    }
                    final int count = items.length;
                    final Animation<double> animation =
                        Tween<double>(begin: 0.0, end: 1.0).animate(
                            CurvedAnimation(
                                parent: config.animationController!,
                                curve: Interval((1 / count) * index, 1.0,
                                    curve: Curves.fastOutSlowIn)));
                    config.animationController!.forward();

                    return AnimatedBuilder(
                        animation: config.animationController!,
                        builder: (BuildContext context, Widget? child) {
                          return FadeTransition(
                              opacity: animation,
                              child: Transform(
                                  transform: Matrix4.translationValues(
                                      0.0, 50 * (1.0 - animation.value), 0.0),
                                  child: _item(item)));
                        });
                  },
                ),
              )),
        ],
      ),
    );
  }

  _item(MenuItemProvider item) {
    return GestureDetector(
      onTap: () {
        onDismiss();
        onClickMenu?.call(item);
      },
      behavior: HitTestBehavior.translucent,
      child: Container(
        decoration: BoxDecoration(
            color: config.itemColor,
            borderRadius: BorderRadius.circular(config.itemRadius)),
        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        height: config.itemHeight - 12,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              margin: const EdgeInsets.only(left: 10),
              child: item.menuImage,
            ),
            Container(
              alignment: Alignment.centerLeft,
              margin: const EdgeInsets.only(left: 10),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.menuTitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: item.menuTextStyle,
                    textAlign: item.menuTextAlign,
                  ),
                  if (item.subMenuTitle != null) item.subMenuTitle!,
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  @override
  double get height => config.itemHeight * items.length;

  @override
  double get width => config.itemWidth;
}
