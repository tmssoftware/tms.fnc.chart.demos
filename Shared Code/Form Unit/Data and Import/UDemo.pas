unit UDemo;

{ TMS FNC Chart - Data and Import

  The revenue of a year of three regions and two sales channels, brought into the chart in four ways. The page is
  designed in UDemo.fmx (FMX) and UDemo.dfm (VCL, WEB):
  * Dataset: the chart's DataSource is bound to a client dataset with a row per month, region and channel. The field
    roles (DataOptions) name the category field (Month), the value fields (Revenue, Cost) and the field that splits
    the rows into series (Region or Channel): one series per value of that field. A changed row updates the chart.
  * CSV, JSON and arrays: the revenue per region as text or as arrays, read with LoadFromCSVTextData,
    LoadFromJSONTextData and LoadFromDataArray.
  The box under the chart shows the code and the data the chart reads. The TTMSFNCThemeManager themes the chart in
  Fluent Light or Fluent Dark; UChartDemoChrome colors the panels and labels from the theme whenever it changes. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Types, System.Classes, System.JSON, Vcl.Controls, Vcl.Forms, Vcl.Graphics, Vcl.StdCtrls,
  Vcl.ExtCtrls, Data.DB, Datasnap.DBClient, MidasLib,
  VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl,
  VCL.TMSFNCCustomComponent, VCL.TMSFNCTheme, VCL.TMSFNCChart, UChartDemoChrome;
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.JSON, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.Graphics, FMX.Objects, FMX.Layouts, FMX.StdCtrls, FMX.ListBox, FMX.Memo, FMX.ScrollBox,
  {$IF CompilerVersion >= 34}FMX.Memo.Types,{$ENDIF} FMX.Controls.Presentation, Data.DB, Datasnap.DBClient,
  {$IFDEF MSWINDOWS}MidasLib,{$ENDIF} // iOS and Android link midas statically; macOS deploys libmidas.dylib
  FMX.TMSFNCTypes, FMX.TMSFNCUtils, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl,
  FMX.TMSFNCCustomComponent, FMX.TMSFNCTheme, FMX.TMSFNCChart, UChartDemoChrome;
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Types, Classes, WEBLib.JSON, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls,
  WEBLib.ExtCtrls, DB, WEBLib.CDS,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCUtils, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes,
  WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCCustomComponent, WEBLib.TMSFNCLooks, WEBLib.TMSFNCTheme, WEBLib.TMSFNCChart,
  UChartDemoChrome;
  {$ENDIF}

type
  TForm1 = class(TForm)
    ThemeManager: TTMSFNCThemeManager;
    Orders: TClientDataSet;
    OrdersSource: TDataSource;
    Header: TDemoBar;
    ThemeCombo: TComboBox;
    HeaderTexts: TDemoBar;
    TitleLabel: TLabel;
    DescriptionLabel: TLabel;
    Settings: TDemoBar;
    SettingsScroll: TDemoScroll;
    SourceCaption: TLabel;
    SourceCombo: TComboBox;
    SourceNote: TLabel;
    RolesCaption: TLabel;
    SeriesFieldLabel: TLabel;
    SeriesFieldCombo: TComboBox;
    RevenueRow: TDemoBar;
    RevenueCheck: TCheckBox;
    RevenueLabel: TLabel;
    CostRow: TDemoBar;
    CostCheck: TCheckBox;
    CostLabel: TLabel;
    ChangeRowButton: TButton;
    KindCaption: TLabel;
    KindCombo: TComboBox;
    Content: TDemoBar;
    Chart: TTMSFNCChart;
    DataMemo: TMemo;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure ThemeComboChange(Sender: TObject);
    procedure SourceComboChange(Sender: TObject);
    procedure RolesChange(Sender: TObject);
    procedure CheckLabelClick(Sender: TObject);
    procedure ChangeRowButtonClick(Sender: TObject);
    procedure KindComboChange(Sender: TObject);
    procedure ChartJSONAddSeries(ASender: TObject; ASerie: TTMSFNCChartSerie; ASerieJSONValue: TJSONValue);
  private
    procedure FillOrders;
    procedure ShowSource;
    procedure ShowDataSet;
    procedure LoadCSV;
    procedure LoadJSON;
    procedure LoadArrays;
    procedure ShowKind;
    procedure ShowRoles;
    procedure ThemeChanged(Sender: TObject);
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
  TDemoSource = (dsDataSet, dsCSV, dsJSON, dsArray);

const
  CMonths: array[0..11] of string = ('Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov',
    'Dec');
  CRegions: array[0..2] of string = ('North', 'South', 'West');
  CChannels: array[0..1] of string = ('Online', 'Store');
  { the revenue (thousands) of each region per month }
  CRevenue: array[0..2] of array[0..11] of Integer = (
    (142, 128, 151, 163, 170, 184, 176, 169, 188, 201, 226, 254),
    (118, 112, 125, 139, 152, 171, 188, 192, 166, 149, 158, 187),
    (86, 91, 97, 104, 112, 119, 117, 121, 129, 137, 152, 171));
  { the part of a region's revenue sold online; the rest is sold in the stores }
  COnlineShare: array[0..2] of Double = (0.46, 0.38, 0.55);
  { the cost of the revenue, a part of it }
  CCostShare = 0.64;
  { the chart types of "Show as" }
  CKinds: array[0..2] of TTMSFNCChartSerieType = (ctBar, ctStackedBar, ctLine);
  CNotes: array[TDemoSource] of string = (
    'The chart reads the dataset through its DataSource. Change a row and the chart follows.',
    'The same revenue as CSV text: a column per region, the first line names the series.',
    'The same revenue as JSON: an object per region with its months.',
    'The same revenue as arrays of values and labels, one array per series.');

{ the revenue of region ARegion in month AMonth sold through channel AChannel }
function ChannelRevenue(ARegion, AMonth, AChannel: Integer): Integer;
begin
  Result := Round(CRevenue[ARegion][AMonth] * COnlineShare[ARegion]);
  if AChannel = 1 then
    Result := CRevenue[ARegion][AMonth] - Result;
end;

function CSVText: string;
var
  r, m: Integer;
begin
  Result := 'Month';
  for r := 0 to High(CRegions) do
    Result := Result + ';' + CRegions[r];
  for m := 0 to High(CMonths) do
  begin
    Result := Result + sLineBreak + CMonths[m];
    for r := 0 to High(CRegions) do
      Result := Result + ';' + IntToStr(CRevenue[r][m]);
  end;
end;

function JSONText: string;
var
  r, m: Integer;
  sep: string;
begin
  Result := '{' + sLineBreak + '  "regions": [';
  for r := 0 to High(CRegions) do
  begin
    sep := ',';
    if r = High(CRegions) then
      sep := '';
    Result := Result + sLineBreak + '    { "name": "' + CRegions[r] + '", "months": [';
    for m := 0 to High(CMonths) do
    begin
      Result := Result + sLineBreak + '      { "month": "' + CMonths[m] + '", "revenue": ' + IntToStr(CRevenue[r][m]) +
        ' }';
      if m < High(CMonths) then
        Result := Result + ',';
    end;
    Result := Result + ' ] }' + sep;
  end;
  Result := Result + sLineBreak + '  ]' + sLineBreak + '}';
end;

function MonthLabels: TTMSFNCChartLabelsArray;
var
  m: Integer;
begin
  SetLength(Result, Length(CMonths));
  for m := 0 to High(CMonths) do
    Result[m] := CMonths[m];
end;

function RegionValues(ARegion: Integer): TTMSFNCChartValuesArray;
var
  m: Integer;
begin
  SetLength(Result, Length(CMonths));
  for m := 0 to High(CMonths) do
    Result[m] := CRevenue[ARegion][m];
end;

function ArrayText: string;
var
  r, m: Integer;
begin
  Result := 'for r := 0 to 2 do' + sLineBreak +
    '  Chart.LoadFromDataArray(r, Values[r], nil, Labels).LegendText := Regions[r];' + sLineBreak + sLineBreak +
    'Labels = [';
  for m := 0 to High(CMonths) do
  begin
    if m > 0 then
      Result := Result + ', ';
    Result := Result + '''' + CMonths[m] + '''';
  end;
  Result := Result + ']';
  for r := 0 to High(CRegions) do
  begin
    Result := Result + sLineBreak + 'Values[' + IntToStr(r) + '] = [';
    for m := 0 to High(CMonths) do
    begin
      if m > 0 then
        Result := Result + ', ';
      Result := Result + IntToStr(CRevenue[r][m]);
    end;
    Result := Result + ']  // ' + CRegions[r];
  end;
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  OrderTabs(Self);
  SizeTexts(Self);
  LimitFormSize(Self);
  {$IFDEF VCL}
  DataMemo.ScrollBars := ssVertical;
  {$ENDIF}
  FillOrders;
  ShowSource;
  TTMSFNCTheme.AddChangeListener({$IFDEF WEBLIB}@{$ENDIF}ThemeChanged);
  ThemeChanged(nil);
end;

procedure TForm1.FormDestroy(Sender: TObject);
begin
  TTMSFNCTheme.RemoveChangeListener({$IFDEF WEBLIB}@{$ENDIF}ThemeChanged);
end;

{ the dataset: a row per month, region and channel with the revenue and the cost }
procedure TForm1.FillOrders;
var
  m, r, c, revenue: Integer;
begin
  Orders.FieldDefs.Add('Month', ftString, 3);
  Orders.FieldDefs.Add('Region', ftString, 10);
  Orders.FieldDefs.Add('Channel', ftString, 10);
  Orders.FieldDefs.Add('Revenue', ftFloat);
  Orders.FieldDefs.Add('Cost', ftFloat);
  Orders.CreateDataSet;
  {$IFDEF WEBLIB}
  Orders.Active := True; // CreateDataSet does not open a TMS WEB Core client dataset
  {$ENDIF}
  Orders.DisableControls;
  try
    for m := 0 to High(CMonths) do
      for r := 0 to High(CRegions) do
        for c := 0 to High(CChannels) do
        begin
          revenue := ChannelRevenue(r, m, c);
          Orders.Append;
          Orders.FieldByName('Month').AsString := CMonths[m];
          Orders.FieldByName('Region').AsString := CRegions[r];
          Orders.FieldByName('Channel').AsString := CChannels[c];
          Orders.FieldByName('Revenue').AsFloat := revenue;
          Orders.FieldByName('Cost').AsFloat := Round(revenue * CCostShare);
          Orders.Post;
        end;
    Orders.First;
  finally
    Orders.EnableControls;
  end;
end;

{ the data of the chosen source in the chart, in the chosen kind }
procedure TForm1.ShowSource;
var
  src: TDemoSource;
begin
  src := TDemoSource(SourceCombo.ItemIndex);
  // a chart bound to a data source takes its series from the dataset: release it before loading other data
  if src <> dsDataSet then
    Chart.DataSource := nil;
  case src of
    dsDataSet: ShowDataSet;
    dsCSV: LoadCSV;
    dsJSON: LoadJSON;
    dsArray: LoadArrays;
  end;
  ShowKind;
  SetText(SourceNote, CNotes[src]);
  SeriesFieldCombo.Enabled := src = dsDataSet;
  RevenueCheck.Enabled := src = dsDataSet;
  RevenueLabel.Enabled := src = dsDataSet;
  CostCheck.Enabled := src = dsDataSet;
  CostLabel.Enabled := src = dsDataSet;
  ChangeRowButton.Enabled := src = dsDataSet;
end;

{ the field roles of the settings; the chart reads the dataset again when they change }
procedure TForm1.ShowRoles;
var
  values, rows: string;
begin
  values := '';
  if IsChecked(RevenueCheck) then
    values := 'Revenue';
  if IsChecked(CostCheck) then
  begin
    if values <> '' then
      values := values + ';';
    values := values + 'Cost';
  end;
  Chart.BeginUpdate;
  try
    Chart.DataOptions.CategoryField := 'Month';
    Chart.DataOptions.ValueFields := values;
    Chart.DataOptions.SeriesField := SeriesFieldCombo.Items[SeriesFieldCombo.ItemIndex];
  finally
    Chart.EndUpdate;
  end;

  rows := 'Month;Region;Channel;Revenue;Cost';
  Orders.DisableControls;
  try
    Orders.First;
    while not Orders.Eof do
    begin
      rows := rows + sLineBreak + Orders.FieldByName('Month').AsString + ';' + Orders.FieldByName('Region').AsString +
        ';' + Orders.FieldByName('Channel').AsString + ';' + Orders.FieldByName('Revenue').AsString + ';' +
        Orders.FieldByName('Cost').AsString;
      Orders.Next;
    end;
    Orders.First;
  finally
    Orders.EnableControls;
  end;
  DataMemo.Lines.Text := 'Chart.DataSource := OrdersSource;' + sLineBreak +
    'Chart.DataOptions.CategoryField := ''Month'';' + sLineBreak +
    'Chart.DataOptions.ValueFields := ''' + values + ''';' + sLineBreak +
    'Chart.DataOptions.SeriesField := ''' + Chart.DataOptions.SeriesField + ''';' + sLineBreak + sLineBreak + rows;
end;

procedure TForm1.ShowDataSet;
begin
  ShowRoles;
  Chart.DataSource := OrdersSource;
end;

procedure TForm1.LoadCSV;
var
  text: string;
begin
  text := CSVText;
  // the first line names the series (DefaultLoadOptions.CSVFirstLine = cflFirstLineLabel in the form)
  Chart.LoadFromCSVTextData(text, [1, 2, 3], -1, 0);
  DataMemo.Lines.Text := 'Chart.LoadFromCSVTextData(Text, [1, 2, 3], -1, 0);' + sLineBreak + sLineBreak + text;
end;

procedure TForm1.LoadJSON;
var
  text: string;
begin
  text := JSONText;
  // ChartJSONAddSeries names each series after its region
  Chart.LoadFromJSONTextData(text, 'regions', 'months', 'revenue', '', 'month');
  DataMemo.Lines.Text := 'Chart.LoadFromJSONTextData(Text, ''regions'', ''months'', ''revenue'', '''', ''month'');' +
    sLineBreak + sLineBreak + text;
end;

procedure TForm1.LoadArrays;
var
  r: Integer;
begin
  for r := 0 to High(CRegions) do
    Chart.LoadFromDataArray(r, RegionValues(r), nil, MonthLabels).LegendText := CRegions[r];
  DataMemo.Lines.Text := ArrayText;
end;

procedure TForm1.ChartJSONAddSeries(ASender: TObject; ASerie: TTMSFNCChartSerie; ASerieJSONValue: TJSONValue);
begin
  ASerie.LegendText := TTMSFNCUtils.GetJSONProp(ASerieJSONValue, 'name');
end;

{ every series in the kind of "Show as", a point per category (statistical mode), on round steps: the series share
  one value range (arCommonZeroBased), so each widens it to the same round ends; the first series shows the axes; the
  series read from the data take the modern layout of the chart (ApplyModernLayout) }
procedure TForm1.ShowKind;
var
  I: Integer;
begin
  Chart.BeginUpdate;
  try
    for I := 0 to Chart.Series.Count - 1 do
    begin
      Chart.Series[I].ChartType := CKinds[KindCombo.ItemIndex];
      Chart.Series[I].Mode := smStatistical;
      Chart.Series[I].YValues.NiceBounds := True;
      Chart.Series[I].YValues.Decimals := -2;
    end;
  finally
    Chart.EndUpdate;
  end;
  Chart.ApplyModernLayout;
end;

procedure TForm1.SourceComboChange(Sender: TObject);
begin
  ShowSource;
end;

procedure TForm1.RolesChange(Sender: TObject);
begin
  // at least one value field stays on
  if not IsChecked(RevenueCheck) and not IsChecked(CostCheck) then
  begin
    SetChecked(RevenueCheck, True);
    Exit;
  end;
  ShowRoles;
  ShowKind;
end;

{ a click on the label of a check box toggles it }
procedure TForm1.CheckLabelClick(Sender: TObject);
begin
  ToggleRowCheck(Sender as TLabel);
end;

{ a row of the dataset changes: the chart follows at the post }
procedure TForm1.ChangeRowButtonClick(Sender: TObject);
var
  field: TField;
begin
  Orders.RecNo := 1 + Random(Orders.RecordCount);
  field := Orders.FieldByName('Revenue');
  Orders.Edit;
  field.AsFloat := Round(field.AsFloat * (0.6 + Random * 0.8));
  Orders.Post;
  ShowRoles;
end;

procedure TForm1.KindComboChange(Sender: TObject);
begin
  ShowKind;
end;

procedure TForm1.ThemeComboChange(Sender: TObject);
begin
  ApplyThemeChoice(ThemeCombo, ThemeManager);
end;

{ the panels and labels take the colors of the theme in effect }
procedure TForm1.ThemeChanged(Sender: TObject);
var
  c: TDemoColors;
begin
  if csDestroying in ComponentState then
    Exit;
  c := ThemeColors;
  PaintForm(Self, c);
  PaintBars([Content], c.Window);
  PaintBars([Header, HeaderTexts, Settings, RevenueRow, CostRow], c.Surface);
  PaintTexts([TitleLabel, SourceCaption, RolesCaption, KindCaption, SeriesFieldLabel, RevenueLabel, CostLabel], c.Text);
  PaintTexts([DescriptionLabel, SourceNote], c.Secondary);
  ShowThemeChoice(ThemeCombo);
end;

end.
