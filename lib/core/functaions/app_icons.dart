import 'package:flutter/material.dart';

class AppIcons {
  static const IconData fallback = Icons.miscellaneous_services;

  static const Map<String, IconData> _icons = {
    'miscellaneous_services': Icons.miscellaneous_services,
    'local_hospital': Icons.local_hospital,
    'airport_shuttle': Icons.airport_shuttle,
    'local_gas_station': Icons.local_gas_station,
    'cleaning_services': Icons.cleaning_services,
    'security': Icons.security,
    'flight': Icons.flight,
    'luggage': Icons.luggage,
    'restaurant': Icons.restaurant,
    'build': Icons.build,
    'engineering': Icons.engineering,
    'fire_truck': Icons.fire_truck,
    'water_drop': Icons.water_drop,
    'electrical_services': Icons.electrical_services,
    // أضف باقي الأيقونات اللي تحتاجها
  };

  static IconData fromName(String? name) {
    if (name == null || name.isEmpty) return fallback;
    return _icons[name.trim()] ?? fallback;
  }
}