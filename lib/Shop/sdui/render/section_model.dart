import 'package:flutter/foundation.dart';

import 'style_tokens.dart';

/// One parsed block of a surface payload.
///
/// This is the unit the renderer works in: an ordered list of these *is* the
/// screen (12-sdui-generic-catalogue.md §3). A block knows its identity
/// ([uid]), which widget draws it ([type]), how that widget is themed
/// ([style]), and the two content channels the catalogue uses — [config] for
/// the block's own fields and [items] for its rows.
///
/// Nothing in here can throw. [fromJson] returns null for a row it cannot
/// make sense of, and [listFrom] drops those rows, which is the parsing half
/// of fail-soft rule 1: a malformed block costs itself and nothing else.
@immutable
class SectionModel {
  const SectionModel({
    required this.uid,
    required this.type,
    this.style = SectionStyle.defaults,
    this.config = const <String, Object?>{},
    this.items = const <Map<String, Object?>>[],
  });

  /// Stable identity from the panel (`sec_…`).
  ///
  /// Synthesised from [type] when the payload omits it, because a missing uid
  /// is not a reason to drop an otherwise good block. Two occurrences of one
  /// type get distinct synthesised uids, so a repeated band stays two blocks.
  ///
  /// **Where it is and is not a widget key.** `SurfaceSliverList` keys each
  /// child with it, so reordering the payload moves a block's element and its
  /// state rather than rebuilding whatever now sits at that index.
  /// `SurfaceView.children` — the path the Shop home screen takes — does
  /// *not*: its output goes straight into an existing `Column` whose children
  /// five tests assert the types of, and wrapping each one in a `KeyedSubtree`
  /// would break those for no benefit, because every band it renders today is
  /// a stateless `const` widget with no state to preserve. The moment a block
  /// holds its own state, key them there too.
  final String uid;

  /// The registry key the renderer looks up. A type the app does not know is
  /// skipped by the renderer, never here — parsing has no opinion about which
  /// types exist.
  final String type;

  final SectionStyle style;

  /// The block's own fields. Always a map; never null.
  final Map<String, Object?> config;

  /// The block's rows. Always a list of maps; malformed rows are dropped.
  final List<Map<String, Object?>> items;

  /// Reads one payload section. Returns null when there is no usable [type],
  /// which is the only thing a block cannot do without.
  static SectionModel? fromJson(Object? value, {int index = 0}) {
    if (value is! Map) return null;

    final Object? rawType = value['type'];
    if (rawType is! String) return null;
    final String type = rawType.trim();
    if (type.isEmpty) return null;

    final Object? rawUid = value['uid'];
    final String uid = rawUid is String && rawUid.trim().isNotEmpty
        ? rawUid.trim()
        : 'sec_${type}_$index';

    return SectionModel(
      uid: uid,
      type: type,
      style: SectionStyle.fromJson(value['style']),
      config: _map(value['config']),
      items: _items(value['items']),
    );
  }

  /// Reads the payload's ordered `sections` array.
  ///
  /// **Order is preserved exactly** — this is the whole point of Step D. Rows
  /// that cannot be parsed are dropped in place, so the surviving blocks keep
  /// their relative order.
  static List<SectionModel> listFrom(Object? sections) {
    if (sections is! List) return const <SectionModel>[];

    final List<SectionModel> parsed = <SectionModel>[];
    for (int index = 0; index < sections.length; index++) {
      final SectionModel? section = SectionModel.fromJson(
        sections[index],
        index: index,
      );
      if (section != null) parsed.add(section);
    }
    return parsed;
  }

  /// A copy with a different style. Used by the compiled-in defaults, which
  /// are declared unstyled and may be themed by a payload later.
  SectionModel withStyle(SectionStyle style) => SectionModel(
        uid: uid,
        type: type,
        style: style,
        config: config,
        items: items,
      );

  static Map<String, Object?> _map(Object? value) {
    if (value is! Map) return const <String, Object?>{};
    return Map<String, Object?>.fromEntries(
      value.entries
          .where((MapEntry<Object?, Object?> e) => e.key is String)
          .map((MapEntry<Object?, Object?> e) =>
              MapEntry<String, Object?>(e.key! as String, e.value)),
    );
  }

  static List<Map<String, Object?>> _items(Object? value) {
    if (value is! List) return const <Map<String, Object?>>[];

    final List<Map<String, Object?>> rows = <Map<String, Object?>>[];
    for (final Object? row in value) {
      if (row is Map) rows.add(_map(row));
    }
    return rows;
  }

  @override
  bool operator ==(Object other) =>
      other is SectionModel &&
      other.uid == uid &&
      other.type == type &&
      other.style == style &&
      mapEquals(other.config, config) &&
      listEquals(other.items, items);

  @override
  int get hashCode => Object.hash(uid, type, style, config.length, items.length);

  @override
  String toString() => 'SectionModel($type, uid: $uid)';
}
