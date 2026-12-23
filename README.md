# TMS FNC Chart demos

Demos of TMS FNC Chart for FMX, VCL and TMS WEB Core. Every demo has one form unit for all frameworks in
`Shared Code/Form Unit/<Demo>` (`UDemo.fmx` for FMX, `UDemo.dfm` for VCL and WEB) and a project per framework in
`FMX/<Demo>`, `VCL/<Demo>` and `WEB/<Demo>`: open the project of your framework and run it. The demos need Delphi,
TMS FNC Core and TMS FNC Chart; the WEB projects also need TMS WEB Core. Every demo switches between Fluent Light and
Fluent Dark. The `LCL` folder holds a demo for Lazarus.

| Demo | What it shows |
|---|---|
| Sales Dashboard | The sales of a year in three charts (revenue per month, orders per quarter, revenue by channel as a donut) with tooltips, keyboard navigation and a legend that hides and shows series; on FMX and VCL the charts explain their trend and suggest the chart type that fits their data, computed from the data, without an AI service. |
| Chart Gallery | Every chart type, picked from a list, with sample data that suits it and a note on when to use it; the chart editor opens on the chart shown. |
| Live Data | A machine monitor fed by a timer: two linked charts keep the latest readings, pause under the pointer and share one tooltip; a range navigator selects the part they show. |
| Data and Import | The same data from a dataset with field roles, from CSV and JSON text and from arrays. |
| Axes and Interaction | Round and calendar axis steps, short numbers, minor ticks, logarithmic and reversed axes, axis breaks, smoothing, gaps, thresholds, reference lines, zoom and pan, crosshair and keyboard navigation. |
| Export and Appearance | Export to an image, SVG and the clipboard, legend placement, titles and subtitles, labels, annotations, 3D, the text without data and animation. |
