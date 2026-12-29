unit UDemo;

{ TMS FNC Chart - Zoom and Navigator

  Zooming and panning as in web charts (InteractionOptions.ModernZoomPan) in one direction (ScaleMode), inside the
  data (PanningLimitedToData), and a TTMSFNCChartRangeNavigator that shows the whole run and selects the part the
  chart shows. Both share a TTMSFNCChartLink. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Types, System.Classes, Vcl.Controls, Vcl.Forms, Vcl.Graphics, Vcl.StdCtrls, Vcl.ExtCtrls,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCCustomComponent, VCL.TMSFNCTheme,
  VCL.TMSFNCChart, VCL.TMSFNCChartRangeNavigator, UChartDemoChrome;
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics,
  FMX.Objects, FMX.Layouts, FMX.StdCtrls, FMX.ListBox, FMX.Controls.Presentation,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCCustomComponent, FMX.TMSFNCTheme,
  FMX.TMSFNCChart, FMX.TMSFNCChartRangeNavigator, UChartDemoChrome;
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
    Options: TDemoCard;
    ZoomCaption: TLabel;
    DirectionLabel: TLabel;
    DirectionCombo: TComboBox;
    ModernRow: TDemoBox;
    ModernCheck: TCheckBox;
    ModernLabel: TLabel;
    LimitRow: TDemoBox;
    LimitCheck: TCheckBox;
    LimitLabel: TLabel;
    ResetButton: TButton;
    MonthButton: TButton;
    NavigatorCaption: TLabel;
    NavigatorRow: TDemoBox;
    NavigatorCheck: TCheckBox;
    NavigatorLabel: TLabel;
    TryCaption: TLabel;
    TryText: TLabel;
    Content: TDemoBox;
    CodeCard: TDemoCard;
    CodeCaption: TLabel;
    CodeText: TDemoCode;
    ChartArea: TDemoBox;
    Navigator: TTMSFNCChartRangeNavigator;
    Chart: TTMSFNCChart;
    ChartLink: TTMSFNCChartLink;
    ThemeManager: TTMSFNCThemeManager;
    procedure FormCreate(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure ResetButtonClick(Sender: TObject);
    procedure MonthButtonClick(Sender: TObject);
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
  CDays = 365;
  CYear = 2026;

procedure TForm1.FormCreate(Sender: TObject);
begin
  AddData;
  ApplySettings;
  StartDemo(Self, ThemeCombo);
end;

{ a year with a summer, busy weekends and some noise that is the same on every run }
procedure TForm1.AddData;
var
  I: Integer;
begin
  Chart.BeginUpdate;
  try
    for I := 0 to CDays - 1 do
      Chart.Series[0].AddXYPoint(EncodeDate(CYear, 1, 1) + I,
        300 + 120 * Sin(2 * Pi * (I - 80) / CDays) + 40 * Sin(2 * Pi * I / 7) + 18 * Sin(I * 1.7));
  finally
    Chart.EndUpdate;
  end;
end;

procedure TForm1.ApplySettings;
begin
  Chart.InteractionOptions.ModernZoomPan := IsChecked(ModernCheck);
  Chart.InteractionOptions.PanningLimitedToData := IsChecked(LimitCheck);
  if DirectionCombo.ItemIndex = 0 then
    Chart.InteractionOptions.ScaleMode := smHorizontal
  else
    Chart.InteractionOptions.ScaleMode := smVertical;
  Navigator.Visible := IsChecked(NavigatorCheck);
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  ApplySettings;
end;

procedure TForm1.ResetButtonClick(Sender: TObject);
begin
  Chart.ResetZoom;
  ChartLink.ResetRange;
end;

{ the range the linked charts show, from code }
procedure TForm1.MonthButtonClick(Sender: TObject);
begin
  ChartLink.SetRange(EncodeDate(CYear, 6, 1), EncodeDate(CYear, 7, 1));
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
