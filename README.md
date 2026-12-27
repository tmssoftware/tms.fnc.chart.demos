# TMS FNC Chart demos

Demos of TMS FNC Chart for FMX, VCL and TMS WEB Core. Every demo has one form unit for all frameworks in
`Shared Code/Form Unit/<Demo>` (`UDemo.fmx` for FMX, `UDemo.dfm` for VCL and WEB) and a project per framework in
`FMX/<Demo>`, `VCL/<Demo>` and `WEB/<Demo>`: open the project of your framework and run it. The demos need Delphi,
TMS FNC Core and TMS FNC Chart; the WEB projects also need TMS WEB Core. The theme choice of every demo has Fluent
Light and Fluent Dark, and Themes and Look has every theme. The `LCL` folder holds a demo for Lazarus.

Every demo shows one feature or a few that belong together: the settings on the left, the chart, and the lines of code that
matter below it.

## Look

| Demo | What it shows |
|---|---|
| Chart Gallery | Every chart type, picked from a list, with sample data that suits it and a note on when to use it. |
| Themes and Look | The same data in the modern and in the classic look, side by side, under every theme: rounded corners and the gap between the bars are settings of the modern look. |
| Titles and Legend | A title that wraps, a second line under it, the legend in every place, outside the plot, in rows or in pages, and the text a chart shows when it has no data. |
| Labels and Notes | Values on the points, labels that move apart or hide when they overlap, a note on a point, and the labels of a pie inside or outside it, as values or percentages. |

## Lines and axes

| Demo | What it shows |
|---|---|
| Lines and Gaps | Straight or smooth lines, missing values as a gap, as zero or connected, and another color below a limit. |
| Trend Lines | A moving average, a trend line and a trend channel worked out from the points of a series, and a Pareto line over sorted bars. |
| Reference Lines | Mark a limit with a line, or a good range with a band: the reference lines of the Y axis, with their value and their text. |
| Axis Scales | A linear or logarithmic scale, an axis upside down or with a part left out, round steps, small ticks between them, short numbers and months as steps. |
| Multiple Axes | Bars and a line with a Y axis of their own, on the left or on the right, with a title per axis, or on one scale for both. |

## Interaction

| Demo | What it shows |
|---|---|
| Tooltips and Crosshair | A tooltip per point, a crosshair that follows the pointer or the nearest point, and the arrow keys, Home and End to walk through the points. A button points at the highest value from code. |
| Zoom and Navigator | Zoom with the wheel or by dragging a rectangle, pan with Shift and drag, stay inside the data, and pick the visible part in a range navigator below the chart. |
| Linked Charts | Two charts that share the visible range, the pointer line and one tooltip with the values of both. |
| Click Events | Click a quarter and the second chart shows its months. The list shows the event of every click on a bar, a point or a legend item, with the values your code gets. |

## Data

| Demo | What it shows |
|---|---|
| Dataset | A chart on a dataset, bound through its own data source with one series per region or month, or through the database adapter with one series per field. Pick a row, change its figure and the chart follows. |
| CSV and JSON | Fill a chart from CSV text, JSON text or an array of values. Change the text, press Load and the chart shows the new figures. |
| Live Data | A series that gets new points all the time and keeps the latest ones; the chart waits while the pointer is over it. |
| Large Data | Up to a million points that are not stored in the chart but asked for in an event, drawn with every point or with only the points that make the shape of the line. The time of the last drawing is shown. On WEB up to 100,000 points. |

## Output and customizing

| Demo | What it shows |
|---|---|
| Export | Save the chart as PNG in the size and sharpness you choose, as SVG or as PDF, copy it to the clipboard, or open the ready-made export window. A light picture of a dark chart is possible too. On WEB the PNG is a download and the other ways are not available. |
| Custom Drawing | Bars, axis texts and legend icons drawn by your own code in the events of the chart. Switch one off to see what the chart draws itself. |
| Chart Editor | The chart editor while the application runs, and the settings of the chart saved, loaded and brought back to the start. |
| Explain and Suggest | The chart explains the trend of a series in a sentence and suggests a chart type that suits its data, worked out on this computer without an AI service. Accept, skip or undo a suggestion. |
