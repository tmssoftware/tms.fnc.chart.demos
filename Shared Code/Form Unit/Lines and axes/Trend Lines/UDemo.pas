unit UDemo;

{ TMS FNC Chart - Trend Lines

  The left chart adds a moving average, a trend line and a trend channel to its points (AddMovingAverage,
  AddTrendLine, AddTrendChannelBand); the right one adds the running share of the total to sorted bars
  (AddParetoLine). Each call adds a series. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Types, System.Classes, Vcl.Controls, Vcl.Forms, Vcl.Graphics, Vcl.StdCtrls, Vcl.ExtCtrls,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCCustomComponent, VCL.TMSFNCTheme,
  VCL.TMSFNCChart, UChartDemoChrome;
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics,
  FMX.Objects, FMX.Layouts, FMX.StdCtrls, FMX.ListBox, FMX.Controls.Presentation,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCCustomComponent, FMX.TMSFNCTheme,
  FMX.TMSFNCChart, UChartDemoChrome;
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
    HeaderText: TDemoBox;
    TitleLabel: TLabel;
    DescriptionLabel: TLabel;
    Options: TDemoCard;
    OrdersCaption: TLabel;
    AverageRow: TDemoBox;
    AverageCheck: TCheckBox;
    AverageLabel: TLabel;
    DaysLabel: TLabel;
    DaysCombo: TComboBox;
    TrendRow: TDemoBox;
    TrendCheck: TCheckBox;
    TrendLabel: TLabel;
    ChannelRow: TDemoBox;
    ChannelCheck: TCheckBox;
    ChannelLabel: TLabel;
    CausesCaption: TLabel;
    ParetoRow: TDemoBox;
    ParetoCheck: TCheckBox;
    ParetoLabel: TLabel;
    Content: TDemoBox;
    CodeCard: TDemoCard;
    CodeCaption: TLabel;
    CodeText: TDemoCode;
    ChartArea: TDemoBox;
    OrdersChart: TTMSFNCChart;
    CausesChart: TTMSFNCChart;
    ThemeManager: TTMSFNCThemeManager;
    procedure FormCreate(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure ThemeComboChange(Sender: TObject);
    procedure CheckLabelClick(Sender: TObject);
  private
    procedure AddData;
    procedure ApplySettings;
    procedure RemoveAdded(AChart: TTMSFNCChart);
    function NameSerie(ASerie: TTMSFNCChartSerie; const AName: string): TTMSFNCChartSerie;
    procedure ShowShares(ASerie: TTMSFNCChartSerie);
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
  CDays = 40;
  CCauses: array[0..4] of string = ('Late', 'Broken', 'Wrong', 'Missing', 'Other');
  CComplaints: array[0..4] of Integer = (84, 46, 23, 12, 7);
  CLineWidth = 2;
  { the channel lets the points show through }
  CChannelOpacity = 0.25;

procedure TForm1.FormCreate(Sender: TObject);
begin
  AddData;
  ApplySettings;
  StartDemo(Self, ThemeCombo);
end;

{ the same ups and downs on every run }
procedure TForm1.AddData;
var
  I: Integer;
begin
  for I := 0 to CDays - 1 do
    OrdersChart.Series[0].AddXYPoint(I + 1, 120 + I * 5 + 38 * Sin(I * 2.4) + 22 * Cos(I * 5.1));
  for I := 0 to High(CCauses) do
    CausesChart.Series[0].AddPoint(CComplaints[I], CCauses[I]);
end;

{ the series worked out from the data, after the series they come from }
procedure TForm1.ApplySettings;
begin
  OrdersChart.BeginUpdate;
  CausesChart.BeginUpdate;
  try
    RemoveAdded(OrdersChart);
    RemoveAdded(CausesChart);
    if IsChecked(ChannelCheck) then
      NameSerie(OrdersChart.AddTrendChannelBand(0, 0, CDays - 1, True, gcMediumPurple, 1, gcMediumPurple),
        'Channel').Fill.Opacity := CChannelOpacity;
    if IsChecked(AverageCheck) then
      NameSerie(OrdersChart.AddMovingAverage(0, 0, CDays - 1, StrToInt(DaysCombo.Items[DaysCombo.ItemIndex]), True,
        gcOrange, CLineWidth), 'Average');
    if IsChecked(TrendCheck) then
      NameSerie(OrdersChart.AddTrendLine(0, 0, CDays - 1, True, gcMediumPurple, CLineWidth), 'Trend');
    if IsChecked(ParetoCheck) then
      ShowShares(CausesChart.AddParetoLine(0, 0, High(CCauses), False, gcOrange, CLineWidth));
  finally
    CausesChart.EndUpdate;
    OrdersChart.EndUpdate;
  end;
end;

procedure TForm1.RemoveAdded(AChart: TTMSFNCChart);
begin
  while AChart.Series.Count > 1 do
    AChart.Series.Delete(AChart.Series.Count - 1);
end;

function TForm1.NameSerie(ASerie: TTMSFNCChartSerie; const AName: string): TTMSFNCChartSerie;
begin
  Result := ASerie;
  Result.LegendText := AName;
  Result.ShowInLegend := True;
end;

{ the running share of the total, from 0 to 100 percent on an axis of its own }
procedure TForm1.ShowShares(ASerie: TTMSFNCChartSerie);
begin
  NameSerie(ASerie, 'Share of the total');
  ASerie.Mode := smStatistical;
  ASerie.AutoYRange := arDisabled;
  ASerie.MinY := 0;
  ASerie.MaxY := 100;
  ASerie.Labels.Format := '%.0f%%';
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
