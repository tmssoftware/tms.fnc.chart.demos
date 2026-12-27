unit UDemo;

{ TMS FNC Chart - Export

  The chart as a PNG in its own size and sharpness (SaveToImage), as an SVG drawing (SaveToSVG), as a PDF
  (TTMSFNCChartPDFIO) and on the clipboard (CopyToClipboard), in the colors of the screen or of the light or dark
  theme (ExportOptions.Colors). TTMSFNCChartExportWindow offers it all in a window of its own. On WEB the PNG is a
  download; the other ways need a desktop or mobile app. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Types, System.Classes, Vcl.Controls, Vcl.Forms, Vcl.Graphics, Vcl.StdCtrls, Vcl.ExtCtrls,
  System.IOUtils,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCCustomComponent, VCL.TMSFNCTheme,
  VCL.TMSFNCChart, VCL.TMSFNCChartPDFIO, VCL.TMSFNCChartEditor, UChartDemoChrome;
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics,
  FMX.Objects, FMX.Layouts, FMX.StdCtrls, FMX.ListBox, FMX.Controls.Presentation, System.IOUtils,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCCustomComponent, FMX.TMSFNCTheme,
  FMX.TMSFNCChart, FMX.TMSFNCChartPDFIO, FMX.TMSFNCChartEditor, UChartDemoChrome;
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Types, Classes, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCCustomComponent,
  WEBLib.TMSFNCLooks, WEBLib.TMSFNCTheme, WEBLib.TMSFNCChart, WEBLib.TMSFNCChartPDFIO, UChartDemoChrome;
  {$ENDIF}

type
  TForm1 = class(TForm)
    Header: TDemoBox;
    ThemeCombo: TComboBox;
    HeaderText: TDemoBox;
    TitleLabel: TLabel;
    DescriptionLabel: TLabel;
    Options: TDemoCard;
    PictureCaption: TLabel;
    SizeLabel: TLabel;
    SizeCombo: TComboBox;
    SharpnessLabel: TLabel;
    SharpnessCombo: TComboBox;
    ColorsLabel: TLabel;
    ColorsCombo: TComboBox;
    SaveButtons: TDemoBox;
    PNGButton: TButton;
    SVGButton: TButton;
    PDFButton: TButton;
    CopyButton: TButton;
    ResultNote: TLabel;
    WindowCaption: TLabel;
    WindowButton: TButton;
    Content: TDemoBox;
    CodeCard: TDemoCard;
    CodeCaption: TLabel;
    CodeText: TDemoCode;
    Chart: TTMSFNCChart;
    ThemeManager: TTMSFNCThemeManager;
    procedure FormCreate(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure PNGButtonClick(Sender: TObject);
    procedure SVGButtonClick(Sender: TObject);
    procedure PDFButtonClick(Sender: TObject);
    procedure CopyButtonClick(Sender: TObject);
    procedure WindowButtonClick(Sender: TObject);
    procedure ThemeComboChange(Sender: TObject);
  private
    procedure AddData;
    function ExportFile(const AName: string): string;
    procedure ShowSaved(const AName: string);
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
  { a size of the picture, in the order of the list }
  TPictureSize = record
    Width: Integer;
    Height: Integer;
  end;

const
  CMonths: array[0..11] of string = ('Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov',
    'Dec');
  { the revenue (thousands) of the regions per month }
  CRevenue: array[0..1] of array[0..11] of Integer = (
    (212, 226, 241, 255, 270, 289, 301, 283, 318, 334, 352, 371),
    (168, 172, 181, 178, 192, 204, 212, 199, 221, 229, 240, 246));
  CSizes: array[0..2] of TPictureSize = ((Width: 800; Height: 450), (Width: 1200; Height: 675),
    (Width: 1600; Height: 900));
  { the folder of the files in the temporary folder: the note names it, not the whole path }
  CFolder = 'TMS FNC Chart Export demo';

procedure TForm1.FormCreate(Sender: TObject);
begin
  AddData;
  {$IFDEF WEBLIB}
  SVGButton.Enabled := False;
  PDFButton.Enabled := False;
  CopyButton.Enabled := False;
  WindowButton.Enabled := False;
  SetText(ResultNote, 'The PNG is a download of the browser.');
  {$ELSE}
  SetText(ResultNote, 'Files go to "' + CFolder + '" in the temporary folder.');
  {$ENDIF}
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

{ the full name of a file the demo saves; a browser saves a download by its name }
function TForm1.ExportFile(const AName: string): string;
begin
  {$IFDEF WEBLIB}
  Result := AName;
  {$ELSE}
  Result := System.IOUtils.TPath.Combine(System.IOUtils.TPath.GetTempPath, CFolder);
  ForceDirectories(Result);
  Result := System.IOUtils.TPath.Combine(Result, AName);
  {$ENDIF}
end;

procedure TForm1.ShowSaved(const AName: string);
begin
  {$IFDEF WEBLIB}
  SetText(ResultNote, AName + ' is a download of the browser.');
  {$ELSE}
  SetText(ResultNote, 'Saved ' + AName + ' in "' + CFolder + '" in the temporary folder.');
  {$ENDIF}
end;

{ the colors of every export }
procedure TForm1.SettingChange(Sender: TObject);
begin
  Chart.ExportOptions.Colors := TTMSFNCChartExportColors(ColorsCombo.ItemIndex);
end;

procedure TForm1.PNGButtonClick(Sender: TObject);
var
  size: TPictureSize;
begin
  size := CSizes[SizeCombo.ItemIndex];
  // the sharpness is 1, 2 or 3 times, in the order of the list
  Chart.SaveToImage(ExportFile('chart.png'), size.Width, size.Height, SharpnessCombo.ItemIndex + 1);
  ShowSaved('chart.png');
end;

procedure TForm1.SVGButtonClick(Sender: TObject);
begin
  {$IFNDEF WEBLIB}
  Chart.SaveToSVG(ExportFile('chart.svg'));
  ShowSaved('chart.svg');
  {$ENDIF}
end;

procedure TForm1.PDFButtonClick(Sender: TObject);
{$IFNDEF WEBLIB}
var
  pdf: TTMSFNCChartPDFIO;
{$ENDIF}
begin
  {$IFNDEF WEBLIB}
  pdf := TTMSFNCChartPDFIO.Create(Self);
  try
    pdf.Chart := Chart;
    pdf.Save(ExportFile('chart.pdf'));
  finally
    pdf.Free;
  end;
  ShowSaved('chart.pdf');
  {$ENDIF}
end;

procedure TForm1.CopyButtonClick(Sender: TObject);
begin
  {$IFNDEF WEBLIB}
  Chart.CopyToClipboard;
  SetText(ResultNote, 'The chart is on the clipboard: paste it in a document.');
  {$ENDIF}
end;

procedure TForm1.WindowButtonClick(Sender: TObject);
begin
  {$IFNDEF WEBLIB}
  TTMSFNCChartExportWindow.Execute(Chart);
  {$ENDIF}
end;

procedure TForm1.ThemeComboChange(Sender: TObject);
begin
  ApplyThemeChoice(ThemeCombo, ThemeManager);
end;

end.
