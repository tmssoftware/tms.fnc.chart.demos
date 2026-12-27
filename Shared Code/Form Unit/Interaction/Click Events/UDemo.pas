unit UDemo;

{ TMS FNC Chart - Click Events

  A click on a quarter shows its months in the second chart (OnSerieBarClick). Clicks on a point (OnSeriePointClick)
  and on a legend item (OnLegendItemClick) are listed too. }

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
    TryCaption: TLabel;
    TryText: TLabel;
    MarkRow: TDemoBox;
    MarkCheck: TCheckBox;
    MarkLabel: TLabel;
    EventsCaption: TLabel;
    EventList: TListBox;
    ClearButton: TButton;
    Content: TDemoBox;
    CodeCard: TDemoCard;
    CodeCaption: TLabel;
    CodeText: TDemoCode;
    ChartArea: TDemoBox;
    QuarterChart: TTMSFNCChart;
    MonthChart: TTMSFNCChart;
    ThemeManager: TTMSFNCThemeManager;
    procedure FormCreate(Sender: TObject);
    procedure QuarterChartSerieBarClick(Sender: TObject; APoint: TTMSFNCChartPoint);
    procedure MonthChartSeriePointClick(Sender: TObject; APoint: TTMSFNCChartPoint);
    procedure ChartLegendItemClick(Sender: TObject; AIndex: Integer);
    procedure SettingChange(Sender: TObject);
    procedure ClearButtonClick(Sender: TObject);
    procedure ThemeComboChange(Sender: TObject);
    procedure CheckLabelClick(Sender: TObject);
  private
    FQuarter: Integer;
    procedure AddQuarters;
    procedure ShowMonths(AQuarter: Integer);
    procedure MarkQuarter;
    procedure AddEvent(const AText: string);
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
  CMonths: array[0..11] of string = ('Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov',
    'Dec');
  CRevenue: array[0..11] of Integer = (212, 226, 241, 255, 270, 289, 301, 283, 318, 334, 352, 371);
  CMonthsPerQuarter = 3;

procedure TForm1.FormCreate(Sender: TObject);
begin
  AddQuarters;
  ShowMonths(2);
  StartDemo(Self, ThemeCombo);
end;

procedure TForm1.AddQuarters;
var
  quarter, first: Integer;
begin
  for quarter := 0 to 3 do
  begin
    first := quarter * CMonthsPerQuarter;
    QuarterChart.Series[0].AddPoint(CRevenue[first] + CRevenue[first + 1] + CRevenue[first + 2],
      'Q' + IntToStr(quarter + 1));
  end;
end;

procedure TForm1.ShowMonths(AQuarter: Integer);
var
  I: Integer;
begin
  FQuarter := AQuarter;
  MonthChart.BeginUpdate;
  try
    MonthChart.Title.Text := 'Months of Q' + IntToStr(AQuarter + 1);
    MonthChart.Series[0].Points.Clear;
    for I := AQuarter * CMonthsPerQuarter to (AQuarter + 1) * CMonthsPerQuarter - 1 do
      MonthChart.Series[0].AddPoint(CRevenue[I], CMonths[I]);
  finally
    MonthChart.EndUpdate;
  end;
  MarkQuarter;
end;

{ the clicked quarter in a color of its own; gcNull is the color of the series }
procedure TForm1.MarkQuarter;
var
  I: Integer;
begin
  QuarterChart.BeginUpdate;
  try
    for I := 0 to QuarterChart.Series[0].Points.Count - 1 do
      if IsChecked(MarkCheck) and (I = FQuarter) then
        QuarterChart.Series[0].Points[I].Color := gcOrange
      else
        QuarterChart.Series[0].Points[I].Color := gcNull;
  finally
    QuarterChart.EndUpdate;
  end;
end;

procedure TForm1.QuarterChartSerieBarClick(Sender: TObject; APoint: TTMSFNCChartPoint);
begin
  AddEvent('Bar ' + APoint.XValueText + ': ' + FloatToStr(APoint.YValue));
  ShowMonths(APoint.Index);
end;

procedure TForm1.MonthChartSeriePointClick(Sender: TObject; APoint: TTMSFNCChartPoint);
begin
  AddEvent('Point ' + APoint.XValueText + ': ' + FloatToStr(APoint.YValue));
end;

procedure TForm1.ChartLegendItemClick(Sender: TObject; AIndex: Integer);
begin
  AddEvent('Legend item ' + IntToStr(AIndex) + ': ' + (Sender as TTMSFNCChart).Series[AIndex].LegendText);
end;

procedure TForm1.AddEvent(const AText: string);
begin
  EventList.Items.Insert(0, AText);
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  MarkQuarter;
end;

procedure TForm1.ClearButtonClick(Sender: TObject);
begin
  EventList.Items.Clear;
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
