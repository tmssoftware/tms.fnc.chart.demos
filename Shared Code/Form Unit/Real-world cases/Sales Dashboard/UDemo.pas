unit UDemo;

{ TMS FNC Chart - Sales Dashboard

  A dashboard of a furniture shop: four figures with a small line (charts without axes, title and legend), the revenue
  as stacked bars with a goal (YValues.ReferenceLines) and the chosen month (a band in XValues.ReferenceLines), the
  channels as a donut and the products as horizontal bars (Orientation). A click on a bar (OnSerieBarClick) shows its
  month everywhere. TTMSFNCChartAI puts the trend in words on this computer, and TTMSFNCChartPDFIO saves the chart; on
  WEB both are left out. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Types, System.Classes, Vcl.Controls, Vcl.Forms, Vcl.Graphics, Vcl.StdCtrls, Vcl.ExtCtrls,
  System.IOUtils,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCCustomComponent, VCL.TMSFNCTheme,
  VCL.TMSFNCChart, VCL.TMSFNCChartPDFIO, VCL.TMSFNCAICompanion, VCL.TMSFNCChartAI, UChartDemoChrome;
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics,
  FMX.Objects, FMX.Layouts, FMX.StdCtrls, FMX.ListBox, FMX.Controls.Presentation, System.IOUtils,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCCustomComponent, FMX.TMSFNCTheme,
  FMX.TMSFNCChart, FMX.TMSFNCChartPDFIO, FMX.TMSFNCAICompanion, FMX.TMSFNCChartAI, UChartDemoChrome;
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Types, Classes, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCCustomComponent,
  WEBLib.TMSFNCLooks, WEBLib.TMSFNCTheme, WEBLib.TMSFNCChart, UChartDemoChrome;
  {$ENDIF}

type
  TForm1 = class(TForm)
    Header: TDemoBox;
    ThemeCombo: TComboBox;
    YearCombo: TComboBox;
    HeaderText: TDemoBox;
    TitleLabel: TLabel;
    DescriptionLabel: TLabel;
    Content: TDemoBox;
    FigureRow: TDemoBox;
    RevenueCard: TDemoCard;
    RevenueCaption: TLabel;
    RevenueRow: TDemoBox;
    RevenueValue: TLabel;
    RevenueChange: TLabel;
    RevenueSpark: TTMSFNCChart;
    OrdersCard: TDemoCard;
    OrdersCaption: TLabel;
    OrdersRow: TDemoBox;
    OrdersValue: TLabel;
    OrdersChange: TLabel;
    OrdersSpark: TTMSFNCChart;
    AverageCard: TDemoCard;
    AverageCaption: TLabel;
    AverageRow: TDemoBox;
    AverageValue: TLabel;
    AverageChange: TLabel;
    AverageSpark: TTMSFNCChart;
    ReturnedCard: TDemoCard;
    ReturnedCaption: TLabel;
    ReturnedRow: TDemoBox;
    ReturnedValue: TLabel;
    ReturnedChange: TLabel;
    ReturnedSpark: TTMSFNCChart;
    BottomRow: TDemoBox;
    ProductChart: TTMSFNCChart;
    WordsCard: TDemoCard;
    WordsCaption: TLabel;
    WordsButtons: TDemoBox;
    ExplainButton: TButton;
    PDFButton: TButton;
    WordsNote: TLabel;
    WordsText: TLabel;
    MiddleRow: TDemoBox;
    ChannelChart: TTMSFNCChart;
    RevenueChart: TTMSFNCChart;
    ThemeManager: TTMSFNCThemeManager;
    procedure FormCreate(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure RevenueChartSerieBarClick(Sender: TObject; APoint: TTMSFNCChartPoint);
    procedure YearComboChange(Sender: TObject);
    procedure ExplainButtonClick(Sender: TObject);
    procedure PDFButtonClick(Sender: TObject);
    procedure ThemeComboChange(Sender: TObject);
  private
    FMonth: Integer;
    {$IFNDEF WEBLIB}
    FChartAI: TTMSFNCChartAI;
    {$ENDIF}
    function Revenue(ARegion, AMonth: Integer): Integer;
    function TotalRevenue(AMonth: Integer): Integer;
    function Orders(AMonth: Integer): Integer;
    function PartOfMonth(AShare, AIndex: Integer): Double;
    procedure ShowYear;
    procedure ClearSparks(const ACharts: array of TTMSFNCChart);
    procedure ShowMonth(AMonth: Integer);
    procedure ShowFigure(AValue, AChange: TLabel; const AFormat: string; ANow, ABefore: Double; AMoreIsGood: Boolean);
    procedure MarkMonth;
    procedure ShowParts;
  end;

var
  Form1: TForm1;

implementation

{$IFDEF FMX}
{$R *.fmx}
{$ELSE}
{$R *.dfm}
{$ENDIF}

const
  CMonths: array[0..11] of string = ('January', 'February', 'March', 'April', 'May', 'June', 'July', 'August',
    'September', 'October', 'November', 'December');
  CChannels: array[0..3] of string = ('Web', 'Shops', 'Direct', 'Other');
  CProducts: array[0..4] of string = ('Rugs', 'Shelves', 'Tables', 'Chairs', 'Desk lamps');
  { the revenue (thousands) of the regions per month }
  CRevenue: array[0..2] of array[0..11] of Integer = (
    (212, 226, 241, 255, 270, 289, 301, 283, 318, 334, 352, 371),
    (168, 172, 181, 178, 192, 204, 212, 199, 221, 229, 240, 246),
    (121, 128, 125, 134, 140, 146, 153, 149, 158, 164, 171, 179));
  { 2025 and 2026: the average order and the percentage of the orders that came back }
  CAverage: array[0..1] of array[0..11] of Integer = (
    (101, 103, 102, 104, 106, 105, 107, 106, 108, 107, 109, 110),
    (108, 112, 111, 115, 114, 117, 116, 119, 118, 121, 122, 123));
  CReturned: array[0..1] of array[0..11] of Double = (
    (3.6, 3.7, 3.5, 3.6, 3.4, 3.5, 3.3, 3.4, 3.3, 3.2, 3.3, 3.2),
    (3.1, 3.0, 3.2, 2.9, 3.0, 2.8, 3.0, 3.1, 3.0, 3.1, 3.3, 3.4));
  { the revenue of 2025 and 2026 as a part of the values above }
  CYearShare: array[0..1] of Double = (0.88, 1);
  { the parts of the month, in percent; they move a little from month to month }
  CChannelShare: array[0..3] of Integer = (42, 26, 18, 14);
  CProductShare: array[0..4] of Integer = (10, 13, 18, 23, 25);
  CShareSwing = 3;
  { the space between the figures }
  CFigureSpace = 12;
  CFolder = 'TMS FNC Chart Sales Dashboard demo';

procedure TForm1.FormCreate(Sender: TObject);
begin
  {$IFDEF WEBLIB}
  WordsButtons.Visible := False;
  WordsNote.Visible := False;
  {$ELSE}
  FChartAI := TTMSFNCChartAI.Create(Self);
  FChartAI.Surfaces := [];
  FChartAI.Target := RevenueChart;
  {$ENDIF}
  FMonth := 9;
  ShowYear;
  StartDemo(Self, ThemeCombo);
  FormResize(Self);
end;

{ the four figures share the width of the window }
procedure TForm1.FormResize(Sender: TObject);
var
  w: Integer;
begin
  if csLoading in ComponentState then
    Exit;
  w := Round((FigureRow.Width - 3 * CFigureSpace) / 4);
  RevenueCard.Width := w;
  OrdersCard.Width := w;
  AverageCard.Width := w;
end;

{ the figures of a month in the chosen year }

function TForm1.Revenue(ARegion, AMonth: Integer): Integer;
begin
  Result := Round(CRevenue[ARegion][AMonth] * CYearShare[YearCombo.ItemIndex]);
end;

function TForm1.TotalRevenue(AMonth: Integer): Integer;
begin
  Result := Revenue(0, AMonth) + Revenue(1, AMonth) + Revenue(2, AMonth);
end;

function TForm1.Orders(AMonth: Integer): Integer;
begin
  Result := Round(TotalRevenue(AMonth) * 1000 / CAverage[YearCombo.ItemIndex][AMonth]);
end;

{ the part of the month a channel or a product has: what one of a pair wins, the other one loses }
function TForm1.PartOfMonth(AShare, AIndex: Integer): Double;
var
  swing: Double;
begin
  swing := CShareSwing * Sin(FMonth + AIndex div 2);
  if Odd(AIndex) then
    swing := -swing;
  Result := AShare + swing;
end;

{ the charts }

procedure TForm1.ShowYear;
var
  m, r: Integer;
begin
  RevenueChart.BeginUpdate;
  try
    for r := 0 to High(CRevenue) do
    begin
      RevenueChart.Series[r].Points.Clear;
      for m := 0 to High(CMonths) do
        RevenueChart.Series[r].AddPoint(Revenue(r, m), Copy(CMonths[m], 1, 3));
    end;
  finally
    RevenueChart.EndUpdate;
  end;
  ClearSparks([RevenueSpark, OrdersSpark, AverageSpark, ReturnedSpark]);
  for m := 0 to High(CMonths) do
  begin
    RevenueSpark.Series[0].AddPoint(TotalRevenue(m), CMonths[m]);
    OrdersSpark.Series[0].AddPoint(Orders(m), CMonths[m]);
    AverageSpark.Series[0].AddPoint(CAverage[YearCombo.ItemIndex][m], CMonths[m]);
    ReturnedSpark.Series[0].AddPoint(CReturned[YearCombo.ItemIndex][m], CMonths[m]);
  end;
  ShowMonth(FMonth);
end;

procedure TForm1.ClearSparks(const ACharts: array of TTMSFNCChart);
var
  I: Integer;
begin
  for I := 0 to High(ACharts) do
    ACharts[I].Series[0].Points.Clear;
end;

{ every part of the window shows the month }
procedure TForm1.ShowMonth(AMonth: Integer);
var
  before, year: Integer;
begin
  FMonth := AMonth;
  year := YearCombo.ItemIndex;
  before := AMonth - 1;
  // the first month is compared with itself: no change
  if before < 0 then
    before := 0;
  SetText(RevenueCaption, 'Revenue in ' + CMonths[AMonth]);
  ShowFigure(RevenueValue, RevenueChange, '%.0fk', TotalRevenue(AMonth), TotalRevenue(before), True);
  ShowFigure(OrdersValue, OrdersChange, '%.0n', Orders(AMonth), Orders(before), True);
  ShowFigure(AverageValue, AverageChange, '%.0f', CAverage[year][AMonth], CAverage[year][before], True);
  ShowFigure(ReturnedValue, ReturnedChange, '%.1f%%', CReturned[year][AMonth], CReturned[year][before], False);
  MarkMonth;
  ShowParts;
  SetText(WordsText, CMonths[AMonth] + ' brought in ' + IntToStr(TotalRevenue(AMonth)) + ' thousand with ' +
    Format('%.0n', [1.0 * Orders(AMonth)]) +
    ' orders. North sold the most: ' + IntToStr(Revenue(0, AMonth)) + ' thousand.');
end;

{ a figure and its change since the month before, in the color of good or bad news }
procedure TForm1.ShowFigure(AValue, AChange: TLabel; const AFormat: string; ANow, ABefore: Double;
  AMoreIsGood: Boolean);
var
  change: Double;
begin
  SetText(AValue, Format(AFormat, [ANow]));
  change := (ANow / ABefore - 1) * 100;
  if Abs(change) < 0.05 then
  begin
    SetText(AChange, 'the same');
    SetTone(AChange, dtSecondary);
  end
  else if change > 0 then
  begin
    SetText(AChange, Format('+%.1f%%', [change]));
    SetTone(AChange, GoodOrBad(AMoreIsGood));
  end
  else
  begin
    SetText(AChange, Format('%.1f%%', [change]));
    SetTone(AChange, GoodOrBad(not AMoreIsGood));
  end;
end;

{ a band behind the bars of the month: the bars are at 0, 1, 2 and so on }
procedure TForm1.MarkMonth;
var
  bands: TTMSFNCChartReferenceLines;
begin
  bands := RevenueChart.Series[0].XValues.ReferenceLines;
  RevenueChart.BeginUpdate;
  try
    bands.Clear;
    bands.AddBand(FMonth - 0.5, FMonth + 0.5);
  finally
    RevenueChart.EndUpdate;
  end;
end;

{ the channels and the products of the month }
procedure TForm1.ShowParts;
var
  I: Integer;
begin
  ChannelChart.BeginUpdate;
  ProductChart.BeginUpdate;
  try
    ChannelChart.Title.Text := CMonths[FMonth] + ' by channel';
    ChannelChart.Series[0].Points.Clear;
    for I := 0 to High(CChannels) do
      ChannelChart.Series[0].AddPoint(PartOfMonth(CChannelShare[I], I), gcNull, CChannels[I]);
    ProductChart.Title.Text := CMonths[FMonth] + ' by product';
    ProductChart.Series[0].Points.Clear;
    for I := 0 to High(CProducts) do
      ProductChart.Series[0].AddPoint(Round(TotalRevenue(FMonth) * PartOfMonth(CProductShare[I], I) / 100),
        CProducts[I]);
  finally
    ProductChart.EndUpdate;
    ChannelChart.EndUpdate;
  end;
end;

procedure TForm1.RevenueChartSerieBarClick(Sender: TObject; APoint: TTMSFNCChartPoint);
begin
  ShowMonth(APoint.Index);
end;

procedure TForm1.YearComboChange(Sender: TObject);
begin
  ShowYear;
end;

{ the trend in words and the chart as a file: not on WEB }

procedure TForm1.ExplainButtonClick(Sender: TObject);
begin
  {$IFNDEF WEBLIB}
  FChartAI.ExplainTrend(RevenueChart.Series[0]);
  SetText(WordsText, FChartAI.StatusText);
  {$ENDIF}
end;

procedure TForm1.PDFButtonClick(Sender: TObject);
{$IFNDEF WEBLIB}
var
  folder: string;
  pdf: TTMSFNCChartPDFIO;
{$ENDIF}
begin
  {$IFNDEF WEBLIB}
  folder := System.IOUtils.TPath.Combine(System.IOUtils.TPath.GetTempPath, CFolder);
  ForceDirectories(folder);
  pdf := TTMSFNCChartPDFIO.Create(Self);
  try
    pdf.Chart := RevenueChart;
    pdf.Save(System.IOUtils.TPath.Combine(folder, 'revenue.pdf'));
  finally
    pdf.Free;
  end;
  SetText(WordsText, 'Saved revenue.pdf in "' + CFolder + '" in the temporary folder.');
  {$ENDIF}
end;

procedure TForm1.ThemeComboChange(Sender: TObject);
begin
  ApplyThemeChoice(ThemeCombo, ThemeManager);
end;

end.
