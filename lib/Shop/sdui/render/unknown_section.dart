import 'package:flutter/foundation.dart';

/// Fail-soft rule 1 (10-sdui.md §6.3): **an unknown section `type` is skipped,
/// logged once, and the rest of the screen renders.**
///
/// This is the single rule that makes every future block release safe. The
/// server may start sending a block months before a build can draw it; an old
/// build must ignore it in silence rather than crash, blank, or spam the log
/// on every rebuild.
///
/// "Logged once" is per type, per process. A list rebuilds on every scroll and
/// every `setState`, so logging per occurrence would bury the one line that
/// matters under thousands.
class UnknownSection {
  const UnknownSection._();

  static final Set<String> _logged = <String>{};

  /// Records that [type] could not be drawn, printing at most one line per
  /// type for the life of the process.
  static void note(String type) {
    if (!_logged.add(type)) return;

    debugPrint(
      'SDUI: no renderer for section type "$type" — skipped. '
      'This build is older than the payload; the rest of the surface renders.',
    );
  }

  /// Types this process has already reported. Exposed so a test can assert
  /// *once*, which is the part of the rule that is easy to regress.
  @visibleForTesting
  static Set<String> get loggedTypes => Set<String>.unmodifiable(_logged);

  /// Tests share a process, so the log has to be clearable between them.
  @visibleForTesting
  static void resetLog() => _logged.clear();
}
