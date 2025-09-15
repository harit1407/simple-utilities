import 'package:flutter/widgets.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

/// Central place to reference icons used across apps.
/// Primary set: Phosphor (regular). Swap mappings here without touching apps.
class AppIcons {
  // Navigation / actions
  static const IconData settings = PhosphorIconsRegular.gearSix;
  static const IconData swap = PhosphorIconsRegular.arrowsLeftRight;

  // Domain glyphs
  static const IconData droplet = PhosphorIconsRegular.drop;
  static const IconData footprint = PhosphorIconsRegular.footprints;
  static const IconData cloud = PhosphorIconsRegular.cloud;
  static const IconData sun = PhosphorIconsRegular.sun;
  static const IconData leaf = PhosphorIconsRegular.leaf;

  // States
  static const IconData error = PhosphorIconsRegular.warningCircle;
  static const IconData info = PhosphorIconsRegular.info;
}
