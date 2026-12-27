unit UDemo;

{ TMS FNC Chart - Linked Charts

  Two charts with the same TTMSFNCChartLink (Chart.Link) share the visible range of the X axis, the line at the
  pointer and one tooltip with the values of both. }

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
    LinkCaption: TLabel;
    LinkedRow: TDemoBox;
    LinkedCheck: TCheckBox;
    LinkedLabel: TLabel;
    ResetButton: TButton;
    TryCaption: TLabel;
    TryText: TLabel;
    Content: TDemoBox;
    CodeCard: TDemoCard;
    CodeCaption: TLabel;
    CodeText: TDemoCode;
    ChartArea: TDemoBox;
    OrdersChart: TTMSFNCChart;
    ReturnsChart: TTMSFNCChart;
    ChartLink: TTMSFNCChartLink;
    ThemeManager: TTMSFNCThemeManager;
    procedure FormCreate(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure ResetButtonClick(Sender: TObject);
    procedure ThemeComboChange(Sender: TObject);
    procedure CheckLabelClick(Sender: TObject);
  private
    procedure AddDays;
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
  CDays = 90;

procedure TForm1.FormCreate(Sender: TObject);
begin
  AddDays;
  StartDemo(Self, ThemeCombo);
end;

procedure TForm1.AddDays;
var
  I: Integer;
  day: TDateTime;
begin
  OrdersChart.BeginUpdate;
  ReturnsChart.BeginUpdate;
  try
    for I := 0 to CDays - 1 do
    begin
      day := EncodeDate(2026, 3, 1) + I;
      OrdersChart.Series[0].AddXYPoint(day, 240 + I + 60 * Sin(I / 9) + 25 * Sin(I * 1.7));
      ReturnsChart.Series[0].AddXYPoint(day, 24 - I / 9 + 6 * Sin(I / 9 + 1) + 3 * Sin(I * 2.3));
    end;
  finally
    ReturnsChart.EndUpdate;
    OrdersChart.EndUpdate;
  end;
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  if IsChecked(LinkedCheck) then
    ReturnsChart.Link := ChartLink
  else
    ReturnsChart.Link := nil;
end;

procedure TForm1.ResetButtonClick(Sender: TObject);
begin
  OrdersChart.ResetZoom;
  ReturnsChart.ResetZoom;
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
