import 'package:com_uikit/popup_menu/src/popup_menu.dart';
import 'package:flutter/material.dart';

/// 菜单配置
class MenuConfig {
  /// 菜单类型
  final MenuType type;

  /// 菜单的宽度
  final double itemWidth;

  /// 菜单项的高度
  final double itemHeight;

  /// 箭头的高度
  final double arrowHeight;

  /// 格子类型菜单最大列数
  final int maxColumn;

  final double itemRadius;

  /// 背景色
  final Color backgroundColor;

  final Color itemColor;

  /// 点击的高亮色
  final Color highlightColor;

  /// 分隔线的颜色
  final Color lineColor;

  final AnimationController? animationController;

  const MenuConfig({
    this.type = MenuType.grid,
    this.itemWidth = 72.0,
    this.itemHeight = 65.0,
    this.arrowHeight = 10.0,
    this.itemRadius = 10.0,
    this.maxColumn = 4,
    this.backgroundColor = const Color(0xff232323),
    this.itemColor = const Color(0xff232323),
    this.highlightColor = const Color(0xff353535),
    this.lineColor = const Color(0x55000000),
    this.animationController,
  });

  factory MenuConfig.forList(
      {double itemWidth = 120.0,
      double itemHeight = 40.0,
      double arrowHeight = 10.0,
      double itemRadius = 10.0,
      Color backgroundColor = Colors.white,
      Color itemColor = Colors.white,
      Color highlightColor = const Color(0xff353535),
      Color lineColor = const Color(0x55000000),
      final AnimationController? animationController}) {
    return MenuConfig(
        type: MenuType.list,
        itemWidth: itemWidth,
        itemHeight: itemHeight,
        itemRadius: itemRadius,
        arrowHeight: arrowHeight,
        backgroundColor: backgroundColor,
        itemColor: itemColor,
        highlightColor: highlightColor,
        lineColor: lineColor,
        animationController: animationController);
  }
}
