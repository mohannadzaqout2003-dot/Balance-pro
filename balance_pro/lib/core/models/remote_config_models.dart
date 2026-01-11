class HomeBanner {
  final String id;
  final String title;
  final String subtitle;
  final String cta;
  final String route;

  const HomeBanner({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.cta,
    required this.route,
  });

  factory HomeBanner.fromMap(Map<String, dynamic> m) {
    return HomeBanner(
      id: m['id']?.toString() ?? '',
      title: m['title']?.toString() ?? '',
      subtitle: m['subtitle']?.toString() ?? '',
      cta: m['cta']?.toString() ?? 'Open',
      route: m['route']?.toString() ?? '',
    );
  }

  bool get isValid => title.isNotEmpty;
}

class QuickActionItem {
  final String id;
  final String label;
  final String icon;
  final String? fallbackMessage; // ✅ new

  QuickActionItem({
    required this.id,
    required this.label,
    required this.icon,
    this.fallbackMessage,
  });

  factory QuickActionItem.fromMap(Map<String, dynamic> m) => QuickActionItem(
    id: (m['id'] ?? '').toString(),
    label: (m['label'] ?? '').toString(),
    icon: (m['icon'] ?? '').toString(),
    fallbackMessage: m['fallbackMessage']?.toString(), // ✅ new
  );
  bool get isValid => id.isNotEmpty && label.isNotEmpty;
}

class QuickContactItem {
  final String id;
  final String name;
  final String imageUrl;

  QuickContactItem({
    required this.id,
    required this.name,
    required this.imageUrl,
  });

  factory QuickContactItem.fromMap(Map<String, dynamic> m) => QuickContactItem(
    id: (m['id'] ?? '').toString(),
    name: (m['name'] ?? '').toString(),
    imageUrl: (m['imageUrl'] ?? '').toString(),
  );
}

class CategoryItem {
  final String id;
  final String title;
  final String icon;

  CategoryItem({required this.id, required this.title, required this.icon});

  factory CategoryItem.fromMap(Map<String, dynamic> m) => CategoryItem(
    id: (m['id'] ?? '').toString(),
    title: (m['title'] ?? '').toString(),
    icon: (m['icon'] ?? '').toString(),
  );
}

class RemoteConfigData {
  final List<HomeBanner> banners;
  final List<QuickActionItem> quickActions;
  final List<QuickContactItem> quickContacts;
  final List<CategoryItem> categories;

  const RemoteConfigData({
    required this.banners,
    required this.quickActions,
    required this.quickContacts,
    required this.categories,
  });

  factory RemoteConfigData.fromMap(Map<String, dynamic> json) {
    final home = (json['home'] as Map?)?.cast<String, dynamic>() ?? {};
    final tx = (json['transactions'] as Map?)?.cast<String, dynamic>() ?? {};

    List<T> parseList<T>(List? raw, T Function(Map<String, dynamic>) builder) {
      return raw
              ?.whereType<Map>()
              .map((e) => builder(e.cast<String, dynamic>()))
              .toList() ??
          <T>[];
    }

    return RemoteConfigData(
      banners: parseList(
        home['banners'],
        HomeBanner.fromMap,
      ).where((e) => e.isValid).toList(),
      quickActions: parseList(
        home['quickActions'],
        QuickActionItem.fromMap,
      ).where((e) => e.isValid).toList(),
      quickContacts: parseList(
        home['quickContacts'],
        QuickContactItem.fromMap,
      ),
      categories: parseList(tx['categories'], CategoryItem.fromMap),
    );
  }
}
