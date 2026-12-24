unit UDemo;

{ TMS FNC Chart - Export and Appearance

  Two charts of a year of sales: the revenue per month of three regions (lines with labels) and the revenue by
  channel (a donut with its labels outside). The page is designed in UDemo.fmx (FMX) and UDemo.dfm (VCL, WEB): the
  charts, their series, legends, titles and "No data" text are set up in the form file; the code adds the sales and
  passes the settings on the left to the charts:
  * Export: the export window of the chart (TTMSFNCChartExportWindow) and the code calls SaveToImage (a size and a
    sharpness), SaveToSVG and CopyToClipboard. Every file goes to a folder in the temporary folder. On WEB the PNG is
    a download, and the window, SVG and the clipboard are not there.
  * Legend of the regions: its position, its own room beside the plot (Beside), items in rows (Wrap) and pages
    (Paging). The donut lists its channels in the legend of its series.
  * Titles: a long title that wraps (Title.WordWrap) and a subtitle (Title.Subtitle).
  * Labels: what a label does where it would cover another (Labels.Overlap), pie labels outside (Labels.PiePosition)
    with their share (Labels.PiePercentage).
  * Look: notes on points (Annotations), 3D (Enable3D), the chart without data (NoDataText) and the animation
    (Revert and Animate: the series grow from the zero line).
  The TTMSFNCThemeManager themes the charts in Fluent Light or Fluent Dark; UChartDemoChrome colors the panels and
  labels from the theme whenever it changes. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Types, System.Classes, System.IOUtils, Vcl.Controls, Vcl.Forms, Vcl.Graphics,
  Vcl.StdCtrls, Vcl.ExtCtrls,
  VCL.TMSFNCTypes, VCL.TMSFNCUtils, VCL.TMSFNCGraphics, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl,
  VCL.TMSFNCCustomComponent, VCL.TMSFNCTheme, VCL.TMSFNCChart, VCL.TMSFNCChartEditor, UChartDemoChrome;
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.IOUtils, FMX.Types, FMX.Controls,
  FMX.Forms, FMX.Graphics, FMX.Objects, FMX.Layouts, FMX.StdCtrls, FMX.ListBox, FMX.Controls.Presentation,
  FMX.TMSFNCTypes, FMX.TMSFNCUtils, FMX.TMSFNCGraphics, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl,
  FMX.TMSFNCCustomComponent, FMX.TMSFNCTheme, FMX.TMSFNCChart, FMX.TMSFNCChartEditor, UChartDemoChrome;
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Types, Classes, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCUtils, WEBLib.TMSFNCGraphics, WEBLib.TMSFNCGraphicsTypes,
  WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCCustomComponent, WEBLib.TMSFNCLooks, WEBLib.TMSFNCTheme, WEBLib.TMSFNCChart,
  UChartDemoChrome;
  {$ENDIF}

type
  TForm1 = class(TForm)
    ThemeManager: TTMSFNCThemeManager;
    Header: TDemoBar;
    ThemeCombo: TComboBox;
    HeaderTexts: TDemoBar;
    TitleLabel: TLabel;
    DescriptionLabel: TLabel;
    Settings: TDemoBar;
    SettingsScroll: TDemoScroll;
    ExportCaption: TLabel;
    ExportWindowButton: TButton;
    PNGButton: TButton;
    SVGButton: TButton;
    CopyButton: TButton;
    ExportNote: TLabel;
    LegendCaption: TLabel;
    LegendCombo: TComboBox;
    BesideRow: TDemoBar;
    BesideCheck: TCheckBox;
    BesideLabel: TLabel;
    WrapRow: TDemoBar;
    WrapCheck: TCheckBox;
    WrapLabel: TLabel;
    PagingRow: TDemoBar;
    PagingCheck: TCheckBox;
    PagingLabel: TLabel;
    TitlesCaption: TLabel;
    TitleWrapRow: TDemoBar;
    TitleWrapCheck: TCheckBox;
    TitleWrapLabel: TLabel;
    SubtitleRow: TDemoBar;
    SubtitleCheck: TCheckBox;
    SubtitleLabel: TLabel;
    LabelsCaption: TLabel;
    OverlapCombo: TComboBox;
    OutsideRow: TDemoBar;
    OutsideCheck: TCheckBox;
    OutsideLabel: TLabel;
    PercentRow: TDemoBar;
    PercentCheck: TCheckBox;
    PercentLabel: TLabel;
    LookCaption: TLabel;
    NotesRow: TDemoBar;
    NotesCheck: TCheckBox;
    NotesLabel: TLabel;
    ThreeDRow: TDemoBar;
    ThreeDCheck: TCheckBox;
    ThreeDLabel: TLabel;
    DataRow: TDemoBar;
    DataCheck: TCheckBox;
    DataLabel: TLabel;
    PlayButton: TButton;
    Content: TDemoBar;
    ChannelChart: TTMSFNCChart;
    RevenueChart: TTMSFNCChart;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure ThemeComboChange(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure DataCheckChange(Sender: TObject);
    procedure CheckLabelClick(Sender: TObject);
    procedure ExportWindowButtonClick(Sender: TObject);
    procedure PNGButtonClick(Sender: TObject);
    procedure SVGButtonClick(Sender: TObject);
    procedure CopyButtonClick(Sender: TObject);
    procedure PlayButtonClick(Sender: TObject);
  private
    procedure AddSales;
    procedure ClearSales;
    procedure ApplySettings;
    procedure Play;
    {$IFNDEF WEBLIB}
    procedure ShowSaved(const AFileName: string);
    {$ENDIF}
    procedure ThemeChanged(Sender: TObject);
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
  { a note on a point: the region (series), the month (point) and its text }
  TDemoNote = record
    Region: Integer;
    Month: Integer;
    Text: string;
  end;

const
  CMonths: array[0..11] of string = ('Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov',
    'Dec');
  { the revenue (thousands) of the North, South and West regions per month }
  CRevenue: array[0..2] of array[0..11] of Integer = (
    (142, 128, 151, 163, 170, 184, 176, 169, 188, 201, 226, 254),
    (118, 112, 125, 139, 152, 171, 188, 192, 166, 149, 158, 187),
    (86, 91, 97, 104, 112, 119, 117, 121, 129, 137, 152, 171));
  { the revenue (thousands) of the year by sales channel }
  CChannels: array[0..3] of string = ('Stores', 'Online', 'Partners', 'Marketplace');
  CChannelRevenue: array[0..3] of Integer = (1538, 1312, 436, 254);
  { the notes on points }
  CNotes: array[0..1] of TDemoNote = (
    (Region: 2; Month: 3; Text: 'Spring promotion'),
    (Region: 2; Month: 8; Text: 'New store'));
  { the notes sit under their points, in the free room under the lowest line, away from the labels above them }
  CNoteOffsetY = 48;
  { the legend positions of the legend list }
  CLegendPositions: array[0..4] of TTMSFNCChartLegendPosition = (lpTopCenter, lpCenterRight, lpBottomCenter,
    lpCenterLeft, lpTopLeft);
  CSubtitle = 'Thousands';
  {$IFNDEF WEBLIB}
  { the folder of the demo's files in the temporary folder: the notes name it, not the whole path, which wraps over
    several lines on macOS }
  CExportFolderName = 'TMS FNC Chart Export demo';
  {$ENDIF}
  { the size and sharpness of the PNG }
  CPNGWidth = 800;
  CPNGHeight = 450;
  CPNGSharpness = 2;

{ the folder the demo saves its files in: a folder of its own in the temporary folder (System.IOUtils: FMX has a
  TPath of its own) }
{$IFNDEF WEBLIB}
function ExportFolder: string;
begin
  Result := System.IOUtils.TPath.Combine(System.IOUtils.TPath.GetTempPath, CExportFolderName);
  ForceDirectories(Result);
end;
{$ENDIF}

procedure TForm1.FormCreate(Sender: TObject);
begin
  OrderTabs(Self);
  SizeTexts(Self);
  LimitFormSize(Self);
  {$IFDEF WEBLIB}
  // a WEB chart saves a PNG as a download; the export window, SVG and the clipboard are not on WEB
  ExportWindowButton.Visible := False;
  SVGButton.Visible := False;
  CopyButton.Visible := False;
  SetText(ExportNote, 'The PNG comes as a download of the browser.');
  {$ELSE}
  SetText(ExportNote, 'Files go to "' + CExportFolderName + '" in the temporary folder.');
  {$ENDIF}
  AddSales;
  ApplySettings;
  Play;
  TTMSFNCTheme.AddChangeListener({$IFDEF WEBLIB}@{$ENDIF}ThemeChanged);
  ThemeChanged(nil);
end;

procedure TForm1.FormDestroy(Sender: TObject);
begin
  TTMSFNCTheme.RemoveChangeListener({$IFDEF WEBLIB}@{$ENDIF}ThemeChanged);
end;

{ the points of both charts and the notes on points }
procedure TForm1.AddSales;
var
  r, m, I: Integer;
  note: TTMSFNCChartAnnotation;
begin
  RevenueChart.BeginUpdate;
  try
    for r := 0 to High(CRevenue) do
      for m := 0 to High(CMonths) do
        RevenueChart.Series[r].AddPoint(CRevenue[r][m], CMonths[m]);
    for I := 0 to High(CNotes) do
    begin
      note := RevenueChart.Series[CNotes[I].Region].Points[CNotes[I].Month].Annotations.Add;
      note.Text := CNotes[I].Text;
      note.OffsetY := CNoteOffsetY;
    end;
  finally
    RevenueChart.EndUpdate;
  end;
  ChannelChart.BeginUpdate;
  try
    for I := 0 to High(CChannels) do
      ChannelChart.Series[0].AddPoint(CChannelRevenue[I], gcNull, CChannels[I]);
  finally
    ChannelChart.EndUpdate;
  end;
end;

{ the charts without points show their "No data" text }
procedure TForm1.ClearSales;
var
  I: Integer;
begin
  for I := 0 to RevenueChart.Series.Count - 1 do
    RevenueChart.Series[I].Points.Clear;
  ChannelChart.Series[0].Points.Clear;
end;

{ the charts as the settings say }
procedure TForm1.ApplySettings;
var
  I, J, K: Integer;
  s: TTMSFNCChartSerie;
  charts: array[0..1] of TTMSFNCChart;
begin
  RevenueChart.BeginUpdate;
  ChannelChart.BeginUpdate;
  try
    charts[0] := RevenueChart;
    charts[1] := ChannelChart;
    for I := 0 to High(charts) do
    begin
      charts[I].Title.WordWrap := IsChecked(TitleWrapCheck);
      if IsChecked(SubtitleCheck) then
        charts[I].Title.Subtitle := CSubtitle
      else
        charts[I].Title.Subtitle := '';
    end;
    // the legend of the regions; the donut lists its channels in a legend of its series
    RevenueChart.Legend.Position := CLegendPositions[LegendCombo.ItemIndex];
    RevenueChart.Legend.Beside := IsChecked(BesideCheck);
    RevenueChart.Legend.Wrap := IsChecked(WrapCheck);
    RevenueChart.Legend.Paging := IsChecked(PagingCheck);

    for I := 0 to RevenueChart.Series.Count - 1 do
    begin
      s := RevenueChart.Series[I];
      s.Labels.Overlap := TTMSFNCChartLabelsOverlap(OverlapCombo.ItemIndex);
      s.Enable3D := IsChecked(ThreeDCheck);
      for J := 0 to s.Points.Count - 1 do
        for K := 0 to s.Points[J].Annotations.Count - 1 do
          s.Points[J].Annotations[K].Visible := IsChecked(NotesCheck);
    end;
    s := ChannelChart.Series[0];
    if IsChecked(OutsideCheck) then
      s.Labels.PiePosition := lpOutside
    else
      s.Labels.PiePosition := lpInside;
    s.Labels.PiePercentage := IsChecked(PercentCheck);
    s.Enable3D := IsChecked(ThreeDCheck);
  finally
    ChannelChart.EndUpdate;
    RevenueChart.EndUpdate;
  end;
end;

{ the series grow from the zero line to their values (Revert) }
procedure TForm1.Play;

  procedure Grow(ASerie: TTMSFNCChartSerie);
  begin
    ASerie.Revert := True;
    ASerie.Animate;
  end;

var
  I: Integer;
begin
  for I := 0 to RevenueChart.Series.Count - 1 do
    Grow(RevenueChart.Series[I]);
  Grow(ChannelChart.Series[0]);
end;

{$IFNDEF WEBLIB}
procedure TForm1.ShowSaved(const AFileName: string);
begin
  SetText(ExportNote, 'Saved ' + ExtractFileName(AFileName) + ' in "' + CExportFolderName + '".');
end;
{$ENDIF}

procedure TForm1.SettingChange(Sender: TObject);
begin
  ApplySettings;
end;

procedure TForm1.DataCheckChange(Sender: TObject);
begin
  if IsChecked(DataCheck) then
  begin
    AddSales;
    ApplySettings;
    Play;
  end
  else
    ClearSales;
end;

{ a click on the label of a check box toggles it }
procedure TForm1.CheckLabelClick(Sender: TObject);
begin
  ToggleRowCheck(Sender as TLabel);
end;

{ the export window: format, size, sharpness, colors and background, with the code of the same export }
procedure TForm1.ExportWindowButtonClick(Sender: TObject);
begin
  {$IFNDEF WEBLIB}
  TTMSFNCChartExportWindow.Execute(RevenueChart);
  {$ENDIF}
end;

{ a PNG of 800 x 450 at sharpness 2: 1600 x 900 pixels }
procedure TForm1.PNGButtonClick(Sender: TObject);
var
  f: string;
begin
  {$IFDEF WEBLIB}
  f := 'revenue.png';
  {$ELSE}
  f := System.IOUtils.TPath.Combine(ExportFolder, 'revenue.png');
  {$ENDIF}
  RevenueChart.SaveToImage(f, CPNGWidth, CPNGHeight, CPNGSharpness);
  {$IFNDEF WEBLIB}
  ShowSaved(f);
  {$ENDIF}
end;

procedure TForm1.SVGButtonClick(Sender: TObject);
{$IFNDEF WEBLIB}
var
  f: string;
{$ENDIF}
begin
  {$IFNDEF WEBLIB}
  f := System.IOUtils.TPath.Combine(ExportFolder, 'revenue.svg');
  RevenueChart.SaveToSVG(f);
  ShowSaved(f);
  {$ENDIF}
end;

procedure TForm1.CopyButtonClick(Sender: TObject);
begin
  {$IFNDEF WEBLIB}
  RevenueChart.CopyToClipboard;
  SetText(ExportNote, 'The chart is on the clipboard: paste it in a document.');
  {$ENDIF}
end;

procedure TForm1.PlayButtonClick(Sender: TObject);
begin
  Play;
end;

procedure TForm1.ThemeComboChange(Sender: TObject);
begin
  ApplyThemeChoice(ThemeCombo, ThemeManager);
end;

{ the panels and labels take the colors of the theme in effect }
procedure TForm1.ThemeChanged(Sender: TObject);
var
  c: TDemoColors;
begin
  if csDestroying in ComponentState then
    Exit;
  c := ThemeColors;
  PaintForm(Self, c);
  PaintBars([Content], c.Window);
  PaintBars([Header, HeaderTexts, Settings, BesideRow, WrapRow, PagingRow, TitleWrapRow, SubtitleRow, OutsideRow,
    PercentRow, NotesRow, ThreeDRow, DataRow], c.Surface);
  PaintTexts([TitleLabel, ExportCaption, LegendCaption, TitlesCaption, LabelsCaption, LookCaption, BesideLabel,
    WrapLabel, PagingLabel, TitleWrapLabel, SubtitleLabel, OutsideLabel, PercentLabel, NotesLabel, ThreeDLabel,
    DataLabel], c.Text);
  PaintTexts([DescriptionLabel, ExportNote], c.Secondary);
  ShowThemeChoice(ThemeCombo);
end;

end.
