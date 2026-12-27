unit UDemo;

{ TMS FNC Chart - Tooltips and Crosshair

  What a chart shows at the pointer: a tooltip per point (InteractionOptions.ShowTooltips) and a crosshair that
  follows the pointer or the nearest point (Crosshair). With AllowKeyboardNavigation the arrow keys walk the points,
  and code can point too (HighlightPoint). }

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
    PointerCaption: TLabel;
    TooltipsRow: TDemoBox;
    TooltipsCheck: TCheckBox;
    TooltipsLabel: TLabel;
    CrosshairRow: TDemoBox;
    CrosshairCheck: TCheckBox;
    CrosshairLabel: TLabel;
    FollowLabel: TLabel;
    FollowCombo: TComboBox;
    KeysCaption: TLabel;
    KeysRow: TDemoBox;
    KeysCheck: TCheckBox;
    KeysLabel: TLabel;
    KeysNote: TLabel;
    CodeWayCaption: TLabel;
    HighestButton: TButton;
    Content: TDemoBox;
    CodeCard: TDemoCard;
    CodeCaption: TLabel;
    CodeText: TDemoCode;
    Chart: TTMSFNCChart;
    ThemeManager: TTMSFNCThemeManager;
    procedure FormCreate(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure HighestButtonClick(Sender: TObject);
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
  { the revenue (thousands) of the regions per month }
  CRevenue: array[0..2] of array[0..11] of Integer = (
    (212, 226, 241, 255, 270, 289, 301, 283, 318, 334, 352, 371),
    (168, 172, 181, 178, 192, 204, 212, 199, 221, 229, 240, 246),
    (121, 128, 125, 134, 140, 146, 153, 149, 158, 164, 171, 179));

procedure TForm1.FormCreate(Sender: TObject);
begin
  AddData;
  ApplySettings;
  StartDemo(Self, ThemeCombo);
end;

procedure TForm1.AddData;
var
  s, m: Integer;
begin
  Chart.BeginUpdate;
  try
    for s := 0 to High(CRevenue) do
      for m := 0 to High(CMonths) do
        Chart.Series[s].AddPoint(CRevenue[s][m], CMonths[m]);
  finally
    Chart.EndUpdate;
  end;
end;

procedure TForm1.ApplySettings;
begin
  Chart.BeginUpdate;
  try
    Chart.InteractionOptions.ShowTooltips := IsChecked(TooltipsCheck);
    Chart.InteractionOptions.AllowKeyboardNavigation := IsChecked(KeysCheck);
    Chart.Crosshair.Visible := IsChecked(CrosshairCheck);
    if FollowCombo.ItemIndex = 0 then
      Chart.Crosshair.Modes := [ccmContinuous]
    else
      Chart.Crosshair.Modes := [ccmPointBased];
  finally
    Chart.EndUpdate;
  end;
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  ApplySettings;
end;

{ the highest value of the first series }
procedure TForm1.HighestButtonClick(Sender: TObject);
var
  I, highest: Integer;
begin
  highest := 0;
  for I := 1 to High(CMonths) do
    if CRevenue[0][I] > CRevenue[0][highest] then
      highest := I;
  Chart.HighlightPoint(0, highest);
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
