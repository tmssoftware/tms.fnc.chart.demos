unit UDemo;

{ TMS FNC Chart - Axes and Interaction

  The visitors of a website per week through 2026: a launch spike in April and two weeks without data in the summer.
  The page is designed in UDemo.fmx (FMX) and UDemo.dfm (VCL, WEB): the chart, its line series with the target
  (Threshold), the target line and the typical band (YValues.ReferenceLines) and the axis formats are set up in the
  form file; the code adds the weeks and passes the settings on the left to the chart:
  * Axes: round steps (NiceBounds), short large numbers (CompactNumbers), calendar steps on the dates
    (CalendarUnits), minor ticks (MinorTicks), a logarithmic value axis (LogarithmicY), a break that leaves out the
    empty range under the spike (Breaks), reversed axes (Reversed) and the dates down the side (Orientation).
  * Line: straight or smooth (Smoothing), what the missing weeks do (GapMode), red below the target (Threshold), the
    target line and the typical band.
  * Interaction: zoom and pan (InteractionOptions.ModernZoomPan), crosshair, tooltips and the arrow keys
    (InteractionOptions.AllowKeyboardNavigation).
  The TTMSFNCThemeManager themes the chart in Fluent Light or Fluent Dark; UChartDemoChrome colors the panels and
  labels from the theme whenever it changes. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Types, System.Classes, Vcl.Controls, Vcl.Forms, Vcl.Graphics, Vcl.StdCtrls, Vcl.ExtCtrls,
  VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl,
  VCL.TMSFNCCustomComponent, VCL.TMSFNCTheme, VCL.TMSFNCChart, UChartDemoChrome;
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics,
  FMX.Objects, FMX.Layouts, FMX.StdCtrls, FMX.ListBox, FMX.Controls.Presentation,
  FMX.TMSFNCTypes, FMX.TMSFNCUtils, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl,
  FMX.TMSFNCCustomComponent, FMX.TMSFNCTheme, FMX.TMSFNCChart, UChartDemoChrome;
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Types, Classes, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCUtils, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes,
  WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCCustomComponent, WEBLib.TMSFNCLooks, WEBLib.TMSFNCTheme, WEBLib.TMSFNCChart,
  UChartDemoChrome;
  {$ENDIF}

type
  TForm1 = class(TForm)
    ThemeManager: TTMSFNCThemeManager;
    Header: TDemoBar;
    ThemeCombo: TComboBox;
    HeaderTexts: TDemoBar;
    TitleLabel: TLabel;
    DescriptionLabel: TLabel;
    Settings: TDemoBar;
    SettingsScroll: TDemoScroll;
    AxesCaption: TLabel;
    RoundRow: TDemoBar;
    RoundCheck: TCheckBox;
    RoundLabel: TLabel;
    CompactRow: TDemoBar;
    CompactCheck: TCheckBox;
    CompactLabel: TLabel;
    CalendarRow: TDemoBar;
    CalendarCheck: TCheckBox;
    CalendarLabel: TLabel;
    MinorCombo: TComboBox;
    LogRow: TDemoBar;
    LogCheck: TCheckBox;
    LogLabel: TLabel;
    BreakRow: TDemoBar;
    BreakCheck: TCheckBox;
    BreakLabel: TLabel;
    ReverseXRow: TDemoBar;
    ReverseXCheck: TCheckBox;
    ReverseXLabel: TLabel;
    ReverseYRow: TDemoBar;
    ReverseYCheck: TCheckBox;
    ReverseYLabel: TLabel;
    HorizontalRow: TDemoBar;
    HorizontalCheck: TCheckBox;
    HorizontalLabel: TLabel;
    LinesCaption: TLabel;
    ShapeCombo: TComboBox;
    GapCombo: TComboBox;
    ThresholdRow: TDemoBar;
    ThresholdCheck: TCheckBox;
    ThresholdLabel: TLabel;
    ReferenceRow: TDemoBar;
    ReferenceCheck: TCheckBox;
    ReferenceLabel: TLabel;
    InteractionCaption: TLabel;
    ZoomRow: TDemoBar;
    ZoomCheck: TCheckBox;
    ZoomLabel: TLabel;
    CrosshairRow: TDemoBar;
    CrosshairCheck: TCheckBox;
    CrosshairLabel: TLabel;
    TooltipsRow: TDemoBar;
    TooltipsCheck: TCheckBox;
    TooltipsLabel: TLabel;
    KeyboardRow: TDemoBar;
    KeyboardCheck: TCheckBox;
    KeyboardLabel: TLabel;
    ZoomNote: TLabel;
    ResetButton: TButton;
    Content: TDemoBar;
    Chart: TTMSFNCChart;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure ThemeComboChange(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure CheckLabelClick(Sender: TObject);
    procedure ResetButtonClick(Sender: TObject);
  private
    procedure AddWeeks;
    procedure ApplySettings;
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

const
  CWeeks = 52;
  { the week of the launch, its visitors and those of the two weeks after it }
  CLaunchWeek = 14;
  CLaunch: array[0..2] of Integer = (462000, 158000, 121000);
  { the weeks without data (an outage of the counter) }
  CMissingFrom = 30;
  CMissingTo = 31;
  { the ups and downs of the weeks around the trend, in visitors }
  CNoise: array[0..12] of Integer = (3000, -2000, 5000, -4000, 1000, -6000, 2000, 4000, -3000, 0, 6000, -1000, -5000);
  { the range "Leave out" takes out: between the busiest normal week and the launch week }
  CBreakFrom = 180000;
  CBreakTo = 420000;

{ the visitors of week AWeek (0 is the week of Monday 5 January): a growing trend with a summer dip }
function Visitors(AWeek: Integer): Integer;
begin
  if (AWeek >= CLaunchWeek) and (AWeek <= CLaunchWeek + High(CLaunch)) then
    Result := CLaunch[AWeek - CLaunchWeek]
  else
    Result := 52000 + 1100 * AWeek + Round(9000 * Sin(2 * Pi * (AWeek - 10) / CWeeks)) +
      CNoise[AWeek mod Length(CNoise)];
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  OrderTabs(Self);
  SizeTexts(Self);
  LimitFormSize(Self);
  AddWeeks;
  ApplySettings;
  TTMSFNCTheme.AddChangeListener({$IFDEF WEBLIB}@{$ENDIF}ThemeChanged);
  ThemeChanged(nil);
end;

procedure TForm1.FormDestroy(Sender: TObject);
begin
  TTMSFNCTheme.RemoveChangeListener({$IFDEF WEBLIB}@{$ENDIF}ThemeChanged);
end;

{ a point per week on the date of its Monday; the missing weeks are undefined points }
procedure TForm1.AddWeeks;
var
  w: Integer;
  first: TDateTime;
  s: TTMSFNCChartSerie;
begin
  first := EncodeDate(2026, 1, 5);
  s := Chart.Series[0];
  Chart.BeginUpdate;
  try
    for w := 0 to CWeeks - 1 do
      s.AddXYPoint(first + 7 * w, Visitors(w)).Undefined := (w >= CMissingFrom) and (w <= CMissingTo);
  finally
    Chart.EndUpdate;
  end;
end;

{ the chart as the settings say }
procedure TForm1.ApplySettings;
var
  s: TTMSFNCChartSerie;
  I: Integer;
  log: Boolean;
begin
  s := Chart.Series[0];
  log := IsChecked(LogCheck);
  Chart.BeginUpdate;
  try
    s.YValues.NiceBounds := IsChecked(RoundCheck);
    s.YValues.CompactNumbers := IsChecked(CompactCheck);
    s.XValues.CalendarUnits := IsChecked(CalendarCheck);
    s.YValues.MinorTicks := TTMSFNCChartMinorTicks(MinorCombo.ItemIndex);
    s.LogarithmicY := log;
    // a logarithmic axis has no zero
    if log then
      s.AutoYRange := arEnabled
    else
      s.AutoYRange := arEnabledZeroBased;
    s.YValues.Breaks.Clear;
    if IsChecked(BreakCheck) then
      s.YValues.Breaks.AddBreak(CBreakFrom, CBreakTo);
    s.XValues.Reversed := IsChecked(ReverseXCheck);
    s.YValues.Reversed := IsChecked(ReverseYCheck);
    if IsChecked(HorizontalCheck) then
      Chart.Orientation := coHorizontal
    else
      Chart.Orientation := coVertical;

    s.Smoothing := TTMSFNCChartLineSmoothing(ShapeCombo.ItemIndex);
    s.GapMode := TTMSFNCChartGapMode(GapCombo.ItemIndex);
    s.Threshold.Enabled := IsChecked(ThresholdCheck);
    for I := 0 to s.YValues.ReferenceLines.Count - 1 do
      s.YValues.ReferenceLines[I].Visible := IsChecked(ReferenceCheck);

    Chart.InteractionOptions.ModernZoomPan := IsChecked(ZoomCheck);
    Chart.Crosshair.Visible := IsChecked(CrosshairCheck);
    Chart.InteractionOptions.ShowTooltips := IsChecked(TooltipsCheck);
    Chart.InteractionOptions.AllowKeyboardNavigation := IsChecked(KeyboardCheck);
  finally
    Chart.EndUpdate;
  end;
  // a logarithmic axis has no breaks
  BreakCheck.Enabled := not log;
  BreakLabel.Enabled := not log;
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

procedure TForm1.ResetButtonClick(Sender: TObject);
begin
  Chart.ResetZoom;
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
  PaintBars([Header, HeaderTexts, Settings, RoundRow, CompactRow, CalendarRow, LogRow, BreakRow, ReverseXRow,
    ReverseYRow, HorizontalRow, ThresholdRow, ReferenceRow, ZoomRow, CrosshairRow, TooltipsRow, KeyboardRow],
    c.Surface);
  PaintTexts([TitleLabel, AxesCaption, LinesCaption, InteractionCaption, RoundLabel, CompactLabel, CalendarLabel,
    LogLabel, BreakLabel, ReverseXLabel, ReverseYLabel, HorizontalLabel, ThresholdLabel, ReferenceLabel, ZoomLabel,
    CrosshairLabel, TooltipsLabel, KeyboardLabel], c.Text);
  PaintTexts([DescriptionLabel, ZoomNote], c.Secondary);
  ShowThemeChoice(ThemeCombo);
end;

end.
