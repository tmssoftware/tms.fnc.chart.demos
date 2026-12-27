unit UDemo;

{ TMS FNC Chart - Live Data

  A timer adds points to a series that keeps the latest ones (Series MaxPoints). The chart waits while the pointer is
  over it (InteractionOptions.PauseOnHover), so a point can be read. }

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
    FeedCaption: TLabel;
    FeedButtons: TDemoBox;
    StartButton: TButton;
    PauseButton: TButton;
    RateLabel: TLabel;
    RateCombo: TComboBox;
    KeepCaption: TLabel;
    KeepCombo: TComboBox;
    PointerCaption: TLabel;
    HoverRow: TDemoBox;
    HoverCheck: TCheckBox;
    HoverLabel: TLabel;
    Content: TDemoBox;
    CodeCard: TDemoCard;
    CodeCaption: TLabel;
    CodeText: TDemoCode;
    Chart: TTMSFNCChart;
    FeedTimer: TTimer;
    ThemeManager: TTMSFNCThemeManager;
    procedure FormCreate(Sender: TObject);
    procedure FeedTimerTimer(Sender: TObject);
    procedure StartButtonClick(Sender: TObject);
    procedure PauseButtonClick(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure ThemeComboChange(Sender: TObject);
    procedure CheckLabelClick(Sender: TObject);
  private
    FCount: Integer;
    procedure AddValue(ATime: TDateTime);
    procedure ApplySettings;
    procedure RunFeed(ARun: Boolean);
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
  { the points at the start, ten per second }
  CStartPoints = 100;
  CStartInterval = 0.1 / SecsPerDay;

procedure TForm1.FormCreate(Sender: TObject);
var
  I: Integer;
  first: TDateTime;
begin
  first := Now - CStartPoints * CStartInterval;
  for I := 1 to CStartPoints do
    AddValue(first + I * CStartInterval);
  ApplySettings;
  StartDemo(Self, ThemeCombo);
  RunFeed(True);
end;

procedure TForm1.AddValue(ATime: TDateTime);
begin
  Inc(FCount);
  Chart.Series[0].AddXYPoint(ATime, 50 + 22 * Sin(FCount / 7) + 8 * Sin(FCount / 2.3));
end;

procedure TForm1.ApplySettings;
begin
  FeedTimer.Interval := MSecsPerSec div StrToInt(RateCombo.Items[RateCombo.ItemIndex]);
  Chart.Series[0].MaxPoints := StrToInt(KeepCombo.Items[KeepCombo.ItemIndex]);
  Chart.InteractionOptions.PauseOnHover := IsChecked(HoverCheck);
end;

procedure TForm1.RunFeed(ARun: Boolean);
begin
  FeedTimer.Enabled := ARun;
  StartButton.Enabled := not ARun;
  PauseButton.Enabled := ARun;
end;

procedure TForm1.FeedTimerTimer(Sender: TObject);
begin
  AddValue(Now);
end;

procedure TForm1.StartButtonClick(Sender: TObject);
begin
  RunFeed(True);
end;

procedure TForm1.PauseButtonClick(Sender: TObject);
begin
  RunFeed(False);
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
