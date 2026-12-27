unit UDemo;

{ TMS FNC Chart - Titles and Legend

  The title with its second line (Title.Subtitle) and wrapping, the place and the layout of the legend (Legend
  Position, Beside, Wrap and Paging) and the text of a chart without data (NoDataText). }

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
    TitleCaption: TLabel;
    SubtitleRow: TDemoBox;
    SubtitleCheck: TCheckBox;
    SubtitleLabel: TLabel;
    WrapTitleRow: TDemoBox;
    WrapTitleCheck: TCheckBox;
    WrapTitleLabel: TLabel;
    LegendCaption: TLabel;
    PlaceLabel: TLabel;
    PlaceCombo: TComboBox;
    BesideRow: TDemoBox;
    BesideCheck: TCheckBox;
    BesideLabel: TLabel;
    RowsRow: TDemoBox;
    RowsCheck: TCheckBox;
    RowsLabel: TLabel;
    PagesRow: TDemoBox;
    PagesCheck: TCheckBox;
    PagesLabel: TLabel;
    DataCaption: TLabel;
    DataButtons: TDemoBox;
    ClearButton: TButton;
    FillButton: TButton;
    Content: TDemoBox;
    CodeCard: TDemoCard;
    CodeCaption: TLabel;
    CodeText: TDemoCode;
    Chart: TTMSFNCChart;
    ThemeManager: TTMSFNCThemeManager;
    procedure FormCreate(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure ClearButtonClick(Sender: TObject);
    procedure FillButtonClick(Sender: TObject);
    procedure ThemeComboChange(Sender: TObject);
    procedure CheckLabelClick(Sender: TObject);
  private
    procedure AddCities;
    procedure FillCities;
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
  CCities: array[0..11] of string = ('Amsterdam', 'Barcelona', 'Copenhagen', 'Dublin', 'Edinburgh', 'Florence',
    'Gothenburg', 'Hamburg', 'Innsbruck', 'Krakow', 'Lisbon', 'Milan');
  CPlaces: array[0..3] of TTMSFNCChartLegendPosition = (lpTopCenter, lpCenterRight, lpBottomCenter, lpCenterLeft);
  CTitle = 'Visitors per month';
  CLongTitle = 'Visitors per month of the twelve cities, counted at the entrance of the museums and the parks, ' +
    'from January to December of last year, with the visitors of the evening openings and the guided tours';
  CSubtitle = 'Thousands';

procedure TForm1.FormCreate(Sender: TObject);
begin
  AddCities;
  FillCities;
  ApplySettings;
  StartDemo(Self, ThemeCombo);
end;

{ a line per city, each with the settings of the first one }
procedure TForm1.AddCities;
var
  I: Integer;
  s: TTMSFNCChartSerie;
begin
  Chart.BeginUpdate;
  try
    for I := 1 to High(CCities) do
    begin
      s := Chart.Series.Add;
      s.ChartType := ctLine;
      s.LegendText := CCities[I];
      s.Mode := smStatistical;
      s.AutoXRange := arCommon;
      s.AutoYRange := arCommonZeroBased;
      s.YValues.NiceBounds := True;
      s.Stroke.Width := 2;
      s.XValues.Positions := [];
      s.YValues.Positions := [];
    end;
  finally
    Chart.EndUpdate;
  end;
end;

procedure TForm1.FillCities;
var
  c, m: Integer;
begin
  Chart.BeginUpdate;
  try
    for c := 0 to Chart.Series.Count - 1 do
    begin
      Chart.Series[c].Points.Clear;
      for m := 0 to High(CMonths) do
        Chart.Series[c].AddPoint(40 + c * 14 + 12 * Sin((m + c) / 2) + m * 2, CMonths[m]);
    end;
  finally
    Chart.EndUpdate;
  end;
end;

procedure TForm1.ApplySettings;
begin
  Chart.BeginUpdate;
  try
    if IsChecked(WrapTitleCheck) then
      Chart.Title.Text := CLongTitle
    else
      Chart.Title.Text := CTitle;
    Chart.Title.WordWrap := IsChecked(WrapTitleCheck);
    if IsChecked(SubtitleCheck) then
      Chart.Title.Subtitle := CSubtitle
    else
      Chart.Title.Subtitle := '';
    Chart.Legend.Position := CPlaces[PlaceCombo.ItemIndex];
    Chart.Legend.Beside := IsChecked(BesideCheck);
    Chart.Legend.Wrap := IsChecked(RowsCheck);
    Chart.Legend.Paging := IsChecked(PagesCheck);
  finally
    Chart.EndUpdate;
  end;
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  ApplySettings;
end;

{ a chart without points shows its NoDataText }
procedure TForm1.ClearButtonClick(Sender: TObject);
var
  I: Integer;
begin
  Chart.BeginUpdate;
  try
    for I := 0 to Chart.Series.Count - 1 do
      Chart.Series[I].Points.Clear;
  finally
    Chart.EndUpdate;
  end;
end;

procedure TForm1.FillButtonClick(Sender: TObject);
begin
  FillCities;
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
