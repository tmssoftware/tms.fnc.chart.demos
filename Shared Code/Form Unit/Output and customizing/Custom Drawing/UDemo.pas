unit UDemo;

{ TMS FNC Chart - Custom Drawing

  Your own drawing in the events of the chart: a stick with the value in a dot in place of a bar
  (OnBeforeDrawSerieBar), another text on the X axis (OnBeforeDrawSerieXValue) and a square in the legend
  (OnBeforeDrawLegendIcon). ADefaultDraw = False leaves out what the chart draws itself. }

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
    DrawCaption: TLabel;
    BarsRow: TDemoBox;
    BarsCheck: TCheckBox;
    BarsLabel: TLabel;
    TextsRow: TDemoBox;
    TextsCheck: TCheckBox;
    TextsLabel: TLabel;
    IconsRow: TDemoBox;
    IconsCheck: TCheckBox;
    IconsLabel: TLabel;
    DrawNote: TLabel;
    Content: TDemoBox;
    CodeCard: TDemoCard;
    CodeCaption: TLabel;
    CodeText: TDemoCode;
    Chart: TTMSFNCChart;
    ThemeManager: TTMSFNCThemeManager;
    procedure FormCreate(Sender: TObject);
    procedure ChartBeforeDrawSerieBar(Sender: TObject; AGraphics: TTMSFNCGraphics; ASerie: TTMSFNCChartSerie;
      var ADrawRect: TTMSFNCChartDrawRect; var ADefaultDraw: Boolean);
    procedure ChartBeforeDrawSerieXValue(Sender: TObject; AGraphics: TTMSFNCGraphics; ASerie: TTMSFNCChartSerie;
      APosition: TTMSFNCChartXAxisPosition; var ADrawValue: TTMSFNCChartDrawXYValue; var ADefaultDraw: Boolean);
    procedure ChartBeforeDrawLegendIcon(Sender: TObject; AGraphics: TTMSFNCGraphics; ASerie: TTMSFNCChartSerie;
      ARect: TRectF; var ADefaultDraw: Boolean);
    procedure SettingChange(Sender: TObject);
    procedure ThemeComboChange(Sender: TObject);
    procedure CheckLabelClick(Sender: TObject);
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
  CDays: array[0..6] of string = ('Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun');
  CHours: array[0..6] of Integer = (9, 8, 3, 7, 11, 6, 4);
  { fewer hours than this take the second color }
  CFewHours = 5;
  { the dot, a part of the width of the bar, and the stick }
  CDotSize = 0.5;
  CStickWidth = 4;

procedure TForm1.FormCreate(Sender: TObject);
var
  I: Integer;
begin
  for I := 0 to High(CDays) do
    Chart.Series[0].AddPoint(CHours[I], CDays[I]);
  StartDemo(Self, ThemeCombo);
end;

{ a stick with the value in a dot on top, in the place of the bar }
procedure TForm1.ChartBeforeDrawSerieBar(Sender: TObject; AGraphics: TTMSFNCGraphics; ASerie: TTMSFNCChartSerie;
  var ADrawRect: TTMSFNCChartDrawRect; var ADefaultDraw: Boolean);
var
  bar, dot: TRectF;
  x, radius, value: Double;
  color: TTMSFNCGraphicsColor;
begin
  if not IsChecked(BarsCheck) then
    Exit;
  ADefaultDraw := False;
  bar := ADrawRect.Rect;
  value := ADrawRect.Reference.YValue;
  color := ASerie.Fill.Color;
  if value < CFewHours then
    color := gcOrange;

  x := (bar.Left + bar.Right) / 2;
  radius := (bar.Right - bar.Left) * CDotSize / 2;
  dot := RectF(x - radius, bar.Top - radius, x + radius, bar.Top + radius);
  AGraphics.Stroke.Kind := gskSolid;
  AGraphics.Stroke.Color := color;
  AGraphics.Stroke.Width := CStickWidth;
  AGraphics.DrawLine(PointF(x, bar.Bottom), PointF(x, bar.Top));
  AGraphics.Fill.Kind := gfkSolid;
  AGraphics.Fill.Color := color;
  AGraphics.DrawEllipse(dot);
  AGraphics.Font.Color := gcWhite;
  AGraphics.DrawText(dot, FloatToStr(value), False, gtaCenter, gtaCenter);
end;

{ the weekend in capitals: the text of an axis value can change before the chart draws it }
procedure TForm1.ChartBeforeDrawSerieXValue(Sender: TObject; AGraphics: TTMSFNCGraphics; ASerie: TTMSFNCChartSerie;
  APosition: TTMSFNCChartXAxisPosition; var ADrawValue: TTMSFNCChartDrawXYValue; var ADefaultDraw: Boolean);
begin
  if IsChecked(TextsCheck) and (Copy(ADrawValue.ValueString, 1, 1) = 'S') then
    ADrawValue.ValueString := UpperCase(ADrawValue.ValueString);
end;

procedure TForm1.ChartBeforeDrawLegendIcon(Sender: TObject; AGraphics: TTMSFNCGraphics; ASerie: TTMSFNCChartSerie;
  ARect: TRectF; var ADefaultDraw: Boolean);
begin
  if not IsChecked(IconsCheck) then
    Exit;
  ADefaultDraw := False;
  AGraphics.Fill.Kind := gfkSolid;
  AGraphics.Fill.Color := ASerie.Fill.Color;
  AGraphics.Stroke.Kind := gskNone;
  AGraphics.DrawRectangle(ARect);
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  // an update draws the chart again
  Chart.BeginUpdate;
  Chart.EndUpdate;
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
