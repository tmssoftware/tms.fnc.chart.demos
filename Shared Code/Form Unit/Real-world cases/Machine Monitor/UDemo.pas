unit UDemo;

{ TMS FNC Chart - Machine Monitor

  A machine that reports its temperature and vibration twice a second. Two charts share a TTMSFNCChartLink: the
  visible time, the line at the pointer and one tooltip; a TTMSFNCChartRangeNavigator shows the last half hour. The
  limits are reference lines, an alarm gets a note on its point, and a click on an alarm goes to its time. The charts
  follow the machine until you move them; Latest follows it again. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Types, System.Classes, Vcl.Controls, Vcl.Forms, Vcl.Graphics, Vcl.StdCtrls, Vcl.ExtCtrls,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCCustomComponent, VCL.TMSFNCTheme,
  VCL.TMSFNCChart, VCL.TMSFNCChartRangeNavigator, VCL.TMSFNCChartEditor, UChartDemoChrome;
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics,
  FMX.Objects, FMX.Layouts, FMX.StdCtrls, FMX.ListBox, FMX.Controls.Presentation,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCCustomComponent, FMX.TMSFNCTheme,
  FMX.TMSFNCChart, FMX.TMSFNCChartRangeNavigator, FMX.TMSFNCChartEditor, UChartDemoChrome;
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Types, Classes, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls,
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
    MachineCard: TDemoCard;
    MachineRow: TDemoBox;
    StateLabel: TLabel;
    MachineCaption: TLabel;
    FeedRow: TDemoBox;
    StartButton: TButton;
    PauseButton: TButton;
    LatestButton: TButton;
    KeepLabel: TLabel;
    KeepCombo: TComboBox;
    HoverRow: TDemoBox;
    HoverCheck: TCheckBox;
    HoverLabel: TLabel;
    AlarmCaption: TLabel;
    AlarmNote: TLabel;
    ExportButton: TButton;
    AlarmList: TListBox;
    Charts: TDemoBox;
    TemperatureChart: TTMSFNCChart;
    Navigator: TTMSFNCChartRangeNavigator;
    VibrationChart: TTMSFNCChart;
    ChartLink: TTMSFNCChartLink;
    FeedTimer: TTimer;
    ThemeManager: TTMSFNCThemeManager;
    procedure FormCreate(Sender: TObject);
    procedure FeedTimerTimer(Sender: TObject);
    procedure StartButtonClick(Sender: TObject);
    procedure PauseButtonClick(Sender: TObject);
    procedure KeepComboChange(Sender: TObject);
    procedure LatestButtonClick(Sender: TObject);
    procedure ChartRangeChanged(Sender: TObject);
    procedure AlarmListClick(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure ExportButtonClick(Sender: TObject);
    procedure ThemeComboChange(Sender: TObject);
    procedure CheckLabelClick(Sender: TObject);
  private
    FCount: Integer;
    FAlarms: array of TDateTime;
    FTooHot: Boolean;
    FTooMuch: Boolean;
    FFollow: Boolean;
    FMoving: Boolean;
    function FaultPart(AMiddle: Integer; ALength: Double): Double;
    function Noise(ASeed: Integer): Double;
    procedure AddReading(ATime: TDateTime);
    procedure CheckLimit(var AOver: Boolean; APart: Double; ATime: TDateTime; const AText: string;
      AChart: TTMSFNCChart);
    procedure RemoveOldAlarms;
    function LastTime: TDateTime;
    procedure RunFeed(ARun: Boolean);
    procedure ShowTime(AFrom, ATo: TDateTime);
    procedure ClearAlarm;
    procedure FollowMachine(AFollow: Boolean);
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
  { half an hour of readings before the start, two per second }
  CStartReadings = 3600;
  CStartInterval = 0.5 / SecsPerDay;
  { the time the charts show while they follow the machine }
  CVisible = 3 / MinsPerDay;
  { the limits, as the lines in the charts }
  CTooHot = 80;
  CTooMuch = 4.5;
  { an alarm is over below this part of its limit }
  CBackToNormal = 0.95;
  { every so many readings the fan of the press stops for a while }
  CFaultEvery = 900;
  CFaultAt = 60;

procedure TForm1.FormCreate(Sender: TObject);
var
  I: Integer;
  first: TDateTime;
begin
  first := Now - CStartReadings * CStartInterval;
  TemperatureChart.BeginUpdate;
  VibrationChart.BeginUpdate;
  try
    for I := 1 to CStartReadings do
      AddReading(first + I * CStartInterval);
  finally
    VibrationChart.EndUpdate;
    TemperatureChart.EndUpdate;
  end;
  KeepComboChange(nil);
  StartDemo(Self, ThemeCombo);
  FollowMachine(True);
  RunFeed(True);
end;

{ the readings }

{ how far a fault is: 0 without one, 1 in the middle of it }
function TForm1.FaultPart(AMiddle: Integer; ALength: Double): Double;
begin
  Result := Exp(-Sqr((FCount mod CFaultEvery - AMiddle) / ALength));
end;

{ a small jump between -1 and 1, the same on every run and every framework }
function TForm1.Noise(ASeed: Integer): Double;
begin
  Result := 2 * SampleValue(FCount + ASeed) - 1;
end;

procedure TForm1.AddReading(ATime: TDateTime);
var
  temperature, vibration: Double;
begin
  Inc(FCount);
  temperature := 67 + 2.5 * Sin(FCount / 61) + 0.6 * Noise(0) + 15 * FaultPart(CFaultAt, 18);
  // the press shakes a little before it gets hot
  vibration := 2.6 + 0.4 * Sin(FCount / 37) + 0.2 * Noise(100000) + 2.6 * FaultPart(CFaultAt - 12, 15);
  TemperatureChart.Series[0].AddXYPoint(ATime, temperature);
  VibrationChart.Series[0].AddXYPoint(ATime, vibration);
  CheckLimit(FTooMuch, vibration / CTooMuch, ATime, 'Vibration high', VibrationChart);
  CheckLimit(FTooHot, temperature / CTooHot, ATime, 'Too hot', TemperatureChart);
end;

{ an alarm when a value goes over its limit (APart is above 1): a note on its point and a line in the list; the next
  one waits until the value is well below the limit }
procedure TForm1.CheckLimit(var AOver: Boolean; APart: Double; ATime: TDateTime; const AText: string;
  AChart: TTMSFNCChart);
var
  s: TTMSFNCChartSerie;
begin
  if (APart > 1) and not AOver then
  begin
    AOver := True;
    s := AChart.Series[0];
    s.Points[s.Points.Count - 1].Annotations.Add.Text := AText;
    SetLength(FAlarms, Length(FAlarms) + 1);
    FAlarms[High(FAlarms)] := ATime;
    AlarmList.Items.Insert(0, FormatDateTime('hh:nn:ss', ATime) + '  ' + AText);
  end
  else if APart < CBackToNormal then
    AOver := False;
end;

{ the chart keeps MaxPoints readings: an alarm leaves the list together with its reading }
procedure TForm1.RemoveOldAlarms;
begin
  while (Length(FAlarms) > 0) and (FAlarms[0] < TemperatureChart.Series[0].Points[0].XValue) do
  begin
    FAlarms := Copy(FAlarms, 1, Length(FAlarms) - 1);
    AlarmList.Items.Delete(AlarmList.Items.Count - 1);
  end;
end;

{ the time of the last reading; the clock runs on while the machine is paused }
function TForm1.LastTime: TDateTime;
begin
  Result := TemperatureChart.Series[0].Points[TemperatureChart.Series[0].Points.Count - 1].XValue;
end;

procedure TForm1.FeedTimerTimer(Sender: TObject);
begin
  AddReading(Now);
  RemoveOldAlarms;
  if FFollow and not (IsChecked(HoverCheck) and Assigned(ChartLink.PointerChart)) then
    ShowTime(LastTime - CVisible, LastTime);
end;

procedure TForm1.RunFeed(ARun: Boolean);
begin
  FeedTimer.Enabled := ARun;
  StartButton.Enabled := not ARun;
  PauseButton.Enabled := ARun;
  if ARun then
    SetText(StateLabel, 'Running')
  else
    SetText(StateLabel, 'Paused');
end;

procedure TForm1.StartButtonClick(Sender: TObject);
begin
  RunFeed(True);
end;

procedure TForm1.PauseButtonClick(Sender: TObject);
begin
  RunFeed(False);
end;

procedure TForm1.KeepComboChange(Sender: TObject);
begin
  TemperatureChart.Series[0].MaxPoints := StrToInt(KeepCombo.Items[KeepCombo.ItemIndex]);
  VibrationChart.Series[0].MaxPoints := TemperatureChart.Series[0].MaxPoints;
  RemoveOldAlarms;
end;

{ the time the charts show }

{ from code: FMoving tells it from a zoom or a drag of the user }
procedure TForm1.ShowTime(AFrom, ATo: TDateTime);
begin
  FMoving := True;
  try
    ChartLink.SetRange(AFrom, ATo);
  finally
    FMoving := False;
  end;
end;

{ no alarm is marked; on WEB the browser keeps the row the user clicked until the selection is cleared }
procedure TForm1.ClearAlarm;
begin
  AlarmList.ItemIndex := -1;
  {$IFDEF WEBLIB}
  AlarmList.ClearSelection;
  {$ENDIF}
end;

{ the charts show the last minutes and move along with the machine }
procedure TForm1.FollowMachine(AFollow: Boolean);
begin
  FFollow := AFollow;
  LatestButton.Enabled := not AFollow;
  if AFollow then
  begin
    ClearAlarm;
    ShowTime(LastTime - CVisible, LastTime);
  end;
end;

procedure TForm1.LatestButtonClick(Sender: TObject);
begin
  FollowMachine(True);
end;

procedure TForm1.ChartRangeChanged(Sender: TObject);
begin
  if FMoving then
    Exit;
  ClearAlarm;
  if FFollow then
    FollowMachine(False);
end;

{ the last alarm is the first in the list }
procedure TForm1.AlarmListClick(Sender: TObject);
var
  time: TDateTime;
begin
  if AlarmList.ItemIndex < 0 then
    Exit;
  time := FAlarms[High(FAlarms) - AlarmList.ItemIndex];
  FollowMachine(False);
  ShowTime(time - CVisible / 2, time + CVisible / 2);
end;

{ the charts wait for the pointer from the next reading on }
procedure TForm1.SettingChange(Sender: TObject);
begin
  if FeedTimer.Enabled then
    FeedTimerTimer(nil);
end;

procedure TForm1.ExportButtonClick(Sender: TObject);
begin
  {$IFDEF WEBLIB}
  TemperatureChart.SaveToImage('temperature.png');
  {$ELSE}
  TTMSFNCChartExportWindow.Execute(TemperatureChart);
  {$ENDIF}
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
