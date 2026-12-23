# HANDOFF: Chart 5.0 phase 7.1, demos lane D1

Agent `Chart demos D1 [Opus/high]`, branch `fix/chart-5-demos1` (from Demos `origin/5.0.0.0`), worktree
`<Delphi>/tms.fnc.chart.demos-d1`. Brief: `workspaces/delphi/tasks/plans/chart-handoffs/brief-7-demos.md`.

## Status

READY: the three demos and the root README are committed and verified. Not pushed, not merged.

## Demos

| Demo | Frameworks | What it shows |
|---|---|---|
| Sales Dashboard (board Main) | FMX, VCL, WEB | Revenue per month (North area, South and West lines, Aug dip), orders per quarter (2025 / 2026 bars, compact numbers), revenue by channel (donut that grows with its chart); theme combo; tooltips, arrow keys / Home / End, legend click hides a series. FMX / VCL: "Ask about the data" for the revenue and the orders chart: Explain the trend (`ExplainTrend` of the first series the legend shows, the outlier highlighted), Suggest a chart type (`SuggestChartType`, `acamPropose`: preview, Accept / Skip), Undo; no service, key or model. WEB: the Ask box is hidden. |
| Chart Gallery (board NewKinds) | FMX, VCL, WEB | A list of all 25 types (19 released + the 6 new ones, marked "New in version 5.0" in their note): each with its own sample data, title, subtitle, value format and a one-line note; spider series stacked on one set of axes; "Edit the chart..." opens `TTMSFNCChartEditorDialog` on the chart. |
| Live Data (board Live) | FMX, VCL, WEB | Temperature and vibration every 500 ms (TTimer, TDateTime X, `CalendarUnits`), `MaxPoints` 120 in the form file (combo 60 / 120 / 600 trims or widens), `PauseOnHover`, `ModernZoomPan`, the two charts on one `TTMSFNCChartLink` (one tooltip, same range), `TTMSFNCChartRangeNavigator` below, alarm reference line at 90 C, Start / Pause. |

All three: header with title, description and the theme combo (Core has no theme selector), `ThemeManager`
(`Theme = 'Fluent Light'`), caption `TMS FNC Chart - <Demo>`, 1200 x 720, resizable; one form unit per demo in
`Shared Code/Form Unit/<Demo>` (fmx + dfm shared by VCL and WEB), Dashboard Pack 2.0 layout; README per demo
folder; root README with the six demos of both lanes.

## Decisions

| What | Answer | Why |
|---|---|---|
| Form files | written by a scratch generator: designer-valid text, bounds from an align pass, one dfm for VCL and WEB; charts, series, titles, interaction options, link, navigator, timer and reference line in the form files | designer-built forms without a designer session; the same layout on every framework |
| Gallery data | one chart in the form file; the 25 samples are built in code when a type is picked | 25 types with their own data are a data feed, not a design; code is the single source of the list, the notes and the data |
| Per-demo layout | Dashboard Pack 2.0: `<fw>/<Demo>/Demo.dpr`, WEB `TMSWeb_FNC<Name>`, shared `Shared Code/Form Unit/<Demo>/UDemo.*` | brief |
| Each demo self-contained | the small paint helpers and `Wiggle` repeat per unit; no shared unit with D2 (D2 made `Shared Code/Chrome/UChartDemoChrome.pas` on its branch) | lanes ran at the same time; one chrome unit for all Chart demos is a coordinator choice after both merges |
| Native chrome | panels, labels, list colored from the resolved theme in `ThemeChanged`; no check boxes | Core-demo variant; a VCL check box keeps black text in dark |
| AI companions | created in code (FMX / VCL only), one per trend chart, `ApplyMode` acamPropose, `Surfaces` [] | the WEB units hold no AI classes, so the shared dfm cannot hold them; no AI at run time on WEB |
| Ask picker | revenue and orders only, not the donut | `ExplainTrend` on a pie reads the slices as a trend ("falls ... at 0"), see P3 |
| Free-text question | not offered | needs a model; the demo has none |
| VCL series sizes | the dfm stores the 96-DPI font heights and sizes of each series, as the designer does | without them VCL scales a series twice (P1) |
| Category axes | `Mode = smStatistical` + `AutoXRange = arCommon` (bars, lines, areas, OHLC, box plot); histogram and heat map `arEnabled` | bars and points in the middle of their slot, labels under them; a series created as a line is mathematical |
| Area opacity, spider opacity | set in code | `Fill.Opacity` is published on FMX only |
| Linked charts | `YAxis.AutoSize = False`, `Width = 44`, `Positions = [ypLeft]` | the two plots and their times line up |
| Right edge | `SeriesMargins.Right = 20` on the gallery and live charts | the last X label is cut at the control edge otherwise (open point of 6a) |
| Points kept | the combo picks the entry that matches the form file's `MaxPoints` | the form file is the one source |
| Old demos | not removed by D1 | brief: after both lanes are merged; the coordinator removes them (list below) |

## Verification

All with the harness `democheck.py` against Core `tms.fnc.core-theming` and Chart `tms.fnc.chart-5/Source`, output in
my scratch folder (nothing built in the product checkout):
- compile, 51 / 51 ok, no warning or hint in a demo unit: FMX Win32, Win64, osx64, osxarm64, iosarm64, android64
  (macOS / iOS / Android: unit compile), D13 and D12, 3 demos (36); VCL Win32, Win64, D13 and D12 (12); WEB 3 (only
  the product's 8 "ignoreattributes" warnings per project, P5). The last two commits (a donut constant, two shorter
  description texts) came after the matrix started; their Win32 builds passed in the click and shoot runs.
- shoot (as is, no theme, Fluent Light, Fluent Dark), FMX and VCL, all 6: exit 0, 0 low-contrast flags; every
  picture looked at.
- click-through at 96 and 144 DPI, FMX and VCL, all 6: 0 errors, 0 warnings, no exception, hang or dialog; the
  resized (small) shots checked for clipped text (two descriptions shortened, the donut sized for its legend).
- scenario walks (scratch scenario files through `DEMOSHOT_SCENARIO`): Chart Gallery all 25 types in light and dark
  (VCL); Sales Dashboard Explain / Suggest / Accept / Undo / Skip for both charts, legend click, keys, dark (VCL).
- screenshots light + dark of the 6 FMX / VCL projects: `tms.fnc.chart-5/Tests/output/shots/7-demos/`.
- brand scan (`tools/brand_rename.py --check`): 0; no key, token, model or service in the diff; files CRLF.
- Rule slip: one `sed -i` on a new file of mine (`Chart Gallery/UDemo.html`), its CRLF restored at once.

## Product bugs found (not fixed, product read only)

- P1 (VCL, high-DPI): a series item in a form file that does not store its font heights and sizes is scaled twice:
  `TTMSFNCChartSerie.Create` scales to the screen when `not FChart.IsCreating`, which is False while the form file
  is read (the chart is loading, not creating), then the form scales again. Reproduction: VCL form (PerMonitorV2,
  `PixelsPerInch` 96) with a TTMSFNCChart whose series item stores only `ChartType = ctLine`; run at 150 %: the axis
  values are 2.25x the size of the chart title. Fix idea: also skip the scaling while `csLoading in
  FChart.ComponentState`. Designer-saved forms store every size, so they do not show it; the demos store them too.
- P2 (Legend.Interactive): hiding the series that carries the axes hides the axes and the grid. The axis code draws
  the values of `IsShown` series only (`TTMSFNCChartXAxis` / `TTMSFNCChartYAxis` draw, FMX.TMSFNCChart.pas about
  lines 28781 and 29415), and `IsShown` is False for `HiddenByLegend`. Reproduction: two ctLine series, the second
  with `XValues.Positions = []` and `YValues.Positions = []` (the usual pattern), the first with
  `YGrid.Visible = True`, `Legend.Interactive = True`; click the legend item of the first series: the plot loses its
  axis values and grid, while the XMLDoc says the hidden series keeps its room. Seen in the Sales Dashboard (hide
  "North" or "2025"). Fix idea: let a series hidden by the legend keep drawing its axis values and grid.
- P3 (TTMSFNCChartAI on a pie): `ExplainTrend` reads the slices as a trend and names them by X value: "Revenue falls
  from 3.218 to 1.073 (-67 %) ... Highest: 3.218 at 0; lowest: 1.073 at 3." for a donut whose points have
  `LegendText` only; `SuggestChartType` on that pie proposes "Pie" again and waits for Accept. Reproduction: a ctPie
  series with 4 points (`LegendText` 'A'..'D', no `XValueText`), `ExplainTrend`, then `SuggestChartType` with
  `ApplyMode = acamPropose`. The demo keeps the donut out of its picker.
- P4 (range navigator, cosmetic): the start and end times are drawn under the window handles when the window covers
  the whole range (Live Data at start: "05:59:42" runs into the left handle).
- P5 (WEB, also found by D2): `Source/WEBLib.TMSFNCDefines.inc` gives every WEB project that compiles the Chart
  sources 8 "Invalid mode switch: ignoreattributes" warnings; the demo units add no warning or hint.

## Open points

- Old demos to remove after both lanes are merged (brief; the coordinator, since D2 is not merged yet): FMX
  Appearance, Crosshair, Database Adapter, ExportSVG, LoadFromCSV_Crypto, Logarithmic, Orientation, Overview
  (Desktop, Mobile); VCL Appearance, Crosshair, Database Adapter, ExportSVG, LoadFromArray, LoadFromCSV_Crypto,
  LoadFromJSON, Logarithmic, Orientation, Overview; WEB Appearance, Crosshair, Database Adapter, LoadFromArray,
  LoadFromCSV_Crypto, LoadFromJSON, Logarithmic, Orientation, Overview. Overview is replaced by the Chart Gallery,
  the rest by D2 (its hand-off lists which). LCL stays.
- Root README: written with the six demos of both lanes; D2's lines are my one-line summaries of its table (its
  "Root README lines" section was still empty): check them when merging.
- One chrome unit for all Chart demos (D2's `UChartDemoChrome`) would replace the small paint helpers of the D1
  units: a coordinator choice after both merges.
- FMX click walks: the harness keys do not reach an FMX TListBox (no focus on the hidden desktop), so the 25 gallery
  types were walked type by type on VCL; FMX shows the same chart code (shoot and click-through on FMX pass).
- P2 makes the legend click in the Sales Dashboard take the axes away when the first series is hidden; it needs the
  product fix, not a demo work-around.

## Candidate lessons

- A VCL form file written by hand (or generated) must store the DPI-scaled sizes of every TTMSFNCChart series as the
  designer does, or the series scale twice at high DPI (P1).
- On WEB a `TTMSFNCGraphicsColor` is not a number type, so `AddMultiPoint(5 values, 'text')` is ambiguous; name the
  overload with the color and legend arguments.
- A helper named `SetCaption` in a form unit loses to `TForm.SetCaption` inside the form's methods on WEB: give
  helpers names no ancestor uses.
- `DEMOSHOT_SCENARIO` set in the environment gives democheck `click` a scenario from a scratch file, without a file
  in the harness `scenarios` folder.
