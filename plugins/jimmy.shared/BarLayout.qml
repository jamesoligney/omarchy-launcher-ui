pragma Singleton
import QtQuick

// The islands' live geometry, published by jimmy.bar for everything that
// hangs from them (toasts, notifications, the reminder card, panels), so
// they centre under the whole island they belong to: on the right, the main
// island and the status island joined to it. Screen x; -1 until the bar has
// laid out, and callers then fall back to the ear centres. One internal
// monitor, so one value per side.
QtObject {
  property real rightCenter: -1
  property real leftCenter: -1
  // The bar's edge: bottom (true) or top, its depth and its islands' inset.
  // Anything hanging from it sits on the bar's inner edge and grows away
  // from it: down from a top bar, up from a bottom one.
  property bool bottom: false
  property real depth: 0
  property real inset: 0

  // y for an item of height h on a surface of height sh, hanging from the
  // bar; top is the y it would take under a top bar, gap its gap from the bar.
  function hang(top, h, sh, gap) { return bottom ? sh - depth + inset - (gap || 0) - h : top }

  function right(fallback) { return rightCenter >= 0 ? rightCenter : fallback }
  function left(fallback) { return leftCenter >= 0 ? leftCenter : fallback }
}
