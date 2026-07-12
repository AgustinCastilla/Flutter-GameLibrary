
//import 'package:collection/collection.dart';

import 'package:flutter/material.dart';

const List<Color> colors = [
  Color.fromRGBO(255, 111, 0, 1),
  Color.fromRGBO(255, 143, 0, 1),
  Color.fromRGBO(255, 160, 0, 1),
  Color.fromRGBO(255, 179, 0, 1),
  Color.fromRGBO(255, 193, 7, 1),
  Color.fromRGBO(255, 202, 40, 1),
  Color.fromRGBO(255, 213, 79, 1),
  Color.fromRGBO(255, 224, 130, 1),

  Color.fromRGBO(13, 71, 161, 1),
  Color.fromRGBO(21, 101, 192, 1),
  Color.fromRGBO(25, 118, 210, 1),
  Color.fromRGBO(30, 136, 229, 1),
  Color.fromRGBO(33, 150, 243, 1),
  Color.fromRGBO(66, 165, 245, 1),
  Color.fromRGBO(100, 181, 246, 1),
  Color.fromRGBO(144, 202, 249, 1),

  Color.fromRGBO(38, 50, 56, 1),
  Color.fromRGBO(55, 71, 79, 1),
  Color.fromRGBO(69, 90, 100, 1),
  Color.fromRGBO(84, 110, 122, 1),
  Color.fromRGBO(96, 125, 139, 1),
  Color.fromRGBO(120, 144, 156, 1),
  Color.fromRGBO(144, 164, 174, 1),
  Color.fromRGBO(176, 190, 197, 1),

  Color.fromRGBO(62, 39, 35, 1),
  Color.fromRGBO(78, 52, 46, 1),
  Color.fromRGBO(93, 64, 55, 1),
  Color.fromRGBO(109, 76, 65, 1),
  Color.fromRGBO(121, 85, 72, 1),
  Color.fromRGBO(141, 110, 99, 1),
  Color.fromRGBO(161, 136, 127, 1),
  Color.fromRGBO(188, 170, 164, 1),

  Color.fromRGBO(0, 96, 100, 1),
  Color.fromRGBO(0, 131, 143, 1),
  Color.fromRGBO(0, 151, 167, 1),
  Color.fromRGBO(0, 172, 193, 1),
  Color.fromRGBO(0, 188, 212, 1),
  Color.fromRGBO(38, 198, 218, 1),
  Color.fromRGBO(77, 208, 225, 1),
  Color.fromRGBO(128, 222, 234, 1),

  Color.fromRGBO(191, 54, 12, 1),
  Color.fromRGBO(216, 67, 21, 1),
  Color.fromRGBO(230, 74, 25, 1),
  Color.fromRGBO(244, 81, 30, 1),
  Color.fromRGBO(255, 87, 34, 1),
  Color.fromRGBO(255, 112, 67, 1),
  Color.fromRGBO(255, 138, 101, 1),
  Color.fromRGBO(255, 171, 145, 1),

  Color.fromRGBO(49, 27, 146, 1),
  Color.fromRGBO(69, 39, 160, 1),
  Color.fromRGBO(81, 45, 168, 1),
  Color.fromRGBO(94, 53, 177, 1),
  Color.fromRGBO(103, 58, 183, 1),
  Color.fromRGBO(126, 87, 194, 1),
  Color.fromRGBO(149, 117, 205, 1),
  Color.fromRGBO(179, 157, 219, 1),

  Color.fromRGBO(27, 94, 32, 1),
  Color.fromRGBO(46, 125, 50, 1),
  Color.fromRGBO(56, 142, 60, 1),
  Color.fromRGBO(67, 160, 71, 1),
  Color.fromRGBO(76, 175, 80, 1),
  Color.fromRGBO(102, 187, 106, 1),
  Color.fromRGBO(129, 199, 132, 1),
  Color.fromRGBO(165, 214, 167, 1),

  Color.fromRGBO(33, 33, 33, 1),
  Color.fromRGBO(66, 66, 66, 1),
  Color.fromRGBO(97, 97, 97, 1),
  Color.fromRGBO(117, 117, 117, 1),
  Color.fromRGBO(158, 158, 158, 1),
  Color.fromRGBO(189, 189, 189, 1),
  Color.fromRGBO(224, 224, 224, 1),
  Color.fromRGBO(238, 238, 238, 1),

  Color.fromRGBO(26, 35, 126, 1),
  Color.fromRGBO(40, 53, 147, 1),
  Color.fromRGBO(48, 63, 159, 1),
  Color.fromRGBO(57, 73, 171, 1),
  Color.fromRGBO(63, 81, 181, 1),
  Color.fromRGBO(92, 107, 192, 1),
  Color.fromRGBO(121, 134, 203, 1),
  Color.fromRGBO(159, 168, 218, 1),

  Color.fromRGBO(1, 87, 155, 1),
  Color.fromRGBO(2, 119, 189, 1),
  Color.fromRGBO(2, 136, 209, 1),
  Color.fromRGBO(3, 155, 229, 1),
  Color.fromRGBO(3, 169, 244, 1),
  Color.fromRGBO(41, 182, 246, 1),
  Color.fromRGBO(79, 195, 247, 1),
  Color.fromRGBO(129, 212, 250, 1),

  Color.fromRGBO(51, 105, 30, 1),
  Color.fromRGBO(85, 139, 47, 1),
  Color.fromRGBO(104, 159, 56, 1),
  Color.fromRGBO(124, 179, 66, 1),
  Color.fromRGBO(139, 195, 74, 1),
  Color.fromRGBO(156, 204, 101, 1),
  Color.fromRGBO(174, 213, 129, 1),
  Color.fromRGBO(197, 225, 165, 1),

  Color.fromRGBO(130, 119, 23, 1),
  Color.fromRGBO(158, 157, 36, 1),
  Color.fromRGBO(175, 180, 43, 1),
  Color.fromRGBO(192, 202, 51, 1),
  Color.fromRGBO(205, 220, 57, 1),
  Color.fromRGBO(212, 225, 87, 1),
  Color.fromRGBO(220, 231, 117, 1),
  Color.fromRGBO(230, 238, 156, 1),

  Color.fromRGBO(230, 81, 0, 1),
  Color.fromRGBO(239, 108, 0, 1),
  Color.fromRGBO(245, 124, 0, 1),
  Color.fromRGBO(251, 140, 0, 1),
  Color.fromRGBO(255, 152, 0, 1),
  Color.fromRGBO(255, 167, 38, 1),
  Color.fromRGBO(255, 183, 77, 1),
  Color.fromRGBO(255, 204, 128, 1),

  Color.fromRGBO(136, 14, 79, 1),
  Color.fromRGBO(173, 20, 87, 1),
  Color.fromRGBO(194, 24, 91, 1),
  Color.fromRGBO(216, 27, 96, 1),
  Color.fromRGBO(233, 30, 99, 1),
  Color.fromRGBO(236, 64, 122, 1),
  Color.fromRGBO(240, 98, 146, 1),
  Color.fromRGBO(244, 143, 177, 1),

  Color.fromRGBO(74, 20, 140, 1),
  Color.fromRGBO(106, 27, 154, 1),
  Color.fromRGBO(123, 31, 162, 1),
  Color.fromRGBO(142, 36, 170, 1),
  Color.fromRGBO(156, 39, 176, 1),
  Color.fromRGBO(171, 71, 188, 1),
  Color.fromRGBO(186, 104, 200, 1),
  Color.fromRGBO(206, 147, 216, 1),

  Color.fromRGBO(183, 28, 28, 1),
  Color.fromRGBO(198, 40, 40, 1),
  Color.fromRGBO(211, 47, 47, 1),
  Color.fromRGBO(229, 57, 53, 1),
  Color.fromRGBO(244, 67, 54, 1),
  Color.fromRGBO(239, 83, 80, 1),
  Color.fromRGBO(229, 115, 115, 1),
  Color.fromRGBO(239, 154, 154, 1),

  Color.fromRGBO(0, 77, 64, 1),
  Color.fromRGBO(0, 105, 92, 1),
  Color.fromRGBO(0, 121, 107, 1),
  Color.fromRGBO(0, 137, 123, 1),
  Color.fromRGBO(0, 150, 136, 1),
  Color.fromRGBO(38, 166, 154, 1),
  Color.fromRGBO(77, 182, 172, 1),
  Color.fromRGBO(128, 203, 196, 1),
  
  Color.fromRGBO(245, 127, 23, 1),
  Color.fromRGBO(249, 168, 37, 1),
  Color.fromRGBO(251, 192, 45, 1),
  Color.fromRGBO(253, 216, 53, 1),
  Color.fromRGBO(255, 235, 59, 1),
  Color.fromRGBO(255, 238, 88, 1),
  Color.fromRGBO(255, 241, 118, 1),
  Color.fromRGBO(255, 245, 157, 1),
];

final LocalConfig defaultLocalConfig = LocalConfig(
  colorIndex: 8,
  darkMode: true,
  listPaging: 10,
);

class LocalConfig {

  int colorIndex;
  bool darkMode;
  int listPaging;

  LocalConfig({
    required this.colorIndex,
    required this.darkMode,
    required this.listPaging,
  });

  LocalConfig copyWith({
    int? colorIndex,
    bool? darkMode,
    int? listPaging,
  }) {
    return LocalConfig(
      colorIndex: colorIndex ?? this.colorIndex,
      darkMode: darkMode ?? this.darkMode,
      listPaging: listPaging ?? this.listPaging,
    );
  }

  ThemeData getThemeData() {
    return ThemeData(
      brightness: darkMode ? Brightness.dark : Brightness.light,
      colorSchemeSeed: colors[colorIndex],
    );
  }

}