import 'package:flutter/material.dart'; // ✅ TAMBAH IMPORT INI

class Contact {
  final String name;
  final String phone;
  final ContactStatus status;
  final String avatar;

  Contact({
    required this.name,
    required this.phone,
    required this.status,
    required this.avatar,
  });
}

enum ContactStatus { online, offline, away }

extension ContactStatusExtension on ContactStatus {
  String get displayName {
    switch (this) {
      case ContactStatus.online:
        return 'Online';
      case ContactStatus.offline:
        return 'Offline';
      case ContactStatus.away:
        return 'Away';
    }
  }

  Color get color {
    switch (this) {
      case ContactStatus.online:
        return Colors.green;
      case ContactStatus.offline:
        return Colors.grey;
      case ContactStatus.away:
        return Colors.orange;
    }
  }

  Color get lightColor {
    switch (this) {
      case ContactStatus.online:
        return Colors.green[100]!;
      case ContactStatus.offline:
        return Colors.grey[100]!;
      case ContactStatus.away:
        return Colors.orange[100]!;
    }
  }
}
