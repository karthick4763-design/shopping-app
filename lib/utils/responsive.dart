import 'package:flutter/material.dart';

class Responsive {

  static double h(BuildContext context) =>
      MediaQuery.of(context).size.height;

  static double w(BuildContext context) =>
      MediaQuery.of(context).size.width;

  static double title(BuildContext context) =>
      (w(context) * 0.06).clamp(20.0, 28.0);

  static double heading(BuildContext context) =>
      (w(context) * 0.05).clamp(18.0, 24.0);

  static double body(BuildContext context) =>
      (w(context) * 0.04).clamp(14.0, 18.0);

  static double icon(BuildContext context) =>
      (w(context) * 0.06).clamp(20.0, 32.0);

  static double smallSpace(BuildContext context) =>
      h(context) * 0.01;

  static double mediumSpace(BuildContext context) =>
      h(context) * 0.02;

  static double largeSpace(BuildContext context) =>
      h(context) * 0.04;
}