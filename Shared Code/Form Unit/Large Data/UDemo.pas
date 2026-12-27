unit UDemo;

{ TMS FNC Chart - Large Data

  The points are not stored in the chart: it asks for them while it draws (OnGetNumberOfPoints, OnGetPoint). With a
  large data mode (Series LargeDataMode) a line with more points than pixels draws only the points that make its
  shape. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Types, System.Classes, Vcl.Controls, Vcl.Forms, Vcl.Graphics, Vcl.StdCtrls, Vcl.ExtCtrls,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCCustomComponent, VCL.TMSFNCGraphics,
  VCL.TMSFNCTheme, VCL.TMSFNCChart, UChartDemoChrome;
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics,
  FMX.Objects, FMX.Layouts, FMX.StdCtrls, FMX.ListBox, FMX.Controls.Presentation,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCCustomComponent, FMX.TMSFNCGraphics,
  FMX.TMSFNCTheme, FMX.TMSFNCChart, UChartDemoChrome;
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Types, Classes, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCCustomComponent,
  WEBLib.TMSFNCGraphics, WEBLib.TMSFNCLooks, WEBLib.TMSFNCTheme, WEBLib.TMSFNCChart, UChartDemoChrome;
  {$ENDIF}

type
  TForm1 = class(TForm)
    Header: TDemoBox;
    ThemeCombo: TComboBox;
    HeaderText: TDemoBox;
    TitleLabel: TLabel;
    DescriptionLabel: TLabel;
    Options: TDemoCard;
    PointsCaption: TLabel;
    PointsCombo: TComboBox;
    ModeCaption: TLabel;
    ModeCombo: TComboBox;
    TimeCaption: TLabel;
    TimeNote: TLabel;
    Content: TDemoBox;
    CodeCard: TDemoCard;
    CodeCaption: TLabel;
    CodeText: TDemoCode;
    Chart: TTMSFNCChart;
    TimeTimer: TTimer;
    ThemeManager: TTMSFNCThemeManager;
    procedure FormCreate(Sender: TObject);
    procedure ChartGetNumberOfPoints(Sender: TObject; ASerie: TTMSFNCChartSerie; var ANumberOfPoints: Integer);
    procedure ChartGetPoint(Sender: TObject; ASerie: TTMSFNCChartSerie; AIndex: Integer;
      var APoint: TTMSFNCChartPointVirtual);
    procedure ChartBeforeDrawChart(Sender: TObject; AGraphics: TTMSFNCGraphics; ARect: TRectF;
      var ADefaultDraw: Boolean);
    procedure ChartAfterDrawChart(Sender: TObject; AGraphics: TTMSFNCGraphics; ARect: TRectF);
    procedure TimeTimerTimer(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure ThemeComboChange(Sender: TObject);
  private
    FPoints: Integer;
    FStart: TDateTime;
    FDrawTime: Integer;
    FShownTime: Integer;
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

procedure TForm1.FormCreate(Sender: TObject);
begin
  {$IFDEF WEBLIB}
  // a browser takes too long to draw every one of a million points
  PointsCombo.Items.Delete(2);
  PointsCombo.ItemIndex := 1;
  {$ENDIF}
  ApplySettings;
  StartDemo(Self, ThemeCombo);
end;

procedure TForm1.ApplySettings;
begin
  Chart.BeginUpdate;
  try
    FPoints := StrToInt(PointsCombo.Items[PointsCombo.ItemIndex]);
    Chart.Title.Subtitle := IntToStr(FPoints) + ' points';
    Chart.Series[0].LargeDataMode := TTMSFNCChartLargeDataMode(ModeCombo.ItemIndex);
  finally
    Chart.EndUpdate;
  end;
end;

procedure TForm1.ChartGetNumberOfPoints(Sender: TObject; ASerie: TTMSFNCChartSerie; var ANumberOfPoints: Integer);
begin
  ANumberOfPoints := FPoints;
end;

{ a signal with two bursts; nothing is stored }
procedure TForm1.ChartGetPoint(Sender: TObject; ASerie: TTMSFNCChartSerie; AIndex: Integer;
  var APoint: TTMSFNCChartPointVirtual);
var
  x: Double;
begin
  x := AIndex / FPoints;
  APoint.XValue := AIndex;
  APoint.YValue := (10 + 32 * Exp(-Sqr((x - 0.32) / 0.08)) + 24 * Exp(-Sqr((x - 0.74) / 0.06))) * Sin(AIndex * 1.3);
end;

procedure TForm1.ChartBeforeDrawChart(Sender: TObject; AGraphics: TTMSFNCGraphics; ARect: TRectF;
  var ADefaultDraw: Boolean);
begin
  FStart := Now;
end;

procedure TForm1.ChartAfterDrawChart(Sender: TObject; AGraphics: TTMSFNCGraphics; ARect: TRectF);
begin
  FDrawTime := Round((Now - FStart) * MSecsPerDay);
end;

{ the time is shown outside the drawing: a label that changes while the chart draws asks for another drawing }
procedure TForm1.TimeTimerTimer(Sender: TObject);
begin
  if FDrawTime <> FShownTime then
    SetText(TimeNote, IntToStr(FDrawTime) + ' milliseconds');
  FShownTime := FDrawTime;
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  ApplySettings;
end;

procedure TForm1.ThemeComboChange(Sender: TObject);
begin
  ApplyThemeChoice(ThemeCombo, ThemeManager);
end;

end.
