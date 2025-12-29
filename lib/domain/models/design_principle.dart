import 'package:flutter/material.dart';

/// Enum representing the type of design principle card
enum PrincipleCardType {
  /// Standard card with white background
  standard,

  /// Highlighted card with colored background (e.g., Key Insight)
  highlighted,
}

/// Model representing a design principle section
class DesignPrinciple {
  final String title;
  final String content;
  final PrincipleCardType cardType;
  final IconData? icon;

  const DesignPrinciple({
    required this.title,
    required this.content,
    this.cardType = PrincipleCardType.standard,
    this.icon,
  });

  /// Creates a copy of this principle with the given fields replaced
  DesignPrinciple copyWith({
    String? title,
    String? content,
    PrincipleCardType? cardType,
    IconData? icon,
  }) {
    return DesignPrinciple(
      title: title ?? this.title,
      content: content ?? this.content,
      cardType: cardType ?? this.cardType,
      icon: icon ?? this.icon,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is DesignPrinciple &&
        other.title == title &&
        other.content == content &&
        other.cardType == cardType &&
        other.icon == icon;
  }

  @override
  int get hashCode => Object.hash(title, content, cardType, icon);

  @override
  String toString() {
    return 'DesignPrinciple(title: $title, cardType: $cardType)';
  }
}
