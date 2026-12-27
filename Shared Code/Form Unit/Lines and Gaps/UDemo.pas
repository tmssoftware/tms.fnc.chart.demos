unit UDemo;

{ TMS FNC Chart - Lines and Gaps

  The shape of a line (Series Smoothing), what it does at points without a value (Point.Undefined and Series GapMode)
  and another color on one side of a limit (Series Threshold). }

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
    ShapeCaption: TLabel;
    ShapeCombo: TComboBox;
    GapCaption: TLabel;
    GapCombo: TComboBox;
    LimitCaption: TLabel;
    LimitRow: TDemoBox;
    LimitCheck: TCheckBox;
    LimitLabel: TLabel;
    ValueLabel: TLabel;
    ValueCombo: TComboBox;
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
  CMonths: array[0..11] of string = ('Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov',
    'Dec');
  CValues: array[0..11] of Integer = (212, 268, 221, 175, 230, 289, 301, 283, 198, 262, 341, 322);
  { the months without a value }
  CMissingFrom = 5;
  CMissingTo = 6;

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
  for m := 0 to High(CMonths) do
    Chart.Series[0].AddPoint(CValues[m], CMonths[m]).Undefined := (m >= CMissingFrom) and (m <= CMissingTo);
end;

procedure TForm1.ApplySettings;
var
  s: TTMSFNCChartSerie;
begin
  s := Chart.Series[0];
  Chart.BeginUpdate;
  try
    s.Smoothing := TTMSFNCChartLineSmoothing(ShapeCombo.ItemIndex);
    s.GapMode := TTMSFNCChartGapMode(GapCombo.ItemIndex);
    s.Threshold.Enabled := IsChecked(LimitCheck);
    s.Threshold.Value := StrToInt(ValueCombo.Items[ValueCombo.ItemIndex]);
  finally
    Chart.EndUpdate;
  end;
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
