import 'package:flutter/material.dart';
import 'dart:math' as math;

class AvatarWithName extends StatelessWidget {
  const AvatarWithName({
    Key? key,
    required this.radius,
    required this.name,
    required this.fontsize,
    this.random = false,
    this.count,
    this.color,
    this.img,
  }) : super(key: key);

  final double radius;
  final String name;
  final double fontsize;
  final bool random;
  final int? count;
  final String? img;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    // check image is available or not.
    return img == null || img?.isEmpty == true
        ? NoImage(
            radius: radius,
            name: name,
            count: count,
            fontsize: fontsize,
            random: random,
            color: color,
          )
        : WithImage(
            radius: radius,
            img: img!,
            color: color,
          );
  }
}

// if image available
class WithImage extends StatelessWidget {
  const WithImage(
      {Key? key, required this.radius, required this.img, this.color})
      : super(key: key);

  final double radius;
  final String img;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    // thrown into the circle avatar class.
    return CircleAvatar(
      radius: radius,
      // use background image
      backgroundImage: NetworkImage(img),
      // set background color transparent
      backgroundColor: color ?? Colors.transparent,
    );
  }
}

class NoImage extends StatelessWidget {
  const NoImage({
    Key? key,
    required this.radius,
    required this.name,
    required this.count,
    required this.fontsize,
    required this.random,
    required this.color,
  }) : super(key: key);

  final double radius;
  final String name;
  final int? count;
  final double fontsize;
  final bool random;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    // thrown into the circle avatar class.
    return CircleAvatar(
      radius: radius,
      // set background color
      // default color, random, and fixed color
      // default color if name is empty
      // random color to make the background color change every time the page is refreshed
      backgroundColor: random == true
          ? Color((math.Random().nextDouble() * 0xFFFFFF).toInt())
              .withOpacity(1.0)
          : color,
      foregroundColor: Colors.white,
      child: Text(
        name == ''
            ? ''
            : InitialName.parseName(name, count)
                .toUpperCase(), // get initial name and set to UpperCase to all letter
        style: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: fontsize,
          letterSpacing: 1.4,
        ),
      ),
    );
  }
}

class InitialName {
  // @string name
  // @int letterLimit (optional) to limit the number of letters that appear
  static String parseName(String name, int? letterLimit) {
    // separate each word
    var parts = name.trim().split(' ');
    var initial = '';

    // check length
    if (parts.length > 1) {
      // check max limit
      if (letterLimit != null) {
        for (var i = parts.length - 1; i >= parts.length - letterLimit; i--) {
          // combine the first letters of each word
          initial += parts[i][0];
        }
      } else {
        // this default, if word > 1
        initial = parts[0][0] + parts[1][0];
      }
    } else {
      // this default, if word <=1
      initial = parts[0][0];
    }
    return initial;
  }
}
