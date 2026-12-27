unit UDemo;

{ TMS FNC Chart - Axis Scales

  The scale of the Y axis (Series LogarithmicY, YValues.Reversed, YValues.Breaks) and its steps: round values, small
  ticks between them, short numbers, and months on the date axis. }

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
    ScaleCaption: TLabel;
    ScaleCombo: TComboBox;
    ReversedRow: TDemoBox;
    ReversedCheck: TCheckBox;
    ReversedLabel: TLabel;
    BreakRow: TDemoBox;
    BreakCheck: TCheckBox;
    BreakLabel: TLabel;
    StepsCaption: TLabel;
    RoundRow: TDemoBox;
    RoundCheck: TCheckBox;
    RoundLabel: TLabel;
    TicksRow: TDemoBox;
    TicksCheck: TCheckBox;
    TicksLabel: TLabel;
    CompactRow: TDemoBox;
    CompactCheck: TCheckBox;
    CompactLabel: TLabel;
    CalendarRow: TDemoBox;
    CalendarCheck: TCheckBox;
    CalendarLabel: TLabel;
    Content: TDemoBox;
    CodeCard: TDemoCard;
    CodeCaption: TLabel;
    CodeText: TDemoCode;
    Chart: TTMSFNCChart;
    ThemeManager: TTMSFNCThemeManager;
    procedure FormCreate(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure ThemeComboChange(Sender: TObject);
    procedure CheckLabelClick(Sender: TObject);
  private
    procedure AddData;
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

const
  CUsers: array[0..11] of Integer = (10, 14, 30, 42, 90, 140, 320, 610, 1800, 5200, 7400, 9600);
  { the values the break leaves out }
  CBreakFrom = 2500;
  CBreakTo = 4500;

procedure TForm1.FormCreate(Sender: TObject);
begin
  AddData;
  ApplySettings;
  StartDemo(Self, ThemeCombo);
end;

procedure TForm1.AddData;
var
  m: Integer;
begin
  for m := 0 to High(CUsers) do
    Chart.Series[0].AddXYPoint(EncodeDate(2026, m + 1, 1), CUsers[m]);
end;

procedure TForm1.ApplySettings;
var
  s: TTMSFNCChartSerie;
  log: Boolean;
begin
  s := Chart.Series[0];
  log := ScaleCombo.ItemIndex = 1;
  Chart.BeginUpdate;
  try
    s.LogarithmicY := log;
    // a logarithmic axis has no zero and no breaks
    if log then
      s.AutoYRange := arEnabled
    else
      s.AutoYRange := arEnabledZeroBased;
    s.YValues.Breaks.Clear;
    if IsChecked(BreakCheck) and not log then
      s.YValues.Breaks.AddBreak(CBreakFrom, CBreakTo);
    s.YValues.Reversed := IsChecked(ReversedCheck);
    s.YValues.NiceBounds := IsChecked(RoundCheck);
    if IsChecked(TicksCheck) then
      s.YValues.MinorTicks := cmtTicks
    else
      s.YValues.MinorTicks := cmtNone;
    s.YValues.CompactNumbers := IsChecked(CompactCheck);
    s.XValues.CalendarUnits := IsChecked(CalendarCheck);
  finally
    Chart.EndUpdate;
  end;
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

procedure TForm1.ThemeComboChange(Sender: TObject);
begin
  ApplyThemeChoice(ThemeCombo, ThemeManager);
end;

end.
