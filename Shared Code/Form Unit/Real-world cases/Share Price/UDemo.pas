unit UDemo;

{ TMS FNC Chart - Share Price

  Two years of a made-up share: candles with two averages of the close as lines over them, notes on points and a line
  at the last price, above the volume. Both charts and the range navigator share a TTMSFNCChartLink, so zooming,
  moving and pointing work in all of them; the buttons show a period from code (SetRange). }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Types, System.Classes, Vcl.Controls, Vcl.Forms, Vcl.Graphics, Vcl.StdCtrls, Vcl.ExtCtrls,
  System.Math,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCCustomComponent, VCL.TMSFNCTheme,
  VCL.TMSFNCChart, VCL.TMSFNCChartRangeNavigator, UChartDemoChrome;
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics,
  FMX.Objects, FMX.Layouts, FMX.StdCtrls, FMX.ListBox, FMX.Controls.Presentation, System.Math,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCCustomComponent, FMX.TMSFNCTheme,
  FMX.TMSFNCChart, FMX.TMSFNCChartRangeNavigator, UChartDemoChrome;
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Types, Classes, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls, Math,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCCustomComponent,
  WEBLib.TMSFNCLooks, WEBLib.TMSFNCTheme, WEBLib.TMSFNCChart, WEBLib.TMSFNCChartRangeNavigator, UChartDemoChrome;
  {$ENDIF}

type
  TForm1 = class(TForm)
    Header: TDemoBox;
    ThemeCombo: TComboBox;
    HeaderText: TDemoBox;
    TitleLabel: TLabel;
    DescriptionLabel: TLabel;
    Content: TDemoBox;
    ToolRow: TDemoBox;
    MonthButton: TButton;
    QuarterButton: TButton;
    HalfYearButton: TButton;
    YearButton: TButton;
    AllButton: TButton;
    ShortRow: TDemoBox;
    ShortCheck: TCheckBox;
    ShortLabel: TLabel;
    LongRow: TDemoBox;
    LongCheck: TCheckBox;
    LongLabel: TLabel;
    NotesRow: TDemoBox;
    NotesCheck: TCheckBox;
    NotesLabel: TLabel;
    LogRow: TDemoBox;
    LogCheck: TCheckBox;
    LogLabel: TLabel;
    PriceChart: TTMSFNCChart;
    Navigator: TTMSFNCChartRangeNavigator;
    VolumeChart: TTMSFNCChart;
    ChartLink: TTMSFNCChartLink;
    ThemeManager: TTMSFNCThemeManager;
    procedure FormCreate(Sender: TObject);
    procedure PriceChartRangeChanged(Sender: TObject);
    procedure RangeButtonClick(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure ThemeComboChange(Sender: TObject);
    procedure CheckLabelClick(Sender: TObject);
  private
    FShort: TTMSFNCChartSerie;
    FLong: TTMSFNCChartSerie;
    procedure AddDays;
    function NextWorkingDay(ADay: TDateTime): TDateTime;
    procedure AddVolume(AMillions: Double; const ADay: string; ARise: Boolean);
    procedure AddNews;
    function AddAverage(ADays: Integer; AColor: TTMSFNCGraphicsColor): TTMSFNCChartSerie;
    procedure ShowDays(ACount: Integer);
    procedure ApplySettings;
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
  { something that happened on a day }
  TNews = record
    Day: Integer;
    Text: string;
  end;

const
  CDays = 520;
  CFirstPrice = 62;
  CShortDays = 20;
  CLongDays = 50;
  CLineWidth = 2;
  { the price axis starts and ends at a multiple of this }
  CPriceStep = 5;
  { the logarithmic price axis numbers the tens below 100 }
  CLogStep = 0.1;
  CNews: array[0..3] of TNews = ((Day: 96; Text: 'New factory'), (Day: 238; Text: 'Dividend'),
    (Day: 402; Text: 'Results'), (Day: 478; Text: 'Dividend'));

procedure TForm1.FormCreate(Sender: TObject);
begin
  PriceChart.BeginUpdate;
  VolumeChart.BeginUpdate;
  try
    AddDays;
    AddNews;
    FShort := AddAverage(CShortDays, gcDodgerBlue);
    FLong := AddAverage(CLongDays, gcMediumPurple);
  finally
    VolumeChart.EndUpdate;
    PriceChart.EndUpdate;
  end;
  ApplySettings;
  StartDemo(Self, ThemeCombo);
  ShowDays(QuarterButton.Tag);
end;

{ two years of working days: a day opens at the close of the day before }
procedure TForm1.AddDays;
var
  I: Integer;
  day: TDateTime;
  open, close, top, bottom: Double;
  s: TTMSFNCChartSerie;
begin
  s := PriceChart.Series[0];
  day := EncodeDate(2025, 1, 1);
  close := CFirstPrice;
  for I := 0 to CDays - 1 do
  begin
    open := close;
    close := open * (1 + (SampleValue(I) - 0.48) * 0.045);
    top := Max(open, close) * (1 + SampleValue(I + 1000) * 0.012);
    bottom := Min(open, close) * (1 - SampleValue(I + 2000) * 0.012);
    s.AddMultiPoint(open, top, bottom, close, FormatDateTime('d mmm yyyy', day));
    AddVolume(1.5 + 3 * SampleValue(I + 3000) + 40 * Abs(close / open - 1), FormatDateTime('d mmm yyyy', day),
      close >= open);
    day := NextWorkingDay(day);
  end;
  s.YValues.ReferenceLines.AddLine(close, Format('Last %.2f', [close]));
end;

function TForm1.NextWorkingDay(ADay: TDateTime): TDateTime;
begin
  Result := ADay + 1;
  while DayOfWeek(Result) in [1, 7] do
    Result := Result + 1;
end;

{ the volume of a day, in the color of its candle }
procedure TForm1.AddVolume(AMillions: Double; const ADay: string; ARise: Boolean);
begin
  if ARise then
    VolumeChart.Series[0].AddPoint(AMillions, ADay, PriceChart.Series[0].MultiPoint.IncreaseFillColor)
  else
    VolumeChart.Series[0].AddPoint(AMillions, ADay, PriceChart.Series[0].MultiPoint.DecreaseFillColor);
end;

procedure TForm1.AddNews;
var
  I: Integer;
begin
  for I := 0 to High(CNews) do
    PriceChart.Series[0].Points[CNews[I].Day].Annotations.Add.Text := CNews[I].Text;
end;

{ the average close of the last ADays days, as a line over the candles }
function TForm1.AddAverage(ADays: Integer; AColor: TTMSFNCGraphicsColor): TTMSFNCChartSerie;
var
  I: Integer;
  sum: Double;
begin
  Result := PriceChart.Series.Add;
  Result.ChartType := ctXYLine;
  Result.Mode := smStatistical;
  Result.AutoXRange := arCommon;
  Result.AutoYRange := arDisabled;
  Result.XValues.Positions := [];
  Result.YValues.Positions := [];
  Result.Stroke.Color := AColor;
  Result.Stroke.Width := CLineWidth;
  Result.Smoothing := clsSpline;
  Result.LegendText := 'Average of ' + IntToStr(ADays) + ' days';
  Result.Labels.Format := '%.2f';
  sum := 0;
  for I := 0 to CDays - 1 do
  begin
    sum := sum + PriceChart.Series[0].Points[I].YValueClose;
    if I >= ADays then
      sum := sum - PriceChart.Series[0].Points[I - ADays].YValueClose;
    if I >= ADays - 1 then
      Result.AddXYPoint(I, sum / ADays);
  end;
end;

{ the last days, up to today; a candle has half a unit on both sides }
procedure TForm1.ShowDays(ACount: Integer);
begin
  ChartLink.SetRange(CDays - ACount - 0.5, CDays - 0.5);
end;

{ the price axis fits the days the chart shows }
procedure TForm1.PriceChartRangeChanged(Sender: TObject);
var
  first, last, bottom, top: Double;
  I: Integer;
  p: TTMSFNCChartPoint;
begin
  if not ChartLink.GetRange(first, last) then
    Exit;
  bottom := MaxDouble;
  top := 0;
  for I := Max(0, Floor(first)) to Min(CDays - 1, Ceil(last)) do
  begin
    p := PriceChart.Series[0].Points[I];
    bottom := Min(bottom, p.YValueLow);
    top := Max(top, p.YValueHigh);
  end;
  PriceChart.BeginUpdate;
  try
    for I := 0 to PriceChart.Series.Count - 1 do
    begin
      PriceChart.Series[I].MinY := Floor(bottom / CPriceStep) * CPriceStep;
      PriceChart.Series[I].MaxY := Ceil(top / CPriceStep) * CPriceStep;
    end;
  finally
    PriceChart.EndUpdate;
  end;
end;

procedure TForm1.RangeButtonClick(Sender: TObject);
begin
  ShowDays((Sender as TButton).Tag);
end;

procedure TForm1.ApplySettings;
var
  I: Integer;
begin
  PriceChart.BeginUpdate;
  try
    FShort.Visible := IsChecked(ShortCheck);
    FLong.Visible := IsChecked(LongCheck);
    for I := 0 to High(CNews) do
      PriceChart.Series[0].Points[CNews[I].Day].Annotations[0].Visible := IsChecked(NotesCheck);
    for I := 0 to PriceChart.Series.Count - 1 do
      PriceChart.Series[I].LogarithmicY := IsChecked(LogCheck);
    PriceChart.Series[0].YValues.MinorUnit := CLogStep * Ord(IsChecked(LogCheck));
  finally
    PriceChart.EndUpdate;
  end;
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  ApplySettings;
end;

{ a click on the label of a check box toggles it }
procedure TForm1.CheckLabelClick(Sender: TObject);
begin
  ToggleRowCheck(Sender as TLabel);
end;

procedure TForm1.ThemeComboChange(Sender: TObject);
begin
  ApplyThemeChoice(ThemeCombo, ThemeManager);
end;

end.
