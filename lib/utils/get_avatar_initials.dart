const ignored = ["da", "de", "do", "dos", "das", "e"];

String getAvatarInitials(String? name) {
  if (name == null || name.trim().isEmpty) {
    return "?";
  }

  final parts = name
      .trim()
      .split(RegExp(r'\s+'))
      .where((part) => !ignored.contains(part.toLowerCase()))
      .toList();

  if (parts.isEmpty) return "?";

  if (parts.length == 1) {
    return parts[0][0].toUpperCase();
  }

  return '${parts.first[0]}${parts.last[0]}'.toUpperCase();
}
