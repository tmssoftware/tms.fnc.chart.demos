# TMS FNC Chart demos

Demos of TMS FNC Chart for FMX, VCL and TMS WEB Core, in groups: `<framework>/<group>/<demo>`. Open the project of your
framework and run it. A demo has one form unit for all frameworks in `Shared Code/Form Unit/<group>/<demo>` (`UDemo.fmx`
for FMX, `UDemo.dfm` for VCL and WEB). The demos need Delphi, TMS FNC Core and TMS FNC Chart; the WEB projects also need
TMS WEB Core. The theme choice of every demo has Fluent Light and Fluent Dark, and Themes and Look has every theme. The
`LCL` folder holds a demo for Lazarus.

A feature demo shows one feature or a few that belong together: the settings on the left, the chart, and the lines of code
that matter below it. The real-world cases are small applications in which several features work together.

## Look

How a chart looks.

| Demo | What it shows | For |
|---|---|---|
| [Chart Gallery](FMX/Look/Chart%20Gallery/README.md) | Every chart type, picked from a list, with sample data that suits it and a note on when to use it. | FMX, VCL, WEB |
| [Themes and Look](FMX/Look/Themes%20and%20Look/README.md) | The same data in the modern and in the classic look, side by side, under every theme: rounded corners and the gap between the bars are settings of the modern look. | FMX, VCL, WEB |
| [Titles and Legend](FMX/Look/Titles%20and%20Legend/README.md) | A title that wraps, a second line under it, the legend in every place, outside the plot, in rows or in pages, and the text a chart shows when it has no data. | FMX, VCL, WEB |
| [Labels and Notes](FMX/Look/Labels%20and%20Notes/README.md) | Values on the points, labels that move apart or hide when they overlap, a note on a point, and the labels of a pie inside or outside it, as values or percentages. | FMX, VCL, WEB |

## Lines and axes

Lines, limits and scales.

| Demo | What it shows | For |
|---|---|---|
| [Lines and Gaps](FMX/Lines%20and%20axes/Lines%20and%20Gaps/README.md) | Straight or smooth lines, missing values as a gap, as zero or connected, and another color below a limit. | FMX, VCL, WEB |
| [Trend Lines](FMX/Lines%20and%20axes/Trend%20Lines/README.md) | A moving average, a trend line and a trend channel worked out from the points of a series, and a Pareto line over sorted bars. | FMX, VCL, WEB |
| [Reference Lines](FMX/Lines%20and%20axes/Reference%20Lines/README.md) | Mark a limit with a line, or a good range with a band: the reference lines of the Y axis, with their value and their text. | FMX, VCL, WEB |
| [Axis Scales](FMX/Lines%20and%20axes/Axis%20Scales/README.md) | A linear or logarithmic scale, an axis upside down or with a part left out, round steps, small ticks between them, short numbers and months as steps. | FMX, VCL, WEB |
| [Multiple Axes](FMX/Lines%20and%20axes/Multiple%20Axes/README.md) | Bars and a line with a Y axis of their own, on the left or on the right, with a title per axis, or on one scale for both. | FMX, VCL, WEB |

## Interaction

What a chart does under the pointer.

| Demo | What it shows | For |
|---|---|---|
| [Tooltips and Crosshair](FMX/Interaction/Tooltips%20and%20Crosshair/README.md) | A tooltip per point, a crosshair that follows the pointer or the nearest point, and the arrow keys, Home and End to walk through the points. A button points at the highest value from code. | FMX, VCL, WEB |
| [Zoom and Navigator](FMX/Interaction/Zoom%20and%20Navigator/README.md) | Zoom with the wheel or by dragging a rectangle, pan with Shift and drag, stay inside the data, and pick the visible part in a range navigator below the chart. | FMX, VCL, WEB |
| [Linked Charts](FMX/Interaction/Linked%20Charts/README.md) | Two charts that share the visible range, the pointer line and one tooltip with the values of both. | FMX, VCL, WEB |
| [Click Events](FMX/Interaction/Click%20Events/README.md) | Click a quarter and the second chart shows its months. The list shows the event of every click on a bar, a point or a legend item, with the values your code gets. | FMX, VCL, WEB |

## Data

Where the points come from.

| Demo | What it shows | For |
|---|---|---|
| [Dataset](FMX/Data/Dataset/README.md) | A chart on a dataset, bound through its own data source with one series per region or month, or through the database adapter with one series per field. Pick a row, change its figure and the chart follows. | FMX, VCL, WEB |
| [CSV and JSON](FMX/Data/CSV%20and%20JSON/README.md) | Fill a chart from CSV text, JSON text or an array of values. Change the text, press Load and the chart shows the new figures. | FMX, VCL, WEB |
| [Live Data](FMX/Data/Live%20Data/README.md) | A series that gets new points all the time and keeps the latest ones; the chart waits while the pointer is over it. | FMX, VCL, WEB |
| [Large Data](FMX/Data/Large%20Data/README.md) | Up to a million points that are not stored in the chart but asked for in an event, drawn with every point or with only the points that make the shape of the line. The time of the last drawing is shown. On WEB up to 100,000 points. | FMX, VCL, WEB |

## Output and customizing

Files, your own drawing, the editor and explanations.

| Demo | What it shows | For |
|---|---|---|
| [Export](FMX/Output%20and%20customizing/Export/README.md) | Save the chart as PNG in the size and sharpness you choose, as SVG or as PDF, copy it to the clipboard, or open the ready-made export window. A light picture of a dark chart is possible too. On WEB the PNG is a download and the other ways are not available. | FMX, VCL, WEB |
| [Custom Drawing](FMX/Output%20and%20customizing/Custom%20Drawing/README.md) | Bars, axis texts and legend icons drawn by your own code in the events of the chart. Switch one off to see what the chart draws itself. | FMX, VCL, WEB |
| [Chart Editor](FMX/Output%20and%20customizing/Chart%20Editor/README.md) | The chart editor while the application runs, and the settings of the chart saved, loaded and brought back to the start. | FMX, VCL, WEB |
| [Explain and Suggest](FMX/Output%20and%20customizing/Explain%20and%20Suggest/README.md) | The chart explains the trend of a series in a sentence and suggests a chart type that suits its data, worked out on this computer without an AI service. Accept, skip or undo a suggestion. | FMX, VCL |

## Real-world cases

Small applications in which several features work together.

| Demo | What it shows | For |
|---|---|---|
| [Sales Dashboard](FMX/Real-world%20cases/Sales%20Dashboard/README.md) | A furniture shop in one window: four figures with a small line, the revenue per month with a goal, the channels and the products. Click a month and everything shows that month; the trend is explained in words and the chart saved as PDF (not on WEB). | FMX, VCL, WEB |
| [Machine Monitor](FMX/Real-world%20cases/Machine%20Monitor/README.md) | A press that reports its temperature and vibration twice a second: two linked charts with limits and a good range, the last half hour in a range navigator, and a list of alarms. Click an alarm to go there. | FMX, VCL, WEB |
| [Share Price](FMX/Real-world%20cases/Share%20Price/README.md) | Two years of a made-up share: candles with averages, notes and the last price, and the volume below. Pick a period with a button, the wheel or the range navigator; a logarithmic scale is one click. | FMX, VCL, WEB |
