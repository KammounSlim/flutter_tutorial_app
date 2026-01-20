import 'package:first_app/data/classes/route_names.dart';
import 'package:flutter/material.dart';

class KConstants {
  static const String themeModeKey = 'themeModeKey';
}

class WidgetTreePages {
  static const List<String> pages = [RouteNames.home, RouteNames.profile];
}

class KValue {
  static const String basicLayout = "Basic Layout";
  static const String cleanUI = "Clean UI";
  static const String fixBugs = "Fix Bugs";
  static const String keyConcepts = "Key Concepts";
}


class KTextStyle {
  static const TextStyle titleTealText = TextStyle(
    fontSize: 18.0,
    fontWeight: FontWeight.bold,
    color: Colors.teal,
  );

  static const TextStyle descriptionText = TextStyle(
    fontSize: 16.0,
  );
}
