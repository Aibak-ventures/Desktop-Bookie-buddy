import 'dart:async';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// Reads a USB/Bluetooth barcode or QR scanner in keyboard mode, wherever
/// the focus is.
///
/// Such a scanner types the code very fast and usually presses Enter. While
/// [enabled], typed characters and Enter are used up here, so a scan never
/// lands in a field or presses a button; keys closer together than
/// [maxKeyGap] make one scan, completed by Enter or by [idleSubmitDelay]
/// without a key. Anything slower or shorter is dropped whole, never read in
/// part, and reported to [onUnreadable].
///
/// Shortcuts (Ctrl/Cmd/Alt) pass through, and so does everything while this
/// widget isn't on screen: under a dialog or page, or on a tab that's only
/// kept alive.
class BarcodeScannerListener extends StatefulWidget {
  const BarcodeScannerListener({
    required this.enabled,
    required this.onScan,
    required this.child,
    this.onUnreadable,
    this.maxKeyGap = const Duration(milliseconds: 100),
    this.idleSubmitDelay = const Duration(milliseconds: 300),
    this.minLength = 3,
    super.key,
  });

  final bool enabled;
  final ValueChanged<String> onScan;

  /// Something was dropped: typed by hand, or a scan that came in too
  /// slowly. Called at most once per [_reportInterval].
  final VoidCallback? onUnreadable;

  /// The longest time between two keys of one scan.
  final Duration maxKeyGap;

  /// How long after the last key a scan without Enter is complete.
  final Duration idleSubmitDelay;

  /// The shortest code accepted.
  final int minLength;

  final Widget child;

  static const _reportInterval = Duration(seconds: 2);

  @override
  State<BarcodeScannerListener> createState() => _BarcodeScannerListenerState();
}

class _BarcodeScannerListenerState extends State<BarcodeScannerListener> {
  String _buffer = '';

  /// When the last buffered key was pressed, by the event's own clock: a
  /// busy frame delays handling the keys, but not this.
  Duration _lastKeyAt = Duration.zero;
  Timer? _idle;

  /// Two buffered keys were too far apart for one scan.
  bool _isBroken = false;
  Duration? _lastReportAt;

  @override
  void initState() {
    super.initState();
    if (widget.enabled) _start();
  }

  @override
  void didUpdateWidget(BarcodeScannerListener old) {
    super.didUpdateWidget(old);
    if (old.enabled == widget.enabled) return;
    widget.enabled ? _start() : _stop();
  }

  @override
  void dispose() {
    _stop();
    super.dispose();
  }

  void _start() {
    // No field should look ready for typing.
    FocusManager.instance.primaryFocus?.unfocus();
    // Early: before the focused widget, which then never gets the used keys.
    FocusManager.instance.addEarlyKeyEventHandler(_onKeyEvent);
  }

  void _stop() {
    FocusManager.instance.removeEarlyKeyEventHandler(_onKeyEvent);
    _clear();
  }

  void _clear() {
    _idle?.cancel();
    _buffer = '';
    _isBroken = false;
  }

  /// Reads the buffered keys as one scan, if they can be.
  void _complete() {
    final code = _buffer.trim();
    final isScan = !_isBroken && code.length >= widget.minLength;
    _clear();
    if (isScan) {
      widget.onScan(code);
      return;
    }
    final last = _lastReportAt;
    if (last != null &&
        _lastKeyAt - last < BarcodeScannerListener._reportInterval) {
      return;
    }
    _lastReportAt = _lastKeyAt;
    widget.onUnreadable?.call();
  }

  bool get _isOnScreen {
    if (!(ModalRoute.of(context)?.isCurrent ?? true)) return false;
    // A page kept alive off screen stays in the tree, with a zero transform.
    final box = context.findRenderObject();
    return box != null && box.getTransformTo(null).determinant() != 0;
  }

  KeyEventResult _onKeyEvent(KeyEvent event) =>
      _onKey(event) ? KeyEventResult.handled : KeyEventResult.ignored;

  /// Returns `true` for the keys used up here.
  bool _onKey(KeyEvent event) {
    if (event is KeyUpEvent || !_isOnScreen) return false;
    final keyboard = HardwareKeyboard.instance;
    if (keyboard.isControlPressed ||
        keyboard.isMetaPressed ||
        keyboard.isAltPressed) {
      return false;
    }
    final isEnter =
        event.logicalKey == LogicalKeyboardKey.enter ||
        event.logicalKey == LogicalKeyboardKey.numpadEnter;
    final character = event.character;
    if (!isEnter && (character == null || !_isPrintable(character))) {
      return false;
    }
    // A key held down is neither a scan nor worth a message.
    if (event is KeyRepeatEvent) return true;

    if (isEnter && _buffer.isEmpty) return true;
    if (_buffer.isNotEmpty && event.timeStamp - _lastKeyAt > widget.maxKeyGap) {
      _isBroken = true;
    }
    _lastKeyAt = event.timeStamp;
    if (isEnter) {
      _complete();
      return true;
    }
    _buffer += character!;
    _idle?.cancel();
    _idle = Timer(widget.idleSubmitDelay, _complete);
    return true;
  }

  static bool _isPrintable(String character) {
    if (character.isEmpty) return false;
    final unit = character.codeUnitAt(0);
    return unit >= 0x20 && unit != 0x7F;
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
