// typst compile --root . tests/origin-label-offsets.typ /tmp/origin-label-offsets.pdf
// Issue #19: origin-label (a letter instead of "0") and per-axis gaps between
// the ticks and their labels (xtick-label-offset, ytick-label-offset).
#import "/lib.typ": plot, set-plot-defaults, reset-plot-defaults
#set page(width: auto, height: auto, margin: 8pt)
#set text(size: 11pt)

#let f = (fn: x => 0.5 * x + 1, stroke: blue + 1.2pt)
#let base = (xmin: -3, xmax: 3, ymin: -3, ymax: 3, width: 4.5, height: 4.5)

#grid(columns: 3, gutter: 10pt,
  // default
  plot(..base, f),
  // a letter at the origin
  plot(..base, origin-label: $O$, f),
  // a word: its box is wider, so the grid gap and crossing test follow it
  plot(..base, origin-label: "O(0;0)", show-grid: true, f),
  // tighter and looser gaps, in cm and as lengths
  plot(..base, xtick-label-offset: 0.02, ytick-label-offset: 0.02, f),
  plot(..base, xtick-label-offset: 3mm, ytick-label-offset: 0.6em, f),
  // none hides it, like show-origin: false
  plot(..base, origin-label: none, f),
)

// set-plot-defaults carries the new keys
#set-plot-defaults(origin-label: $O$, ytick-label-offset: 0.05)
#plot(..base, f)
#reset-plot-defaults()
