# HANDOFF: Chart 5.0 G5 fixes, macOS demo rows

Agent `Chart G5 mac demo fixes [Sonnet/medium]`, branch `fix/chart-5-g5mac` (from Demos 5.0.0.0 3444063). Not pushed.

## Rows
| Finding | Status | What |
|---|---|---|
| H2 Export note wraps / clipped on macOS | fixed | The note names the file and the folder's name only: `Saved revenue.png in "TMS FNC Chart Export demo".` and at start `Files go to "TMS FNC Chart Export demo" in the temporary folder.` (constant `CExportFolderName`, also used by `ExportFolder`). Two lines at the 280 px column on any platform, whatever the length of the temp path. |
| M3 / M4 no minimum window size | fixed | New chrome routine `LimitFormSize(Self)` (`UChartDemoChrome`): Constraints MinWidth / MinHeight = 90 % of the form's design size; called in `FormCreate` of all six demos. FMX needs Delphi 11+ (`CompilerVersion >= 35`), VCL always, WEB no-op (the page sizes itself). |
| L1 FMX demo projects list Windows targets only | not changed, listed | `DemoGuidelines.md` section 6 / step 5 asks that the demos compile for macOS / iOS / Android (done, see below), not that `Demo.dproj` lists them; the UI Pack demos list Win32 / Win64 only too. Adding `<Platforms>` OSX64 / OSXARM64 (and the libmidas deployment for Data and Import, L4) is a coordinator decision for all FNC demos. |

## Verification (harness `demos/democheck.py --extra E:/Delphi/tms.fnc.chart-5/Source`)
- compile: FMX six demos x Win32 / Win64 / OSX64 / OSXARM64 / iOS ARM64 / Android64 = 36 ok; VCL six x Win32 / Win64 = 12 ok; WEB six ok. 0 errors; the tool lists no warning.
- shoot Fluent Light / Dark, FMX + VCL six demos: 0 low-contrast flags in all 24 runs.
- click 96 (the 80 % resize is clamped to the minimum) Export + Sales Dashboard FMX + VCL: errors 0, warnings 0. Looked at FMX: Export at its minimum (1062 x 648 client) the charts, legend and slice labels hold; Sales at its minimum the note, Undo, subtitles and donut legend no longer collide. Click 144, TEMP set to a long path (about 120 characters): the note after Save as SVG reads two lines, file name whole.
- Not run: Mac itself, WEB in a browser, minimum-size shots of Axes, Gallery, Data, Live Data (same routine, not shot).
- brand scan 0.
- Evidence (scratchpad, not committed): `.../scratchpad/g5mac/{click,note,note2}`.

## Self-review
Routine is one place, one rule (a share of the design size), no per-demo constants. A first version duplicated the VCL and FMX statements: now one block under a local define. Dropped an extra ForceDirectories I had added (ExportFolder already creates the folder at save).

## Findings for others
- With a TEMP path containing spaces the compiler fails with F2084 (harness / Windows, unrelated to the demos).
- democheck click at 96 DPI misses buttons on this 144 DPI machine (known harness note H-a); use `--ppi 144` for scenarios that click.

## Lessons
- The click-through's "small" resize (80 %) doubles as a minimum-size check when constraints exist.
