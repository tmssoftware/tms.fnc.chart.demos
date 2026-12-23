unit UDemo;

{ TMS FNC Chart - Live Data

  A machine monitor: a timer adds a temperature and a vibration reading every half second to two charts designed in
  UDemo.fmx (FMX) and UDemo.dfm (VCL, WEB). Each series keeps the latest readings (Series MaxPoints) and its automatic
  X range moves with the time of the newest one; the charts pause while the pointer is over them
  (InteractionOptions.PauseOnHover). A TTMSFNCChartLink links the charts: a zoom or pan of one shows the same time in
  the other, and the pointer over either shows one tooltip with both readings. The TTMSFNCChartRangeNavigator below
  shows the whole run and selects the part the charts show. The TTMSFNCThemeManager themes the charts and the
  navigator in Fluent Light or Fluent Dark; the panels and labels are the framework's own controls, colored from the
  theme whenever it changes. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, System.Math, Vcl.Controls, Vcl.Forms, Vcl.Graphics, Vcl.StdCtrls, Vcl.ExtCtrls,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCTheme, VCL.TMSFNCChart,
  VCL.TMSFNCChartRangeNavigator;
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Math, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.Graphics, FMX.Objects, FMX.Layouts, FMX.StdCtrls, FMX.ListBox, FMX.Controls.Presentation,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCTheme, FMX.TMSFNCChart,
  FMX.TMSFNCChartRangeNavigator;
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, Math, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCTheme,
  WEBLib.TMSFNCChart, WEBLib.TMSFNCChartRangeNavigator;
  {$ENDIF}

type
  { the parts of the page: a layout and a rectangle on FMX, panels on VCL and WEB }
  {$IFDEF FMX}
  TDemoBox = TLayout;
  TDemoCard = TRectangle;
  {$ELSE}
  TDemoBox = TPanel;
  TDemoCard = TPanel;
  {$ENDIF}

  TForm1 = class(TForm)
    Header: TDemoBox;
    ThemeCombo: TComboBox;
    HeaderText: TDemoBox;
    TitleLabel: TLabel;
    DescriptionLabel: TLabel;
    SettingsPanel: TDemoCard;
    FeedCaption: TLabel;
    FeedButton: TButton;
    StatusLabel: TLabel;
    PointsCaption: TLabel;
    PointsCombo: TComboBox;
    TryCaption: TLabel;
    TryText: TLabel;
    Content: TDemoBox;
    Navigator: TTMSFNCChartRangeNavigator;
    TemperatureChart: TTMSFNCChart;
    VibrationChart: TTMSFNCChart;
    ChartLink: TTMSFNCChartLink;
    FeedTimer: TTimer;
    ThemeManager: TTMSFNCThemeManager;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure ThemeComboChange(Sender: TObject);
    procedure FeedButtonClick(Sender: TObject);
    procedure PointsComboChange(Sender: TObject);
    procedure FeedTimerTimer(Sender: TObject);
  private
    FReading: Integer;
    procedure ThemeChanged(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure AddReading(ATime: TDateTime);
    procedure ShowFeedState;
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
  { a choice of the points kept: the number of readings and the time they cover }
  TPointsChoice = record
    Count: Integer;
    Span: string;
  end;

const
  { a reading every half second }
  CInterval = 0.5 / SecsPerDay;
  { the readings the charts show when the demo starts }
  CHistory = 120;
  CPointsChoices: array[0..2] of TPointsChoice = ((Count: 60; Span: '30 seconds'), (Count: 120; Span: 'one minute'),
    (Count: 600; Span: 'five minutes'));

{ a repeatable value between 0 and 1 for reading I: the same run on every framework }
function Wiggle(I: Integer): Double;
var
  x: Double;
begin
  x := Abs(Sin(I * 12.9898) * 43758.5453);
  Result := x - Trunc(x);
end;

procedure PaintTexts(const ALabels: array of TLabel; AColor: TTMSFNCGraphicsColor);
var
  I: Integer;
begin
  for I := 0 to High(ALabels) do
    {$IFDEF FMX}
    ALabels[I].TextSettings.FontColor := AColor;
    {$ELSE}
    ALabels[I].Font.Color := AColor;
    {$ENDIF}
end;

{ the panels without a surface of their own show the window background (VCL and WEB; an FMX layout has none) }
procedure PaintBoxes(const ABoxes: array of TDemoBox; AColor: TTMSFNCGraphicsColor);
{$IFNDEF FMX}
var
  I: Integer;
{$ENDIF}
begin
  {$IFNDEF FMX}
  for I := 0 to High(ABoxes) do
    ABoxes[I].Color := AColor;
  {$ENDIF}
end;

procedure PaintCard(ACard: TDemoCard; ATheme: TTMSFNCResolvedTheme);
begin
  {$IFDEF FMX}
  ACard.Fill.Color := ATheme[ttSurface];
  ACard.Stroke.Color := ATheme[ttBorder];
  {$ELSE}
  ACard.Color := ATheme[ttSurface];
  {$ENDIF}
end;

{$IFDEF VCL}
{ a VCL panel shows its color without the bevel and the parent background (the WEB form file has neither) }
procedure PlainPanels(const APanels: array of TPanel);
var
  I: Integer;
begin
  for I := 0 to High(APanels) do
  begin
    APanels[I].BevelOuter := bvNone;
    APanels[I].ParentBackground := False;
  end;
end;
{$ENDIF}

procedure SetText(ALabel: TLabel; const AText: string);
begin
  {$IFDEF FMX}
  ALabel.Text := AText;
  {$ELSE}
  ALabel.Caption := AText;
  {$ENDIF}
end;

procedure SetButtonText(AButton: TButton; const AText: string);
begin
  {$IFDEF FMX}
  AButton.Text := AText;
  {$ELSE}
  AButton.Caption := AText;
  {$ENDIF}
end;

procedure TForm1.FormCreate(Sender: TObject);
var
  I: Integer;
  start: TDateTime;
begin
  {$IFDEF VCL}
  PlainPanels([Header, HeaderText, SettingsPanel, Content]);
  {$ENDIF}
  TTMSFNCTheme.AddChangeListener({$IFDEF WEBLIB}@{$ENDIF}ThemeChanged);
  ThemeChanged(nil);
  // the choices, with the one of the form file (Series MaxPoints) picked
  for I := 0 to High(CPointsChoices) do
  begin
    PointsCombo.Items.Add(IntToStr(CPointsChoices[I].Count) + ' (' + CPointsChoices[I].Span + ')');
    if CPointsChoices[I].Count = TemperatureChart.Series[0].MaxPoints then
      PointsCombo.ItemIndex := I;
  end;
  // the minute before the start, then the timer goes on from now
  start := Now - CHistory * CInterval;
  for I := 1 to CHistory do
    AddReading(start + I * CInterval);
  // assigned here, not in the form file: a VCL form resizes while it is read, before all its parts exist
  OnResize := {$IFDEF WEBLIB}@{$ENDIF}FormResize;
  FormResize(Self);
  FeedTimer.Enabled := True;
  ShowFeedState;
end;

procedure TForm1.FormDestroy(Sender: TObject);
begin
  FeedTimer.Enabled := False;
  TTMSFNCTheme.RemoveChangeListener({$IFDEF WEBLIB}@{$ENDIF}ThemeChanged);
end;

{ the two charts share the room above the navigator }
procedure TForm1.FormResize(Sender: TObject);
begin
  TemperatureChart.Height := Round((Content.Height - Navigator.Height) / 2);
end;

{ the theme }

procedure TForm1.ThemeComboChange(Sender: TObject);
begin
  if ThemeCombo.ItemIndex >= 0 then
    ThemeManager.Theme := ThemeCombo.Items[ThemeCombo.ItemIndex];
end;

{ the panels and labels take the colors of the theme in effect; the combo box shows its name }
procedure TForm1.ThemeChanged(Sender: TObject);
var
  t: TTMSFNCResolvedTheme;
begin
  ThemeCombo.ItemIndex := ThemeCombo.Items.IndexOf(TTMSFNCTheme.Current);
  t := TTMSFNCTheme.Resolve(TTMSFNCTheme.Current);
  if not Assigned(t) then
    Exit;
  PaintBoxes([Header, HeaderText, Content], t[ttWindowBackground]);
  PaintCard(SettingsPanel, t);
  PaintTexts([TitleLabel, FeedCaption, PointsCaption, TryCaption], t[ttText]);
  PaintTexts([DescriptionLabel, StatusLabel, TryText], t[ttTextSecondary]);
end;

{ the feed }

{ a reading of both sensors at ATime: a slow warm-up and cool-down with noise, now and then a short peak }
procedure TForm1.AddReading(ATime: TDateTime);
var
  temperature, vibration: Double;
begin
  Inc(FReading);
  temperature := 68 + 8 * Sin(FReading / 60) + (Wiggle(FReading) - 0.5) * 3;
  vibration := 2.8 + 1.1 * Sin(FReading / 23) + (Wiggle(FReading + 7000) - 0.5) * 0.8;
  if FReading mod 97 < 4 then
  begin
    temperature := temperature + 12;
    vibration := vibration + 2.5;
  end;
  TemperatureChart.Series[0].AddXYPoint(ATime, temperature);
  VibrationChart.Series[0].AddXYPoint(ATime, vibration);
end;

procedure TForm1.FeedTimerTimer(Sender: TObject);
begin
  AddReading(Now);
end;

procedure TForm1.FeedButtonClick(Sender: TObject);
begin
  FeedTimer.Enabled := not FeedTimer.Enabled;
  ShowFeedState;
end;

procedure TForm1.ShowFeedState;
begin
  if FeedTimer.Enabled then
  begin
    SetButtonText(FeedButton, 'Pause');
    SetText(StatusLabel, 'A reading every half second.');
  end
  else
  begin
    SetButtonText(FeedButton, 'Start');
    SetText(StatusLabel, 'Paused: no new readings.');
  end;
end;

{ fewer points kept trims the oldest readings at once; more keep the readings still to come }
procedure TForm1.PointsComboChange(Sender: TObject);
begin
  if PointsCombo.ItemIndex < 0 then
    Exit;
  TemperatureChart.Series[0].MaxPoints := CPointsChoices[PointsCombo.ItemIndex].Count;
  VibrationChart.Series[0].MaxPoints := CPointsChoices[PointsCombo.ItemIndex].Count;
end;

end.
