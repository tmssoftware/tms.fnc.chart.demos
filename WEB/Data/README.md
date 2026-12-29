# Data

Where the points come from. The WEB projects; the forms are in `Shared Code/Form Unit/Data`.

| Demo | What it shows |
|---|---|
| [Dataset](Dataset/README.md) | A chart on a dataset, bound through its own data source with one series per region or month, or through the database adapter with one series per field. Pick a row, change its figure and the chart follows. |
| [CSV and JSON](CSV%20and%20JSON/README.md) | Fill a chart from CSV text, JSON text or an array of values. Change the text, press Load and the chart shows the new figures. |
| [Live Data](Live%20Data/README.md) | A series that gets new points all the time and keeps the latest ones; the chart waits while the pointer is over it. |
| [Large Data](Large%20Data/README.md) | Up to a million points that are not stored in the chart but asked for in an event, drawn with every point or with only the points that make the shape of the line. The time of the last drawing is shown. On WEB up to 100,000 points. |
