/// The logged-in user, as returned by /accounts/whoami/.
class CurrentUser {
  const CurrentUser({
    required this.badgeNumber,
    required this.firstName,
    required this.lastName,
    required this.role,
    required this.level,
  });

  final String badgeNumber;
  final String firstName;
  final String lastName;
  final String role;
  final int level;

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

  /// Throws (TypeError) if a field has the wrong type; the repository turns
  /// that into an UnknownException.
  factory CurrentUser.fromJson(Map<String, dynamic> json) => CurrentUser(
    badgeNumber: json['badge_number'] as String,
    firstName: (json['first_name'] as String?) ?? '',
    lastName: (json['last_name'] as String?) ?? '',
    role: json['role'] as String,
    level: json['level'] as int,
  );
}