unit UDemo;

{ TMS FNC Chart - Themes and Look

  Two charts with the same data: the left one switches between the modern and the classic look (Chart.Look) and has
  the settings of the modern look (ModernAppearance); the right one stays classic. The theme choice lists every theme
  of TMS FNC Core. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Types, System.Classes, Vcl.Controls, Vcl.Forms, Vcl.Graphics, Vcl.StdCtrls, Vcl.ExtCtrls,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCCustomComponent, VCL.TMSFNCTheme,
  VCL.TMSFNCChart, VCL.TMSFNCLooks, UChartDemoChrome;
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics,
  FMX.Objects, FMX.Layouts, FMX.StdCtrls, FMX.ListBox, FMX.Controls.Presentation,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCCustomComponent, FMX.TMSFNCTheme,
  FMX.TMSFNCChart, FMX.TMSFNCLooks, UChartDemoChrome;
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
    LookCaption: TLabel;
    LookCombo: TComboBox;
    ModernCaption: TLabel;
    CornerLabel: TLabel;
    CornerCombo: TComboBox;
    GapLabel: TLabel;
    GapCombo: TComboBox;
    FadeRow: TDemoBox;
    FadeCheck: TCheckBox;
    FadeLabel: TLabel;
    ThemeNote: TLabel;
    Content: TDemoBox;
    CodeCard: TDemoCard;
    CodeCaption: TLabel;
    CodeText: TDemoCode;
    ChartArea: TDemoBox;
    LeftChart: TTMSFNCChart;
    RightChart: TTMSFNCChart;
    ThemeManager: TTMSFNCThemeManager;
    procedure FormCreate(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure ThemeComboChange(Sender: TObject);
    procedure CheckLabelClick(Sender: TObject);
  private
    procedure AddThemes;
    procedure AddData(AChart: TTMSFNCChart);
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
  CMonths: array[0..5] of string = ('Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun');
  { the target, and the revenue of the North and South regions per month }
  CValues: array[0..2] of array[0..5] of Integer = ((250, 260, 270, 280, 290, 300), (212, 226, 241, 255, 270, 289),
    (168, 172, 181, 178, 192, 204));

procedure TForm1.FormCreate(Sender: TObject);
begin
  AddThemes;
  AddData(LeftChart);
  AddData(RightChart);
  ApplySettings;
  StartDemo(Self, ThemeCombo);
end;

{ every theme of TMS FNC Core }
procedure TForm1.AddThemes;
var
  names: TStringList;
  I: Integer;
begin
  ThemeCombo.Items.Clear;
  names := TTMSFNCTheme.ThemeNames;
  try
    for I := 0 to names.Count - 1 do
      ThemeCombo.Items.Add(names[I]);
  finally
    names.Free;
  end;
end;

procedure TForm1.AddData(AChart: TTMSFNCChart);
var
  s, m: Integer;
begin
  AChart.BeginUpdate;
  try
    for s := 0 to High(CValues) do
      for m := 0 to High(CMonths) do
        AChart.Series[s].AddPoint(CValues[s][m], CMonths[m]);
  finally
    AChart.EndUpdate;
  end;
end;

procedure TForm1.ApplySettings;
begin
  LeftChart.BeginUpdate;
  try
    if LookCombo.ItemIndex = 0 then
      LeftChart.Look := lkModern
    else
      LeftChart.Look := lkClassic;
    LeftChart.Title.Text := LookCombo.Items[LookCombo.ItemIndex] + ' look';
    LeftChart.ModernAppearance.BarCornerRadius := StrToInt(CornerCombo.Items[CornerCombo.ItemIndex]);
    LeftChart.ModernAppearance.BarGroupGap := StrToInt(GapCombo.Items[GapCombo.ItemIndex]);
    LeftChart.ModernAppearance.AreaFade := IsChecked(FadeCheck);
  finally
    LeftChart.EndUpdate;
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
