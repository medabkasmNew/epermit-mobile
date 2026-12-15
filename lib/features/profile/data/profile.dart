

/// The profile page's data, as returned by /accounts/profile/.
class Profile {
  const Profile({
    required this.badgeNumber,
    required this.firstName,
    required this.lastName,
    required this.role,
    required this.roleDisplay,
    required this.level,
    required this.permitsNumber,
    required this.profilePicUrl,
  });

  final String badgeNumber;
  final String firstName;
  final String lastName;

  /// The stored key (e.g. "team_leader"): used for the role icon.
  final String role;

  /// The readable text (e.g. "Team leader"): shown to the user.
  final String roleDisplay;

  /// Authority level, for UI decisions (the server enforces the real rules).
  final int level;

  final int permitsNumber;

  /// Full URL of the picture, or null when there is none (show the initials).
  final String? profilePicUrl;

  String get fullName => '$firstName $lastName'.trim();

  /// First letter of the first name + first letter of the last name, uppercase.
  /// Falls back to the badge number's first character, then "?".
  String get initials {
    String first(String s) {
      final t = s.trim();
      return t.isEmpty ? '' : String.fromCharCode(t.runes.first).toUpperCase();
    }

    final result = first(firstName) + first(lastName);
    if (result.isNotEmpty) return result;
    final fromBadge = first(badgeNumber);
    return fromBadge.isNotEmpty ? fromBadge : '?';
  }

  /// A wrong type on the badge throws; the repository turns that into an
  /// UnknownException.
  factory Profile.fromJson(Map<String, dynamic> json) {
    final pic = json['profile_pic'];
    return Profile(
      badgeNumber: json['badge_number'] as String,
      firstName: (json['first_name'] as String?) ?? '',
      lastName: (json['last_name'] as String?) ?? '',
      role: (json['role'] as String?) ?? '',
      roleDisplay: (json['role_display'] as String?) ?? '',
      level: (json['level'] as int?) ?? 0,
      permitsNumber: (json['permits_number'] as int?) ?? 0,
      profilePicUrl: pic is String && pic.isNotEmpty ? pic : null,
    );
  }
}