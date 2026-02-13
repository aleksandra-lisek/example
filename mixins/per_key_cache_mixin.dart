/// Reusable cache mixin for per-key map caching.
///
/// Structure:
///   _cache[key] = { itemId : item }
///
/// This gives O(1) upsert, delete, and lookup by ID.
mixin PerKeyMapCacheMixin<K, V> {
  final Map<K, Map<String, V>> _cache = {};

  /// Returns the map for a given key (userId).
  Map<String, V>? getCachedMap(K key) => _cache[key];

  /// Sets the entire map for a key.
  void setCachedMap(K key, Map<String, V> value) {
    // Store an unmodifiable copy to avoid accidental external mutation.
    _cache[key] = Map<String, V>.unmodifiable(value);
  }

  /// Clears cache for a specific key.
  void clearCacheForKey(K key) {
    _cache.remove(key);
  }

  /// Clears all cached data.
  void clearAllCache() {
    _cache.clear();
  }

  /// Inserts or replaces an item by its ID.
  void upsertItem(K key, String id, V item) {
    final existing = _cache[key] ?? <String, V>{};
    final updated = Map<String, V>.from(existing);
    updated[id] = item;
    _cache[key] = Map<String, V>.unmodifiable(updated);
  }

  /// Removes an item by ID.
  void removeItem(K key, String id) {
    final existing = _cache[key];
    if (existing == null) return;

    final updated = Map<String, V>.from(existing)..remove(id);
    _cache[key] = Map<String, V>.unmodifiable(updated);
  }

  /// Removes items based on a predicate.
  void removeWhere(K key, bool Function(String id, V item) shouldRemove) {
    final existing = _cache[key];
    if (existing == null) return;

    final updated = <String, V>{};
    existing.forEach((id, item) {
      if (!shouldRemove(id, item)) {
        updated[id] = item;
      }
    });

    _cache[key] = Map<String, V>.unmodifiable(updated);
  }
}
