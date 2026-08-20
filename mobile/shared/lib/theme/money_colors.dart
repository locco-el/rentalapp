import 'package:flutter/material.dart';

/// Consistent color meaning for money across both apps: green for
/// paid/positive, red for overdue/negative, neutral gray for a plain
/// amount with no positive/negative connotation.
class MoneyColors {
  MoneyColors._();

  static const positive = Color(0xFF1B8A5A);
  static const negative = Color(0xFFC62828);
  static const neutral = Color(0xFF424242);
}