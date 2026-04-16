import 'package:flutter/material.dart';

class CardDataModel {
  final String title;
  final String subtitle;
  final IconData? icon;

  CardDataModel({
    required this.title,
    required this.subtitle,
    this.icon,
  });
}