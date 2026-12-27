unit UDemo;

{ TMS FNC Chart - Chart Editor

  TTMSFNCChartEditorDialog lets the user change the chart while the application runs. The settings of the chart go to
  a stream or a file and come back from it (SaveSettingsToStream, LoadSettingsFromStream, SaveSettingsToFile,
  LoadSettingsFromFile). }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Types, System.Classes, Vcl.Controls, Vcl.Forms, Vcl.Graphics, Vcl.StdCtrls, Vcl.ExtCtrls,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCCustomComponent, VCL.TMSFNCTheme,
  VCL.TMSFNCChart, VCL.TMSFNCChartEditor, UChartDemoChrome;
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics,
  FMX.Objects, FMX.Layouts, FMX.StdCtrls, FMX.ListBox, FMX.Controls.Presentation,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCCustomComponent, FMX.TMSFNCTheme,
  FMX.TMSFNCChart, FMX.TMSFNCChartEditor, UChartDemoChrome;
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Types, Classes, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCCustomComponent,
  WEBLib.TMSFNCLooks, WEBLib.TMSFNCTheme, WEBLib.TMSFNCChart, WEBLib.TMSFNCChartEditor, UChartDemoChrome;
  {$ENDIF}

type
  TForm1 = class(TForm)
    Header: TDemoBox;
    ThemeCombo: TComboBox;
    HeaderText: TDemoBox;
    TitleLabel: TLabel;
    DescriptionLabel: TLabel;
    Options: TDemoCard;
    EditorCaption: TLabel;
    EditButton: TButton;
    SettingsCaption: TLabel;
    SettingsButtons: TDemoBox;
    SaveButton: TButton;
    LoadButton: TButton;
    StartButton: TButton;
    ResultNote: TLabel;
    Content: TDemoBox;
    CodeCard: TDemoCard;
    CodeCaption: TLabel;
    CodeText: TDemoCode;
    Chart: TTMSFNCChart;
    ChartEditor: TTMSFNCChartEditorDialog;
    ThemeManager: TTMSFNCThemeManager;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure EditButtonClick(Sender: TObject);
    procedure SaveButtonClick(Sender: TObject);
    procedure LoadButtonClick(Sender: TObject);
    procedure StartButtonClick(Sender: TObject);
    procedure ThemeComboChange(Sender: TObject);
  private
    FStart: TMemoryStream;
    FSaved: TMemoryStream;
    procedure AddData;
    procedure LoadSettings(AStream: TStream);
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
  CRevenue: array[0..1] of array[0..11] of Integer = (
    (212, 226, 241, 255, 270, 289, 301, 283, 318, 334, 352, 371),
    (168, 172, 181, 178, 192, 204, 212, 199, 221, 229, 240, 246));

procedure TForm1.FormCreate(Sender: TObject);
begin
  FStart := TMemoryStream.Create;
  FSaved := TMemoryStream.Create;
  AddData;
  Chart.SaveSettingsToStream(FStart);
  LoadButton.Enabled := False;
  StartDemo(Self, ThemeCombo);
end;

procedure TForm1.FormDestroy(Sender: TObject);
begin
  FSaved.Free;
  FStart.Free;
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

procedure TForm1.EditButtonClick(Sender: TObject);
begin
  ChartEditor.Execute;
end;

procedure TForm1.SaveButtonClick(Sender: TObject);
begin
  FSaved.Clear;
  Chart.SaveSettingsToStream(FSaved);
  LoadButton.Enabled := True;
  SetText(ResultNote, 'Saved.');
end;

procedure TForm1.LoadButtonClick(Sender: TObject);
begin
  LoadSettings(FSaved);
  SetText(ResultNote, 'Loaded.');
end;

procedure TForm1.StartButtonClick(Sender: TObject);
begin
  LoadSettings(FStart);
  SetText(ResultNote, 'Back to the start.');
end;

procedure TForm1.LoadSettings(AStream: TStream);
begin
  AStream.Position := 0;
  Chart.LoadSettingsFromStream(AStream);
end;

procedure TForm1.ThemeComboChange(Sender: TObject);
begin
  ApplyThemeChoice(ThemeCombo, ThemeManager);
end;

end.
