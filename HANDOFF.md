# Hand-off: Chart 5.0 phase 7.1, lane D2 (demos)

Agent `Chart demos D2 [Opus/high]` (engine: Claude Opus 5.5), branch `fix/chart-5-demos2` (from Demos `5.0.0.0`),
worktree `E:/Delphi/tms.fnc.chart.demos-d2`. Brief: `tasks/plans/chart-handoffs/brief-7-demos.md`. Not pushed, not
merged.

## Status

DONE: the three demos are built and committed (FMX, VCL, WEB) and verified (below). One product bug blocks a
clean click-through of Export and Appearance: product bug 5 (an access violation in the export window).

## Demos

All three: `<framework>/<Demo>/Demo.dpr` (WEB `TMSWeb_FNCChart<Name>.dpr`), one shared form unit
`Shared Code/Form Unit/<Demo>/UDemo.pas` with `UDemo.fmx` (FMX) and `UDemo.dfm` (VCL and WEB), a README per demo
folder, and the shared chrome unit `Shared Code/Chrome/UChartDemoChrome.pas` (theme colours for the native controls,
check box rows). Header with title, a one-line "what to try" and the theme selector (Fluent Light / Fluent Dark),
`ThemeManager` with `Theme = 'Fluent Light'`, caption `TMS FNC Chart - <Demo>`, 1180 x 720, resizable. The charts,
series, axes, legends, titles and reference lines are in the form files; code only adds the data and passes the
settings on.

| Demo | Shows |
|---|---|
| Data and Import | the revenue of a year (3 regions x 2 channels x 12 months) from a TClientDataSet through `DataSource` with field roles (`DataOptions`: one series per Region or Channel, Revenue and / or Cost as value fields, "Change a random row" updates the chart), and the same revenue as CSV text (`LoadFromCSVTextData`), JSON text (`LoadFromJSONTextData` + `OnJSONAddSeries`) and arrays (`LoadFromDataArray`); bars, stacked bars or lines; the box under the chart shows the code and the data it reads. Same set on FMX, VCL and WEB (DM-3). |
| Axes and Interaction | 52 weeks of website visitors (TDateTime X) with a launch spike and two missing weeks: round steps (`NiceBounds`, `Decimals` -2), short numbers (`CompactNumbers`), calendar steps (`CalendarUnits`; off: a 30-day step in `d mmm`), minor ticks and grid (`MinorTicks`), logarithmic Y, an axis break 180k-420k (`Breaks`), reversed X / Y (`Reversed`), dates down the side (`Orientation`), straight / smooth / monotone (`Smoothing`), missing weeks gap / zero / connect (`GapMode`), red below the target (`Threshold`), target line and typical band (`ReferenceLines`), zoom and pan (`ModernZoomPan`, "Show all weeks" = `ResetZoom`), crosshair, tooltips and the arrow keys (`AllowKeyboardNavigation`). |
| Export and Appearance | revenue per month (3 lines with labels and notes) and revenue by channel (donut, labels outside with percentages): export window (`TTMSFNCChartExportWindow.Execute`), `SaveToImage(File, 800, 450, 2)`, `SaveToSVG`, `CopyToClipboard` (files to `%TEMP%\TMS FNC Chart Export demo`; WEB: the PNG as a download, no window / SVG / clipboard), legend position, `Beside`, `Wrap`, `Paging`, `Title.WordWrap` with a long title, `Title.Subtitle`, `Labels.Overlap` (show all / move / hide), `Labels.PiePosition` outside, `Labels.PiePercentage`, point `Annotations`, `Enable3D`, `NoDataText` ("Data loaded" off), animation (`Revert` + `Animate`, also at start). Nothing prints. |

## Decisions

| What | Answer | Why |
|---|---|---|
| In-memory dataset | TClientDataSet (+ MidasLib) on FMX / VCL, TClientDataSet of WEBLib.CDS on WEB | ships with every edition, no FireDAC needed; same class name on all three, one form file |
| Form files | written from one spec per demo (FMX and DFM with the same names, order and settings) | the shared unit needs identical controls in UDemo.fmx and UDemo.dfm |
| Shared chrome | one unit `Shared Code/Chrome/UChartDemoChrome.pas` for the three D2 demos | DRY: theme colours, check box rows and the theme selector were the same code three times |
| Source choice | combo boxes, not radio buttons | VCL and WEB group radio buttons differently; one control type for the shared form |
| Check boxes | a caption-less check box + a label in a row; a click on the label toggles | a VCL check box draws its caption in the system colour (unreadable on Fluent Dark) |
| VCL native controls under a dark theme | `SetWindowTheme` 'DarkMode_Explorer' / 'DarkMode_CFD' on buttons, check boxes, combos, memos, scroll boxes; light: the default look back | white buttons and combos on a dark page looked broken; Core uses the same call |
| Bar series mode | `Mode = smStatistical` on every series (Data and Import) | the series a DataSource adds sit on one category slot; mathematical mode shifted them |
| Round steps | `YValues.NiceBounds` on every series sharing a range | see product bug 1 |
| Series DPI values in the DFM | written as the IDE writes them (fonts -12, spacings, tick sizes, offsets) | see product bug 2 |
| Animation | `Revert := True` + `Animate` in code | `Revert` is public, not published (a form file cannot hold it) |
| Donut legend | the series legend (`Series.Legend.Visible`), the chart legend off | the chart legend lists the series ("Channels"), not the slices |
| Export folder | `TPath.GetTempPath\TMS FNC Chart Export demo` (System.IOUtils.TPath: FMX has a TPath of its own) | the brief: every file goes to a temp folder |
| WEB export | only `SaveToImage` (download); the other buttons hidden in code | WEB has no export window, SVG or clipboard (phase 6d) |
| MidasLib | `{$IFDEF MSWINDOWS}` in FMX; iOS / Android link midas statically, macOS deploys libmidas.dylib | MidasLib exists on Windows only (F1027 / F2613 on osx, ios, android) |
| Export window AV (product bug 5) | the demo keeps its export buttons; no workaround in the demo | the AV is in the product's export window; a tried workaround (`Revert := False` when the animation ends) did not help and was dropped |

## Verification

Harness `~/tms.environment/workspaces/delphi/harness/demos/democheck.py`, `--extra E:/Delphi/tms.fnc.chart-5/Source`,
work and output in a scratch folder (no build in the product checkout).

- Compile: 51 targets ok. FMX Win32 + Win64 + osx64 + osxarm64 + iosarm64 + android64 and VCL Win32 + Win64, each
  for Delphi 13 and Delphi 12, plus the three WEB projects. (FMX Data and Import on osx / ios / android first failed
  on MidasLib: fixed in abe8198, those 8 targets recompiled ok.) WEB: no warning from a demo unit; 8 warnings per
  WEB project from the product's `WEBLib.TMSFNCDefines.inc` (product bug 4).
- Shoot (asis, none, Fluent Light, Fluent Dark), FMX and VCL of every demo: 0 low-contrast flags; every picture
  looked at. Light and dark copies: `E:/Delphi/tms.fnc.chart-5/Tests/output/shots/7-demos/<fmx|vcl>-<demo>-<light|dark>.png`.
- Click-through at 96 and 144 DPI, with the scenarios below (copied into the harness for the run, removed after):
  - Data and Import: FMX 36 steps, VCL 36 steps, 0 errors at both DPIs; FMX 1 warning (Tab key moves no focus).
  - Axes and Interaction: FMX 53 steps, VCL 67 / 84 steps, 0 errors; FMX 144 1 warning (Tab key stays on the theme
    combo).
  - Export and Appearance: 1 error in each of the four runs, the access violation of product bug 5 ("Save as SVG"
    on FMX 96, "Export window..." on FMX 144, VCL 96, VCL 144); repeated twice, same result. The other steps
    0 errors.
  - Nothing clipped at 144 DPI. The VCL 96-DPI runs (emulated on a 144-DPI screen) draw the native texts that
    follow the parent font at two thirds size; at 144 DPI they are right: most likely the harness emulation.
- Brand scan: 0 brand names. No secrets. Export files only to `%TEMP%\TMS FNC Chart Export demo`; nothing prints.

## Product bugs found

1. NiceBounds on one series of a shared range: with `AutoYRange = arCommonZeroBased` on three bar series and
   `YValues.NiceBounds := True` on series 0 only (values up to 254), series 0 draws on 0..300 and series 1 / 2 on
   0..254, so their bars are about 1.18 times too tall against the axis. Expected: the common range is widened once
   for every series that shares it. Workaround in the demo: NiceBounds on every series.
2. VCL series values scaled twice at high DPI when a DFM does not write them: `TTMSFNCChartSerie.Create`
   (VCL.TMSFNCChart.pas) calls `ChangeDPIScale(GetDPIScale(FChart, 96) * 96, 96)` when the chart is not being
   created, and the form's ChangeScale scales the series again. A DFM whose series item holds no font Heights (the
   defaults; IDE-saved forms write them) shows axis texts 2.25 times as big at 144 DPI. Repro: a VCL form at 144
   DPI with a TTMSFNCChart whose DFM has `Series = < item end>` only. Released code has the same.
3. VCL point annotations are not DPI scaled: `TTMSFNCChartAnnotation` fonts, sizes and offsets are not in any
   `ChangeDPIScale`, so at 144 DPI a note's text is two thirds the size of the labels. Repro: VCL at 144 DPI,
   `Chart.Series[0].Points[0].Annotations.Add.Text := 'Note'`.
4. WEB build warnings from the product: `Source/WEBLib.TMSFNCDefines.inc` of Chart has `{$modeswitch
   ignoreattributes}` before `{$WARNINGS OFF}` (Core has them the other way round), so every WEB project that
   compiles the Chart sources gets "Invalid mode switch: ignoreattributes" warnings (8 per demo). The demos
   themselves add none.
5. Access violation in the export window (FMX and VCL) after the chart was exported, intermittent: execution of
   address 3F800000 (a Single 1.0 run as code) or of an address inside the heap. VCL stack (cdb, -GD map):
   `TTMSFNCChartExportWindow.Execute` > `LayoutAt` (VCL.TMSFNCChartEditor.pas:4619) > `TTMSFNCEditorTools.PlaceEditorInput`
   > `PlaceEditorControl` > `TTMSFNCChartExportPreview` SetBounds / RequestAlign (VCL.TMSFNCChartEditor.pas:4037) >
   AlignControls > a jump into `TTMSFNCChart` data (VCL.TMSFNCChart.pas:5673 / 3411): a broken method pointer or a
   stack overwrite. On FMX 96 DPI it also hits `SaveToSVG`. Repro: the Export and Appearance demo (FMX or VCL),
   click "Save as PNG, 800 x 450, 2x sharp", "Save as SVG", "Export window..." (democheck click with the scenario
   below: 4 of 4 runs, twice). Narrower: a probe that calls `TTMSFNCChartExportWindow.Execute(RevenueChart)` on the
   demo's form crashed in 3 of about 15 runs; on a default chart 0 of 6. Not reduced further.

## Open points

- Product bug 5 makes the export window of the Export and Appearance demo crash at times: fix in the product before
  the demos ship, then rerun the click-through of that demo.
- FMX click-through: the Tab key moves no focus (Data and Import) or stays on the theme combo (Axes, 144 DPI):
  warnings only, not looked into.
- macOS: the FMX Data and Import needs libmidas.dylib deployed (a deployment entry in the dproj was not added).
- VCL 96-DPI emulation draws native texts small (see Verification): check once on a real 96-DPI screen.

- VCL scroll bars of the settings scroll box stay light under Fluent Dark (`SetWindowTheme` does not reach the
  scroll bars of a TScrollBox).
- The harness click-through does not enter an FMX TVertScrollBox (its TScrollContent is not a container word), so
  the FMX settings are reached by the scenario only; see the scenarios below.
- `UChartDemoChrome` could serve the D1 demos too (one chrome unit for all Chart demos): for the coordinator.
- The three scenarios below are proposed for `harness/demos/scenarios/<slug>.txt` (the harness is not D2's to
  change).

## Root README lines (for D1)

- **Data and Import** (FMX, VCL, WEB): one chart fed from a dataset with field roles, from CSV text, JSON text and
  arrays; the code and the data it reads beside the chart.
- **Axes and Interaction** (FMX, VCL, WEB): a year of weekly visitors with every axis option (round steps, short
  numbers, calendar steps, logarithmic, axis break, reversed, horizontal), the line options, reference lines, and
  zoom, pan, crosshair, tooltips and the keyboard.
- **Export and Appearance** (FMX, VCL, WEB): a line chart and a donut to export (export window, PNG, SVG,
  clipboard) and to shape (legend, titles, labels, notes, 3D, empty text, animation).

## Released demos these replace (for D1)

- Data and Import: Database Adapter, LoadFromArray (VCL, WEB), LoadFromCSV_Crypto, LoadFromJSON (VCL, WEB).
- Axes and Interaction: Crosshair, Logarithmic, Orientation.
- Export and Appearance: Appearance (colour schemes are themes now), ExportSVG (FMX, VCL).
- Not replaced by D2: Overview (D1's Chart Gallery). LCL stays.

## Candidate lessons

- Pascal string literals with doubled quotes do not survive a bash heredoc edit: edit such lines with the file tools.
- A python `str.replace(s[a:b], new)` with an empty slice inserts `new` between every character: assert the slice
  is not empty (it wrecked a unit once; rewritten from the known content).
- VCL: a series item in a hand-written DFM needs the values the IDE writes (fonts, spacings), else high DPI scales
  them twice.
- A shared FMX demo unit that uses MidasLib guards it with `{$IFDEF MSWINDOWS}`: it does not exist on the other
  platforms.
- democheck compiles wait for a compile slot while a gate runs ("heavy: waiting for a compile slot"): give such a
  run a long timeout, or the next step runs an old exe.

## Proposed scenarios (harness/demos/scenarios)

`data-and-import.txt`:

```
# Data and Import: the field roles on the dataset, a changed row, the kinds, then each source; dark
click|CostLabel
shot|revenue and cost
click|SeriesFieldCombo
key|down
key|enter
shot|one series per channel
click|Change a random row
shot|changed row
click|KindCombo
key|down
key|enter
shot|stacked bars
click|SourceCombo
key|down
key|enter
shot|csv
click|SourceCombo
key|down
key|enter
shot|json
click|SourceCombo
key|down
key|enter
shot|arrays
theme|Fluent Dark
shot|arrays dark
theme|Fluent Light
click|SourceCombo
key|home
key|enter
shot|dataset again
```

`axes-and-interaction.txt`:

```
# Axes and Interaction: the axis options one by one, the line options, crosshair, keys and zoom; dark
click|LogLabel
shot|logarithmic
click|LogLabel
click|BreakLabel
shot|axis break
click|BreakLabel
click|MinorCombo
key|down
key|down
key|enter
shot|minor ticks and grid
click|ReverseXLabel
click|ReverseYLabel
shot|reversed
click|ReverseXLabel
click|ReverseYLabel
click|HorizontalLabel
shot|dates down the side
click|HorizontalLabel
click|CalendarLabel
click|CompactLabel
click|RoundLabel
shot|plain axes
click|CalendarLabel
click|CompactLabel
click|RoundLabel
click|ShapeCombo
key|down
key|enter
shot|smooth
click|GapCombo
key|down
key|enter
shot|missing weeks as zero
click|GapCombo
key|down
key|enter
shot|missing weeks connected
click|Chart
key|right
key|right
shot|keyboard
wheel|Chart
shot|zoomed
dbl|Chart
shot|all weeks
theme|Fluent Dark
shot|dark
theme|Fluent Light
```

`export-and-appearance.txt`:

```
# Export and Appearance: save PNG and SVG (temporary folder), the export window once, legend, titles, labels, look;
# the clipboard is left alone (it is the user's)
skip|Copy to the clipboard
skip|Export window...
click|Save as PNG, 800 x 450, 2x sharp
shot|png saved
click|Save as SVG
shot|svg saved
click|Export window...
wait|1500
shot|export window
key|escape
click|LegendCombo
key|down
key|enter
shot|legend at the right
click|BesideLabel
shot|legend over the plot
click|BesideLabel
click|TitleWrapLabel
click|SubtitleLabel
shot|title without wrap and subtitle
click|TitleWrapLabel
click|SubtitleLabel
click|OverlapCombo
key|up
key|enter
shot|labels show all
theme|Fluent Dark
shot|dark
theme|Fluent Light
```
