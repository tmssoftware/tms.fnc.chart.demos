unit UDemo;

{ TMS FNC Chart - Reference Lines

  A line for a limit and a band for a good range on the Y axis (Series YValues.ReferenceLines), each with its own
  text. }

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
    LineCaption: TLabel;
    LineRow: TDemoBox;
    LineCheck: TCheckBox;
    LineLabel: TLabel;
    LimitLabel: TLabel;
    LimitCombo: TComboBox;
    BandCaption: TLabel;
    BandRow: TDemoBox;
    BandCheck: TCheckBox;
    BandLabel: TLabel;
    FromLabel: TLabel;
    FromCombo: TComboBox;
    ToLabel: TLabel;
    ToCombo: TComboBox;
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
    procedure AddTemperatures;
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
  CDays = 7;
  CReadingsPerDay = 6;

procedure TForm1.FormCreate(Sender: TObject);
begin
  AddTemperatures;
  ApplySettings;
  StartDemo(Self, ThemeCombo);
end;

{ a reading every four hours, for a week }
procedure TForm1.AddTemperatures;
var
  I: Integer;
begin
  for I := 0 to CDays * CReadingsPerDay do
    Chart.Series[0].AddXYPoint(EncodeDate(2026, 3, 16) + I / CReadingsPerDay, 19.5 + 3.2 * Sin(I / 3 - 1.2) + I * 0.07);
end;

procedure TForm1.ApplySettings;
var
  lines: TTMSFNCChartReferenceLines;
begin
  lines := Chart.Series[0].YValues.ReferenceLines;
  Chart.BeginUpdate;
  try
    lines.Clear;
    if IsChecked(LineCheck) then
      lines.AddLine(StrToInt(LimitCombo.Items[LimitCombo.ItemIndex]), 'Too warm');
    if IsChecked(BandCheck) then
      lines.AddBand(StrToInt(FromCombo.Items[FromCombo.ItemIndex]), StrToInt(ToCombo.Items[ToCombo.ItemIndex]), 'Good');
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
