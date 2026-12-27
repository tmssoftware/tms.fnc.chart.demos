unit UDemo;

{ TMS FNC Chart - Multiple Axes

  Every series has its own Y axis: its side (YValues.Positions), its title and its range. With a common range
  (AutoYRange) the series share one scale. }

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
    RainCaption: TLabel;
    RainLabel: TLabel;
    RainCombo: TComboBox;
    TemperatureCaption: TLabel;
    TemperatureLabel: TLabel;
    TemperatureCombo: TComboBox;
    AxesCaption: TLabel;
    TitlesRow: TDemoBox;
    TitlesCheck: TCheckBox;
    TitlesLabel: TLabel;
    CommonRow: TDemoBox;
    CommonCheck: TCheckBox;
    CommonLabel: TLabel;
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
    procedure ShowAxis(ASerie: TTMSFNCChartSerie; ASide: Integer; const ATitle: string);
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
  CRain: array[0..11] of Integer = (68, 55, 60, 48, 57, 70, 76, 78, 66, 72, 80, 74);
  CTemperature: array[0..11] of Integer = (4, 5, 8, 11, 15, 18, 20, 20, 17, 13, 8, 5);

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
  Chart.BeginUpdate;
  try
    for m := 0 to High(CMonths) do
    begin
      Chart.Series[0].AddPoint(CRain[m], CMonths[m]);
      Chart.Series[1].AddPoint(CTemperature[m], CMonths[m]);
    end;
  finally
    Chart.EndUpdate;
  end;
end;

procedure TForm1.ApplySettings;
begin
  Chart.BeginUpdate;
  try
    ShowAxis(Chart.Series[0], RainCombo.ItemIndex, 'Rain');
    ShowAxis(Chart.Series[1], TemperatureCombo.ItemIndex, 'Temperature');
  finally
    Chart.EndUpdate;
  end;
end;

{ the Y axis of a series on its side: 0 is the left one }
procedure TForm1.ShowAxis(ASerie: TTMSFNCChartSerie; ASide: Integer; const ATitle: string);
begin
  if IsChecked(CommonCheck) then
    ASerie.AutoYRange := arCommonZeroBased
  else
    ASerie.AutoYRange := arEnabledZeroBased;
  if ASide = 0 then
    ASerie.YValues.Positions := [ypLeft]
  else
    ASerie.YValues.Positions := [ypRight];
  if IsChecked(TitlesCheck) then
    ASerie.YValues.Title.Text := ATitle
  else
    ASerie.YValues.Title.Text := '';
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
