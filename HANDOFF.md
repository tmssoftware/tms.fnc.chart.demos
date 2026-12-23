# HANDOFF: Chart 5.0 G5 fixes, demos lane

Agent `Chart G5 demo fixes [Sonnet/medium]`, branch `fix/chart-5-g5demos` (from Demos 5.0.0.0 c64f6e0). Not pushed.

## Rows

| Finding | Status | What |
|---|---|---|
| d-5 native buttons / combos white in Fluent Dark (Gallery, Live Data, Sales Dashboard, VCL) | fixed | The three demos now use the shared chrome (`UChartDemoChrome`): `ThemeChanged` calls `PaintForm(Self, ThemeColors)` (before the "no theme" early exit, so "none" resets the look) and `ShowThemeChoice`. Their own duplicate `PaintTexts` / `SetText` are removed (the chrome has them). dpr / dproj of the 9 projects list the unit. |
| d-10 FMX Tab stuck (Axes, Data, Export) | fixed in the forms | The three hand-written `UDemo.fmx` stream no `TabOrder` (a TRectangle cannot stream one): FMX adds a control to its parent's tab list only then, so the rows' check boxes were skipped and Tab stopped. New chrome routine `OrderTabs(Self)` (FormCreate of the three demos; no-op on VCL / WEB) numbers every control in creation order. Click-through focus walk now cycles through all controls (Axes 20, Export 18, Data 9 distinct stops). |
| c-10 Gallery WEB theme combo / button contrast | fixed | Chrome `PaintNative` WEB branch: buttons and combo boxes take the theme's surface and text color (applies to all six WEB demos). Not seen in a browser. |
| c-11 / d-13 gallery type names vs editor tiles | fixed | Gallery names now: Stacked area (%), Stacked bar (%), Markers, XY markers, Open, high, low, close (the editor's names). |
| d-7 FMX check box tick nearly invisible in Fluent Dark | not fixed here | Cause is the Core native style recoloring (`FMX.TMSFNCThemeStyles`: the check glyph is a bitmap part of the platform style); no demo-side fix without replacing the control. Core lane. |

## Chart-unit / Core rows (not worked around in a demo)
d-1 CalendarTick (Live Data labels), d-2 threshold colors reversed, d-3 horizontal last value label cut, d-4 category
labels run together, d-6 reference line / band labels overlap, d-8 box plot colors, d-9 animation frames, d-12 VCL series
line width at 144 DPI, d-14 funnel layout, d-17 title band width, d-20 navigator overview scale, d-7 (Core).
Demo lows not done (not a few lines or a matter of choice): d-11 (minor grid: needs a decision cmtTicksAndGrid vs YGrid), d-15, d-16, d-18, d-19, d-21 left open, listed for the coordinator.

## Verification (harness `~/tms.environment-g5chart-d`, Chart `E:/Delphi/tms.fnc.chart-5/Source`, Core theming checkout)
- democheck compile: FMX six demos Win32 / Win64 / macOS x64 + ARM64 / iOS ARM64 / Android64 ok (the three D2 re-run after OrderTabs); VCL Win32 six / Win64 three-plus ok (Gallery, Live, Sales Win32 + Win64; Axes, Export Win32 after the change); WEB six ok. 0 errors. Warnings: the tool lists none; native build logs not inspected beyond that.
- shoot (as shipped, none, Fluent Light, Fluent Dark), six demos x FMX + VCL: 0 low-contrast flags in all 48 modes. Looked at VCL Live Data and Chart Gallery in Fluent Dark: buttons, combos dark.
- click-through 96 and 144, six demos FMX + VCL: 0 errors. Warning: Live Data 1 warning each (activation, harness note H-c, data moves). FMX 96 clicks land off-target on this 144 DPI machine (harness note H-a).
- Not seen: WEB in a browser (c-10 compile only); FMX Data and Import Tab ends on the chart.

## Lessons
- An FMX form written by hand needs `TabOrder` on every control, or Tab skips nested controls.
- A compile slot waits many minutes when other lanes compile; batch all platforms in one call.
