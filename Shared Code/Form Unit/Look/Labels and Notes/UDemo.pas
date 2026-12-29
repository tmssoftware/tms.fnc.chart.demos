unit UDemo;

{ TMS FNC Chart - Labels and Notes

  The values of the points as labels that move apart or hide when they overlap (Labels.Overlap), a note on a point
  (Points[I].Annotations) and the labels of a pie, inside or outside, as values or percentages. }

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
    LabelsCaption: TLabel;
    ValuesRow: TDemoBox;
    ValuesCheck: TCheckBox;
    ValuesLabel: TLabel;
    OverlapLabel: TLabel;
    OverlapCombo: TComboBox;
    NoteCaption: TLabel;
    NoteRow: TDemoBox;
    NoteCheck: TCheckBox;
    NoteLabel: TLabel;
    PieCaption: TLabel;
    PlaceLabel: TLabel;
    PlaceCombo: TComboBox;
    PercentRow: TDemoBox;
    PercentCheck: TCheckBox;
    PercentLabel: TLabel;
    Content: TDemoBox;
    CodeCard: TDemoCard;
    CodeCaption: TLabel;
    CodeText: TDemoCode;
    ChartArea: TDemoBox;
    LineChart: TTMSFNCChart;
    PieChart: TTMSFNCChart;
    ThemeManager: TTMSFNCThemeManager;
    procedure FormCreate(Sender: TObject);
    procedure SettingChange(Sender: TObject);
    procedure ThemeComboChange(Sender: TObject);
    procedure CheckLabelClick(Sender: TObject);
  private
    procedure AddPoints;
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
  CMonths: array[0..7] of string = ('Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug');
  { the regions come close to each other, so their labels need room }
  CValues: array[0..2] of array[0..7] of Integer = ((212, 226, 241, 235, 220, 229, 251, 283),
    (198, 215, 236, 241, 232, 214, 222, 239), (121, 128, 145, 174, 210, 226, 213, 199));
  CChannels: array[0..3] of string = ('Web', 'Shops', 'Direct', 'Other');
  COrders: array[0..3] of Integer = (420, 260, 180, 140);
  { the point with the note, and how far below the point the note is }
  CNoteSerie = 2;
  CNotePoint = 3;
  CNoteOffsetY = 70;

procedure TForm1.FormCreate(Sender: TObject);
begin
  AddPoints;
  ApplySettings;
  StartDemo(Self, ThemeCombo);
end;

procedure TForm1.AddPoints;
var
  s, I: Integer;
  note: TTMSFNCChartAnnotation;
begin
  LineChart.BeginUpdate;
  PieChart.BeginUpdate;
  try
    for s := 0 to High(CValues) do
      for I := 0 to High(CMonths) do
        LineChart.Series[s].AddPoint(CValues[s][I], CMonths[I]);
    note := LineChart.Series[CNoteSerie].Points[CNotePoint].Annotations.Add;
    note.Text := 'New shop';
    note.OffsetY := CNoteOffsetY;
    for I := 0 to High(CChannels) do
      PieChart.Series[0].AddPoint(COrders[I], gcNull, CChannels[I]);
  finally
    PieChart.EndUpdate;
    LineChart.EndUpdate;
  end;
end;

procedure TForm1.ApplySettings;
var
  I: Integer;
  pie: TTMSFNCChartSerie;
begin
  LineChart.BeginUpdate;
  PieChart.BeginUpdate;
  try
    for I := 0 to LineChart.Series.Count - 1 do
    begin
      LineChart.Series[I].Labels.Visible := IsChecked(ValuesCheck);
      LineChart.Series[I].Labels.Overlap := TTMSFNCChartLabelsOverlap(OverlapCombo.ItemIndex);
    end;
    LineChart.Series[CNoteSerie].Points[CNotePoint].Annotations[0].Visible := IsChecked(NoteCheck);
    pie := PieChart.Series[0];
    if PlaceCombo.ItemIndex = 1 then
      pie.Labels.PiePosition := lpOutside
    else
      pie.Labels.PiePosition := lpInside;
    pie.Labels.PiePercentage := IsChecked(PercentCheck);
  finally
    PieChart.EndUpdate;
    LineChart.EndUpdate;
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
