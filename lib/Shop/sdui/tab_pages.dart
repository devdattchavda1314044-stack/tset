import 'package:flutter/foundation.dart';

import 'render/section_model.dart';
import 'surface_body.dart';
import 'surface_client.dart';
import 'surface_repository.dart';

/// What one header tab shows below the header.
@immutable
class TabPage {
  const TabPage(this.sections);

  /// Nothing from the panel: the app draws its own tab content.
  static const TabPage builtIn = TabPage(null);

  /// The panel's blocks in order, or null for the app's own content.
  final List<SectionModel>? sections;

  /// Only a payload that composes the page replaces the app's content
  /// (12-sdui-generic-catalogue.md §3.1). A tab page has no chrome.
  static TabPage fromPayload(Map<String, dynamic> payload) {
    if (payload[SurfaceBody.composedKey] != true) return builtIn;

    return TabPage(
      SurfaceBody.sectionsFrom(payload, fallback: const <SectionModel>[]),
    );
  }
}

/// The header tabs' own pages, `shops.tab.{key}` (14-app-builder.md §12).
///
/// A page is read when its tab is opened — the saved copy first, then the
/// network — and held under the tab's key, so an answer that arrives late
/// lands on its own tab whatever is on screen by then.
class TabPages extends ChangeNotifier {
  TabPages({required this._client});

  /// Shared with the screen, which closes it.
  final SurfaceClient _client;

  Map<String, TabPage> _pages = const <String, TabPage>{};
  final Set<String> _loading = <String>{};
  bool _disposed = false;

  static String surfaceKeyFor(String tabKey) => 'shops.tab.$tabKey';

  /// The shape the panel gives a tab key (`CategoryKeys` on the server). A key
  /// becomes part of a request address, so nothing else is asked for.
  static final RegExp _validKey = RegExp(r'^[a-z0-9][a-z0-9_-]{0,39}$');

  /// What is known about a tab so far.
  TabPage of(String tabKey) => _pages[tabKey] ?? TabPage.builtIn;

  /// Reads a tab's page. Called on every opening, so a page published since
  /// the last one is picked up; an unchanged page costs only a 304.
  Future<void> open(String tabKey) async {
    if (!_validKey.hasMatch(tabKey) || !_loading.add(tabKey)) return;

    final SurfaceRepository<TabPage> repository = SurfaceRepository<TabPage>(
      surfaceKey: surfaceKeyFor(tabKey),
      defaults: TabPage.builtIn,
      parse: TabPage.fromPayload,
      client: _client,
      clearOnMissing: true,
    );

    try {
      // The saved copy is only for a tab with nothing held: what is held is
      // at least as new.
      if (!_pages.containsKey(tabKey)) {
        _hold(tabKey, await repository.load());
      }

      final TabPage? fresh = await repository.refresh();
      if (fresh != null) _hold(tabKey, fresh);
    } finally {
      _loading.remove(tabKey);
    }
  }

  void _hold(String tabKey, TabPage page) {
    if (_disposed) return;

    _pages = <String, TabPage>{..._pages, tabKey: page};
    notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
