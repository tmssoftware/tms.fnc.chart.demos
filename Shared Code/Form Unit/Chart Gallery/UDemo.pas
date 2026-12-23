unit UDemo;

{ TMS FNC Chart - Chart Gallery

  Every chart type of TMS FNC Chart, picked from the list on the left: the chart in UDemo.fmx (FMX) and UDemo.dfm
  (VCL, WEB) holds the look (tooltips, keyboard, interactive legend), the code below the sample data of each type,
  with a note on when the type fits. The button opens the chart editor (TTMSFNCChartEditorDialog) on the chart shown.
  The TTMSFNCThemeManager themes the chart in Fluent Light or Fluent Dark; the panels, labels and the list are the
  framework's own controls, colored from the theme whenever it changes. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, System.Math, Vcl.Controls, Vcl.Forms, Vcl.Graphics, Vcl.StdCtrls, Vcl.ExtCtrls,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCTheme, VCL.TMSFNCChart,
  VCL.TMSFNCChartEditor;
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Math, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.Graphics, FMX.Objects, FMX.Layouts, FMX.StdCtrls, FMX.ListBox, FMX.Controls.Presentation,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCTheme, FMX.TMSFNCChart,
  FMX.TMSFNCChartEditor;
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, Math, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCTheme,
  WEBLib.TMSFNCChart, WEBLib.TMSFNCChartEditor;
  {$ENDIF}

type
  { the parts of the page: a layout and a rectangle on FMX, panels on VCL and WEB }
  {$IFDEF FMX}
  TDemoBox = TLayout;
  TDemoCard = TRectangle;
  {$ELSE}
  TDemoBox = TPanel;
  TDemoCard = TPanel;
  {$ENDIF}

  TForm1 = class(TForm)
    Header: TDemoBox;
    ThemeCombo: TComboBox;
    HeaderText: TDemoBox;
    TitleLabel: TLabel;
    DescriptionLabel: TLabel;
    SettingsPanel: TDemoCard;
    TypeCaption: TLabel;
    EditorButton: TButton;
    NoteLabel: TLabel;
    NoteCaption: TLabel;
    TypeList: TListBox;
    Content: TDemoBox;
    GalleryChart: TTMSFNCChart;
    EditorDialog: TTMSFNCChartEditorDialog;
    ThemeManager: TTMSFNCThemeManager;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure ThemeComboChange(Sender: TObject);
    procedure TypeListChange(Sender: TObject);
    procedure EditorButtonClick(Sender: TObject);
  private
    FFormat: string;
    procedure ThemeChanged(Sender: TObject);
    procedure ShowKind(AIndex: Integer);
    procedure AddKindData(AType: TTMSFNCChartSerieType);
    function NewSerie(AType: TTMSFNCChartSerieType; const AName: string): TTMSFNCChartSerie;
    function AddCategories(AType: TTMSFNCChartSerieType; const AName: string; const AValues: array of Double;
      const ACategories: array of string): TTMSFNCChartSerie;
    function AddXY(AType: TTMSFNCChartSerieType; const AName: string; const AX, AY: array of Double): TTMSFNCChartSerie;
    function AddSlices(AType: TTMSFNCChartSerieType; const AName: string; const AValues: array of Double;
      const ANames: array of string): TTMSFNCChartSerie;
    procedure AddPrices(AType: TTMSFNCChartSerieType);
  end;

var
  Form1: TForm1;

implementation

{$IFDEF FMX}
{$R *.fmx}
{$ELSE}
{$R *.dfm}
{$ENDIF}

type
  { a chart type of the gallery: its name in the list, the title and subtitle of its sample, the format of its values
    in tooltips and labels, and when it fits }
  TGalleryKind = record
    Name: string;
    ChartType: TTMSFNCChartSerieType;
    Title: string;
    Subtitle: string;
    Format: string;
    Note: string;
  end;

const
  CNew = 'New in version 5.0. ';

  CKinds: array[0..24] of TGalleryKind = (
    (Name: 'Line'; ChartType: ctLine; Title: 'Website visitors per month'; Subtitle: 'Thousand visitors';
      Format: '%.0fk';
      Note: 'A line shows how a value changes along an ordered axis such as time; several lines compare trends.'),
    (Name: 'Digital line'; ChartType: ctDigitalLine; Title: 'Electricity price by hour';
      Subtitle: 'EUR per kWh, one day'; Format: '%.2f';
      Note: 'A digital line holds every value until the next one: for prices and states that change in steps.'),
    (Name: 'Area'; ChartType: ctArea; Title: 'Rainfall per month'; Subtitle: 'Millimetres, one year';
      Format: '%.0f mm'; Note: 'An area fills the room under a line: the volume of a single trend stands out.'),
    (Name: 'Stacked area'; ChartType: ctStackedArea; Title: 'Electricity production by source';
      Subtitle: 'GWh per month'; Format: '%.0f GWh';
      Note: 'Stacked areas pile the series on top of each other: the total and the part of every series over time.'),
    (Name: 'Percentage area'; ChartType: ctStackedPercentageArea; Title: 'Share of every source';
      Subtitle: 'Percent of the production per month'; Format: '%.0f GWh';
      Note: 'Every moment adds up to 100 %: the share of every series over time, whatever the total.'),
    (Name: 'Range area'; ChartType: ctRangeArea; Title: 'Sales forecast';
      Subtitle: 'Thousand units: lowest, expected and highest'; Format: '%.0fk';
      Note: CNew + 'A range area fills a band from low to high, with an optional middle line: a forecast with its ' +
      'uncertainty.'),
    (Name: 'Band'; ChartType: ctBand; Title: 'Temperature per month'; Subtitle: 'Lowest and highest, degrees Celsius';
      Format: '%.0f'; Note: 'A band fills between two values of every category, such as the lowest and the highest.'),
    (Name: 'Bar'; ChartType: ctBar; Title: 'Sales per product group'; Subtitle: 'Thousand units';
      Format: '%.0fk'; Note: 'Bars compare the values of categories; side by side they compare series per category.'),
    (Name: 'Stacked bar'; ChartType: ctStackedBar; Title: 'Support tickets per weekday'; Subtitle: 'By priority';
      Format: '%.0f'; Note: 'Stacked bars show the total of every category and the part of every series in it.'),
    (Name: 'Percentage bar'; ChartType: ctStackedPercentageBar; Title: 'Survey answers';
      Subtitle: 'Share of the answers per question'; Format: '%.0f answers';
      Note: 'Every bar is 100 %: it compares the shares within categories of a different size.'),
    (Name: 'Waterfall'; ChartType: ctWaterfall; Title: 'From revenue to profit'; Subtitle: 'Thousand EUR';
      Format: '%.0f';
      Note: CNew + 'A waterfall shows how a start value becomes an end value through rises and falls; a total ' +
      'starts at zero.'),
    (Name: 'Histogram'; ChartType: ctHistogram; Title: 'Order values';
      Subtitle: 'Number of orders per range of the value in EUR'; Format: '%.0f';
      Note: CNew + 'A histogram counts raw values in bins of equal width: the shape of a distribution.'),
    (Name: 'Marker'; ChartType: ctMarker; Title: 'Daily temperature readings'; Subtitle: 'Degrees Celsius at noon';
      Format: '%.1f'; Note: 'Markers show single measurements without a line that suggests values between them.'),
    (Name: 'XY line'; ChartType: ctXYLine; Title: 'Fuel use by speed'; Subtitle: 'Litres per 100 km at km/h';
      Format: '%.1f l';
      Note: 'An XY line joins points at their own X values: the X axis is a scale of numbers, not categories.'),
    (Name: 'XY marker'; ChartType: ctXYMarker; Title: 'Height and weight';
      Subtitle: 'Centimetres and kilograms of 40 people'; Format: '%.0f kg';
      Note: 'A scatter plot shows how two measures relate: every marker is one item at its X and Y values.'),
    (Name: 'Bubble'; ChartType: ctBubble; Title: 'Products by price and rating';
      Subtitle: 'Price in EUR, rating from 1 to 5, the size of a bubble shows the units sold'; Format: '%.1f';
      Note: CNew + 'Bubbles place items by X and Y; the area of a bubble shows a third value.'),
    (Name: 'Pie'; ChartType: ctPie; Title: 'Visits by device'; Subtitle: 'Percent of all visits'; Format: '%.0f %%';
      Note: 'A pie shows the parts of a whole; it reads best with a few slices.'),
    (Name: 'Variable radius pie'; ChartType: ctVariableRadiusPie; Title: 'Sales by region';
      Subtitle: 'The angle shows the sales, the radius the growth'; Format: '%.0fk';
      Note: 'The angle of a slice shows one value, its radius a second one: share and growth in one pie.'),
    (Name: 'Sized pie'; ChartType: ctSizedPie; Title: 'Wind direction'; Subtitle: 'Hours per direction, one month';
      Format: '%.0f h';
      Note: 'Every slice has the same angle and its length shows the value: for directions and cycles.'),
    (Name: 'Funnel'; ChartType: ctFunnel; Title: 'Sales funnel'; Subtitle: 'People per stage, one quarter';
      Format: '%.0n';
      Note: CNew + 'A funnel shows how many remain at every stage, with the share of the first stage.'),
    (Name: 'Spider'; ChartType: ctSpider; Title: 'Two models compared'; Subtitle: 'Score per measure, 0 to 10';
      Format: '%.0f'; Note: 'A spider chart compares several series over the same set of measures.'),
    (Name: 'Heat map'; ChartType: ctHeatMap; Title: 'Visits per hour'; Subtitle: 'Working days, 8:00 to 18:00';
      Format: '%.0f';
      Note: CNew + 'A heat map colors a grid of values: every series is a row, every category a column.'),
    (Name: 'OHLC'; ChartType: ctOHLC; Title: 'Share price'; Subtitle: 'EUR per day, four weeks'; Format: '%.2f';
      Note: 'OHLC bars show the open, high, low and close of every period: the tick on the left is the open, ' +
      'the one on the right the close.'),
    (Name: 'Candlestick'; ChartType: ctCandleStick; Title: 'Share price'; Subtitle: 'EUR per day, four weeks';
      Format: '%.2f'; Note: 'Candlesticks show the same four prices: the body runs from open to close, colored by ' +
      'rise or fall.'),
    (Name: 'Box plot'; ChartType: ctBoxPlot; Title: 'Delivery times per warehouse';
      Subtitle: 'Hours from order to delivery'; Format: '%.0f h';
      Note: 'A box plot sums up a distribution: the box holds the middle half, the line in it is the median, the ' +
      'whiskers reach the lowest and the highest value.')
  );

  { the types whose legend lists the points (slices, stages) instead of the series }
  CSliceKinds = [ctPie, ctVariableRadiusPie, ctSizedPie, ctFunnel];
  { the types whose X axis holds bins or cells }
  CCellKinds = [ctHistogram, ctHeatMap];
  { a spider lets the one behind show through }
  CSpiderOpacity = 0.35;

  CMonths: array[0..11] of string = ('Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov',
    'Dec');
  CDays: array[0..4] of string = ('Mon', 'Tue', 'Wed', 'Thu', 'Fri');

{ a repeatable value between 0 and 1 for sample I: the same sample data on every run and every framework }
function Wiggle(I: Integer): Double;
var
  x: Double;
begin
  x := Abs(Sin(I * 12.9898) * 43758.5453);
  Result := x - Trunc(x);
end;

procedure PaintTexts(const ALabels: array of TLabel; AColor: TTMSFNCGraphicsColor);
var
  I: Integer;
begin
  for I := 0 to High(ALabels) do
    {$IFDEF FMX}
    ALabels[I].TextSettings.FontColor := AColor;
    {$ELSE}
    ALabels[I].Font.Color := AColor;
    {$ENDIF}
end;

{ the panels without a surface of their own show the window background (VCL and WEB; an FMX layout has none) }
procedure PaintBoxes(const ABoxes: array of TDemoBox; AColor: TTMSFNCGraphicsColor);
{$IFNDEF FMX}
var
  I: Integer;
{$ENDIF}
begin
  {$IFNDEF FMX}
  for I := 0 to High(ABoxes) do
    ABoxes[I].Color := AColor;
  {$ENDIF}
end;

procedure PaintCard(ACard: TDemoCard; ATheme: TTMSFNCResolvedTheme);
begin
  {$IFDEF FMX}
  ACard.Fill.Color := ATheme[ttSurface];
  ACard.Stroke.Color := ATheme[ttBorder];
  {$ELSE}
  ACard.Color := ATheme[ttSurface];
  {$ENDIF}
end;

{ the list keeps its platform look on FMX; on VCL and WEB it takes the surface and text colors }
procedure PaintList(AList: TListBox; ATheme: TTMSFNCResolvedTheme);
begin
  {$IFNDEF FMX}
  AList.Color := ATheme[ttSurface];
  AList.Font.Color := ATheme[ttText];
  {$ENDIF}
end;

{$IFDEF VCL}
{ a VCL panel shows its color without the bevel and the parent background (the WEB form file has neither) }
procedure PlainPanels(const APanels: array of TPanel);
var
  I: Integer;
begin
  for I := 0 to High(APanels) do
  begin
    APanels[I].BevelOuter := bvNone;
    APanels[I].ParentBackground := False;
  end;
end;
{$ENDIF}

procedure SetText(ALabel: TLabel; const AText: string);
begin
  {$IFDEF FMX}
  ALabel.Text := AText;
  {$ELSE}
  ALabel.Caption := AText;
  {$ENDIF}
end;

procedure TForm1.FormCreate(Sender: TObject);
var
  I: Integer;
begin
  {$IFDEF VCL}
  PlainPanels([Header, HeaderText, SettingsPanel, Content]);
  {$ENDIF}
  TTMSFNCTheme.AddChangeListener({$IFDEF WEBLIB}@{$ENDIF}ThemeChanged);
  ThemeChanged(nil);
  for I := 0 to High(CKinds) do
    TypeList.Items.Add(CKinds[I].Name);
  TypeList.ItemIndex := 0;
  ShowKind(0);
end;

procedure TForm1.FormDestroy(Sender: TObject);
begin
  TTMSFNCTheme.RemoveChangeListener({$IFDEF WEBLIB}@{$ENDIF}ThemeChanged);
end;

{ the theme }

procedure TForm1.ThemeComboChange(Sender: TObject);
begin
  if ThemeCombo.ItemIndex >= 0 then
    ThemeManager.Theme := ThemeCombo.Items[ThemeCombo.ItemIndex];
end;

{ the panels, labels and the list take the colors of the theme in effect; the combo box shows its name }
procedure TForm1.ThemeChanged(Sender: TObject);
var
  t: TTMSFNCResolvedTheme;
begin
  ThemeCombo.ItemIndex := ThemeCombo.Items.IndexOf(TTMSFNCTheme.Current);
  t := TTMSFNCTheme.Resolve(TTMSFNCTheme.Current);
  if not Assigned(t) then
    Exit;
  PaintBoxes([Header, HeaderText, Content], t[ttWindowBackground]);
  PaintCard(SettingsPanel, t);
  PaintList(TypeList, t);
  PaintTexts([TitleLabel, TypeCaption, NoteCaption, NoteLabel], t[ttText]);
  PaintTexts([DescriptionLabel], t[ttTextSecondary]);
end;

{ the gallery }

procedure TForm1.TypeListChange(Sender: TObject);
begin
  ShowKind(TypeList.ItemIndex);
end;

procedure TForm1.EditorButtonClick(Sender: TObject);
begin
  EditorDialog.Execute;
end;

{ the chart shows the sample of a type: its title, its series and the note on when the type fits }
procedure TForm1.ShowKind(AIndex: Integer);
var
  k: TGalleryKind;
begin
  if (AIndex < 0) or (AIndex > High(CKinds)) then
    Exit;
  k := CKinds[AIndex];
  FFormat := k.Format;
  GalleryChart.BeginUpdate;
  try
    GalleryChart.Series.Clear;
    GalleryChart.Title.Text := k.Title;
    GalleryChart.Title.Subtitle := k.Subtitle;
    GalleryChart.Legend.Visible := not (k.ChartType in CSliceKinds);
    AddKindData(k.ChartType);
  finally
    GalleryChart.EndUpdate;
  end;
  SetText(NoteLabel, k.Note);
end;

{ a series of the sample: the first one draws the axes and the grid, the others share them }
function TForm1.NewSerie(AType: TTMSFNCChartSerieType; const AName: string): TTMSFNCChartSerie;
begin
  Result := GalleryChart.Series.Add;
  Result.ChartType := AType;
  Result.LegendText := AName;
  Result.Labels.Format := FFormat;
  Result.YValues.NiceBounds := True;
  Result.YValues.Decimals := -2;
  if GalleryChart.Series.Count = 1 then
    Result.YGrid.Visible := True
  else
  begin
    Result.XValues.Positions := [];
    Result.YValues.Positions := [];
  end;
end;

{ values per category: every value in the middle of its slot, over the common range of the series; the chart places
  the bins of a histogram (raw values without categories) and the cells of a heat map itself }
function TForm1.AddCategories(AType: TTMSFNCChartSerieType; const AName: string; const AValues: array of Double;
  const ACategories: array of string): TTMSFNCChartSerie;
var
  I: Integer;
begin
  Result := NewSerie(AType, AName);
  if AType in CCellKinds then
    Result.AutoXRange := arEnabled
  else
  begin
    Result.Mode := smStatistical;
    Result.AutoXRange := arCommon;
  end;
  Result.AutoYRange := arCommonZeroBased;
  for I := 0 to High(AValues) do
    if I <= High(ACategories) then
      Result.AddPoint(AValues[I], ACategories[I])
    else
      Result.AddPoint(AValues[I]);
end;

{ values at their own X: both axes are scales of numbers }
function TForm1.AddXY(AType: TTMSFNCChartSerieType; const AName: string; const AX, AY: array of Double):
  TTMSFNCChartSerie;
var
  I: Integer;
begin
  Result := NewSerie(AType, AName);
  Result.AutoXRange := arCommon;
  Result.AutoYRange := arCommon;
  Result.XValues.AutoUnits := True;
  Result.XValues.NiceBounds := True;
  Result.XValues.Decimals := -2;
  Result.XGrid.Visible := True;
  for I := 0 to High(AX) do
    Result.AddXYPoint(AX[I], AY[I]);
end;

{ the parts of a whole: the series lists its slices or stages in its own legend }
function TForm1.AddSlices(AType: TTMSFNCChartSerieType; const AName: string; const AValues: array of Double;
  const ANames: array of string): TTMSFNCChartSerie;
var
  I: Integer;
begin
  Result := NewSerie(AType, AName);
  Result.Legend.Visible := AType <> ctFunnel;
  Result.Labels.Visible := AType = ctFunnel;
  for I := 0 to High(AValues) do
    Result.AddPoint(AValues[I], gcNull, ANames[I]);
end;

{ four weeks of a share price: every day opens at the close of the day before }
procedure TForm1.AddPrices(AType: TTMSFNCChartSerieType);
var
  s: TTMSFNCChartSerie;
  I: Integer;
  open, close: Double;
begin
  s := NewSerie(AType, 'Share');
  s.Mode := smStatistical;
  s.AutoXRange := arCommon;
  close := 42;
  for I := 1 to 20 do
  begin
    open := close;
    close := open + (Wiggle(I) - 0.45) * 3;
    s.AddMultiPoint(open, Max(open, close) + Wiggle(I + 50) * 1.2, Min(open, close) - Wiggle(I + 90) * 1.2, close,
      IntToStr(I));
  end;
end;

{ the sample data of a type }
procedure TForm1.AddKindData(AType: TTMSFNCChartSerieType);
var
  s: TTMSFNCChartSerie;
  p: TTMSFNCChartPoint;
  I, J: Integer;
  x: array of Double;
  y: array of Double;
  hours: array of string;
begin
  case AType of
    ctLine:
    begin
      AddCategories(AType, '2025', [182, 175, 198, 204, 221, 236, 251, 247, 229, 240, 262, 288], CMonths);
      AddCategories(AType, '2026', [205, 199, 224, 231, 246, 268, 284, 279, 258, 271, 296, 321], CMonths);
    end;
    ctDigitalLine:
    begin
      SetLength(hours, 24);
      SetLength(y, 24);
      for I := 0 to 23 do
      begin
        hours[I] := IntToStr(I) + ':00';
        if I < 7 then
          y[I] := 0.21
        else if I < 10 then
          y[I] := 0.34
        else if I < 17 then
          y[I] := 0.27
        else if I < 21 then
          y[I] := 0.38
        else
          y[I] := 0.24;
      end;
      AddCategories(AType, 'Price', y, hours);
    end;
    ctArea:
      AddCategories(AType, 'Rainfall', [74, 58, 61, 49, 57, 72, 80, 77, 69, 83, 88, 85], CMonths);
    ctStackedArea, ctStackedPercentageArea:
    begin
      AddCategories(AType, 'Solar', [12, 19, 31, 44, 56, 61, 63, 55, 40, 27, 15, 10], CMonths);
      AddCategories(AType, 'Wind', [68, 61, 58, 49, 41, 36, 33, 38, 47, 59, 66, 71], CMonths);
      AddCategories(AType, 'Hydro', [30, 31, 34, 38, 40, 37, 33, 29, 27, 28, 29, 31], CMonths);
    end;
    ctRangeArea:
    begin
      s := AddCategories(AType, 'Forecast', [], []);
      s.RangeArea.ShowMiddleLine := True;
      for I := 0 to 11 do
      begin
        p := s.AddPoint(0, CMonths[I]);
        p.YValueMedian := 40 + I * 2.5;
        p.YValueLow := p.YValueMedian - 2 - I * 0.8;
        p.YValueHigh := p.YValueMedian + 2 + I * 1.1;
      end;
    end;
    ctBand:
    begin
      s := AddCategories(AType, 'Temperature', [], []);
      s.AutoYRange := arCommon;
      y := [-1, 0, 3, 6, 10, 13, 15, 15, 12, 8, 4, 1];
      for I := 0 to 11 do
        s.AddSecondPoint(y[I] + 6 + Wiggle(I) * 2, y[I], CMonths[I]);
    end;
    ctBar:
    begin
      AddCategories(AType, '2025', [42, 28, 65, 31, 18], ['Laptops', 'Tablets', 'Phones', 'Monitors', 'Printers']);
      AddCategories(AType, '2026', [47, 25, 71, 36, 15], ['Laptops', 'Tablets', 'Phones', 'Monitors', 'Printers']);
    end;
    ctStackedBar:
    begin
      AddCategories(AType, 'Low', [22, 18, 20, 17, 12], CDays);
      AddCategories(AType, 'Normal', [35, 31, 29, 33, 24], CDays);
      AddCategories(AType, 'High', [8, 11, 7, 9, 6], CDays);
    end;
    ctStackedPercentageBar:
    begin
      AddCategories(AType, 'Agree', [96, 142, 63, 55], ['Price', 'Quality', 'Service', 'Delivery']);
      AddCategories(AType, 'Neutral', [60, 38, 22, 28], ['Price', 'Quality', 'Service', 'Delivery']);
      AddCategories(AType, 'Disagree', [44, 20, 15, 17], ['Price', 'Quality', 'Service', 'Delivery']);
    end;
    ctWaterfall:
    begin
      s := AddCategories(AType, 'Result', [420, -180, -95, -40, 15],
        ['Revenue', 'Cost of goods', 'Salaries', 'Marketing', 'Other income']);
      s.AutoYRange := arEnabledZeroBased;
      s.Labels.Visible := True;
      s.AddPoint(0, 'Profit').Total := True;
    end;
    ctHistogram:
    begin
      SetLength(y, 240);
      for I := 0 to High(y) do
        y[I] := 25 + 15 * (Wiggle(I) + Wiggle(I + 300) + Wiggle(I + 600) + Wiggle(I + 900));
      AddCategories(AType, 'Orders', y, []);
    end;
    ctMarker:
    begin
      SetLength(hours, 30);
      SetLength(y, 30);
      for I := 0 to 29 do
      begin
        hours[I] := IntToStr(I + 1);
        y[I] := 18 + 4 * Sin(I / 5) + (Wiggle(I) - 0.5) * 4;
      end;
      s := AddCategories(AType, 'Temperature', y, hours);
      s.AutoYRange := arCommon;
      s.Markers.Visible := True;
    end;
    ctXYLine:
      AddXY(AType, 'Fuel use', [30, 50, 70, 90, 110, 130, 150], [7.9, 6.1, 5.4, 5.6, 6.4, 7.6, 9.2]);
    ctXYMarker:
    begin
      SetLength(x, 40);
      SetLength(y, 40);
      for I := 0 to 39 do
      begin
        x[I] := Round(155 + Wiggle(I) * 40);
        y[I] := Round(0.9 * (x[I] - 100) + (Wiggle(I + 40) - 0.5) * 20);
      end;
      AddXY(AType, 'People', x, y).Markers.Visible := True;
    end;
    ctBubble:
    begin
      s := AddXY(AType, 'Products', [49, 79, 99, 129, 159, 189, 229, 279], [3.6, 4.2, 3.9, 4.5, 4.1, 4.7, 4.3, 4.8]);
      y := [1200, 2100, 900, 1600, 700, 1100, 400, 300];
      for I := 0 to s.Points.Count - 1 do
        s.Points[I].YValueVariable := y[I];
    end;
    ctPie:
      AddSlices(AType, 'Visits', [52, 39, 9], ['Desktop', 'Mobile', 'Tablet']);
    ctVariableRadiusPie:
    begin
      s := AddSlices(AType, 'Sales', [420, 310, 260, 190], ['North', 'South', 'East', 'West']);
      y := [12, 7, 18, 4];
      for I := 0 to s.Points.Count - 1 do
        s.Points[I].YValueVariable := y[I];
    end;
    ctSizedPie:
      AddSlices(AType, 'Wind', [62, 48, 35, 41, 77, 128, 196, 133], ['N', 'NE', 'E', 'SE', 'S', 'SW', 'W', 'NW']);
    ctFunnel:
      AddSlices(AType, 'Funnel', [12000, 4800, 2100, 1500, 620], ['Visitors', 'Sign-ups', 'Trials', 'Offers',
        'Orders']);
    ctSpider:
    begin
      // stacked: both spiders on the same axes
      s := AddCategories(AType, 'Model A', [8, 6, 7, 9, 5, 6], ['Price', 'Quality', 'Service', 'Delivery', 'Design',
        'Warranty']);
      s.Pie.Stacked := True;
      s.Fill.Opacity := CSpiderOpacity;
      s := AddCategories(AType, 'Model B', [5, 9, 8, 6, 9, 8], ['Price', 'Quality', 'Service', 'Delivery', 'Design',
        'Warranty']);
      s.Pie.Stacked := True;
      s.Fill.Opacity := CSpiderOpacity;
    end;
    ctHeatMap:
    begin
      SetLength(hours, 11);
      SetLength(y, 11);
      for I := 0 to 10 do
        hours[I] := IntToStr(I + 8) + ':00';
      for J := 0 to High(CDays) do
      begin
        for I := 0 to 10 do
          y[I] := Round((40 + 60 * Sin(Pi * I / 10)) * (1 - J * 0.08) + Wiggle(I + J * 11) * 20);
        AddCategories(AType, CDays[J], y, hours);
      end;
    end;
    ctOHLC, ctCandleStick:
      AddPrices(AType);
    ctBoxPlot:
    begin
      // the color and legend text name the five-value overload: on WEB a color is not a number
      s := AddCategories(AType, 'Delivery time', [], []);
      s.AddMultiPoint(12, 20, 26, 33, 48, gcNull, '').XValueText := 'North';
      s.AddMultiPoint(10, 16, 21, 27, 39, gcNull, '').XValueText := 'South';
      s.AddMultiPoint(15, 24, 30, 38, 55, gcNull, '').XValueText := 'East';
      s.AddMultiPoint(9, 14, 18, 23, 31, gcNull, '').XValueText := 'West';
    end;
  end;
end;

end.
