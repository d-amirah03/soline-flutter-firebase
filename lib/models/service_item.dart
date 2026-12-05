import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class ServiceIconOption {
  final String key;
  final String label;
  final IconData icon;

  const ServiceIconOption({
    required this.key,
    required this.label,
    required this.icon,
  });
}

class ServiceItem {
  final String id;
  final String title;
  final String description;
  final String iconKey;
  final DateTime? createdAt;

  const ServiceItem({
    required this.id,
    required this.title,
    required this.description,
    required this.iconKey,
    this.createdAt,
  });

  /// Selectable icon choices for trendy bag boutique services
  static const List<ServiceIconOption> iconOptions = [
    ServiceIconOption(
      key: 'bag',
      label: 'Styling',
      icon: Icons.shopping_bag_outlined,
    ),
    ServiceIconOption(
      key: 'sparkle',
      label: 'Custom',
      icon: Icons.auto_awesome_outlined,
    ),
    ServiceIconOption(
      key: 'spa',
      label: 'Bag Spa',
      icon: Icons.cleaning_services_outlined,
    ),
    ServiceIconOption(
      key: 'diamond',
      label: 'VIP Drop',
      icon: Icons.diamond_outlined,
    ),
    ServiceIconOption(
      key: 'gift',
      label: 'Gift Wrap',
      icon: Icons.card_giftcard_outlined,
    ),
    ServiceIconOption(
      key: 'repair',
      label: 'Repair',
      icon: Icons.handyman_outlined,
    ),
  ];

  static IconData iconForKey(String key) {
    for (final option in iconOptions) {
      if (option.key == key) return option.icon;
    }
    return Icons.shopping_bag_outlined;
  }

  static String labelForKey(String key) {
    for (final option in iconOptions) {
      if (option.key == key) return option.label;
    }
    return 'Service';
  }

  factory ServiceItem.fromFirestore(
    DocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data() ?? {};
    final timestamp = data['createdAt'];
    return ServiceItem(
      id: doc.id,
      title: (data['title'] as String?) ?? '',
      description: (data['description'] as String?) ?? '',
      iconKey: (data['icon'] as String?) ?? 'bag',
      createdAt: timestamp is Timestamp ? timestamp.toDate() : null,
    );
  }
}
