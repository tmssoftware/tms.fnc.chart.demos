unit UDemo;

{ TMS FNC Chart - CSV and JSON

  The same figures read from CSV text (LoadFromCSVTextData), from JSON text (LoadFromJSONTextData) and from an array
  (LoadFromDataArray). The text can be changed and loaded again. LoadFromCSVData and LoadFromJSONData read a file in
  the same way. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Types, System.Classes, Vcl.Controls, Vcl.Forms, Vcl.Graphics, Vcl.StdCtrls, Vcl.ExtCtrls,
  System.JSON,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCCustomComponent, VCL.TMSFNCTheme,
  VCL.TMSFNCChart, VCL.TMSFNCUtils, UChartDemoChrome;
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics,
  FMX.Objects, FMX.Layouts, FMX.StdCtrls, FMX.ListBox, FMX.Controls.Presentation, System.JSON, FMX.Memo,
  FMX.ScrollBox,
  {$IF CompilerVersion >= 34}FMX.Memo.Types,{$IFEND}
  FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCCustomComponent, FMX.TMSFNCTheme,
  FMX.TMSFNCChart, FMX.TMSFNCUtils, UChartDemoChrome;
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Types, Classes, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls,
  WEBLib.JSON,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCCustomComponent,
  WEBLib.TMSFNCLooks, WEBLib.TMSFNCTheme, WEBLib.TMSFNCChart, WEBLib.TMSFNCUtils, UChartDemoChrome;
  {$ENDIF}

type
  TForm1 = class(TForm)
    Header: TDemoBox;
    ThemeCombo: TComboBox;
    HeaderText: TDemoBox;
    TitleLabel: TLabel;
    DescriptionLabel: TLabel;
    Options: TDemoCard;
    SourceCaption: TLabel;
    SourceCombo: TComboBox;
    SourceNote: TLabel;
    LoadButton: TButton;
    ResultNote: TLabel;
    Content: TDemoBox;
    CodeCard: TDemoCard;
    CodeCaption: TLabel;
    CodeText: TDemoCode;
    ChartArea: TDemoBox;
    SourceCard: TDemoCard;
    SourceTitle: TLabel;
    SourceMemo: TMemo;
    Chart: TTMSFNCChart;
    ThemeManager: TTMSFNCThemeManager;
    procedure FormCreate(Sender: TObject);
    procedure ChartJSONAddSeries(ASender: TObject; ASerie: TTMSFNCChartSerie; ASerieJSONValue: TJSONValue);
    procedure SourceComboChange(Sender: TObject);
    procedure LoadButtonClick(Sender: TObject);
    procedure ThemeComboChange(Sender: TObject);
  private
    procedure ShowSource;
    procedure LoadText;
    procedure LoadArray;
    procedure ShowBars;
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
  CSeries: array[0..1] of string = ('North', 'South');
  CValues: array[0..1] of array[0..5] of Integer = ((212, 226, 241, 255, 270, 289), (168, 172, 181, 178, 192, 204));
  CCode: array[0..2] of string = (
    'Chart.LoadFromCSVTextData(Text, [1, 2], -1, 0);',
    'Chart.LoadFromJSONTextData(Text, ''series'', ''points'', ''value'', '''', ''month'');',
    'Chart.LoadFromDataArray(0, Values);');

procedure TForm1.FormCreate(Sender: TObject);
begin
  {$IFDEF VCL}
  SourceMemo.ScrollBars := ssVertical;
  {$ENDIF}
  ShowSource;
  StartDemo(Self, ThemeCombo);
end;

{ a line per month: its name and the value of every series; the first line names the series }
function CSVText: string;
var
  m: Integer;
begin
  Result := 'Month;' + CSeries[0] + ';' + CSeries[1];
  for m := 0 to High(CMonths) do
    Result := Result + sLineBreak + CMonths[m] + ';' + IntToStr(CValues[0][m]) + ';' + IntToStr(CValues[1][m]);
end;

{ an object per series with its name and its points }
function JSONText: string;
var
  s, m: Integer;
begin
  Result := '{ "series": [';
  for s := 0 to High(CSeries) do
  begin
    if s > 0 then
      Result := Result + ',';
    Result := Result + sLineBreak + ' { "name": "' + CSeries[s] + '",' + sLineBreak + '  "points": [';
    for m := 0 to High(CMonths) do
    begin
      if m > 0 then
        Result := Result + ',';
      Result := Result + sLineBreak + '   { "month": "' + CMonths[m] + '",' + sLineBreak + '     "value": ' +
        IntToStr(CValues[s][m]) + ' }';
    end;
    Result := Result + ' ] }';
  end;
  Result := Result + ' ] }';
end;

{ a value per line }
function ArrayText: string;
var
  m: Integer;
begin
  Result := IntToStr(CValues[0][0]);
  for m := 1 to High(CMonths) do
    Result := Result + sLineBreak + IntToStr(CValues[0][m]);
end;

{ the text of the chosen source, and the chart read from it }
procedure TForm1.ShowSource;
begin
  case SourceCombo.ItemIndex of
    0: SourceMemo.Lines.Text := CSVText;
    1: SourceMemo.Lines.Text := JSONText;
    2: SourceMemo.Lines.Text := ArrayText;
  end;
  SetCode(CodeText, CCode[SourceCombo.ItemIndex]);
  LoadText;
end;

{ a text that is not right leaves a message, not an error window }
procedure TForm1.LoadText;
begin
  Chart.Series.Clear;
  try
    case SourceCombo.ItemIndex of
      0: Chart.LoadFromCSVTextData(SourceMemo.Lines.Text, [1, 2], -1, 0);
      1: Chart.LoadFromJSONTextData(SourceMemo.Lines.Text, 'series', 'points', 'value', '', 'month');
      2: LoadArray;
    end;
    ShowBars;
    SetText(ResultNote, 'Series read: ' + IntToStr(Chart.Series.Count) + '.');
  except
    on E: Exception do
      SetText(ResultNote, 'This text cannot be read: ' + E.Message);
  end;
end;

procedure TForm1.LoadArray;
var
  values: TTMSFNCChartValuesArray;
  I: Integer;
  s: TTMSFNCChartSerie;
begin
  SetLength(values, SourceMemo.Lines.Count);
  for I := 0 to High(values) do
    values[I] := StrToFloat(SourceMemo.Lines[I]);
  s := Chart.LoadFromDataArray(0, values);
  s.LegendText := 'Values';
  // the values have no names: the axis shows a number for each
  s.XValues.AutoUnits := False;
  s.XValues.MajorUnit := 1;
  for I := 0 to High(values) do
    s.Points[I].XValueText := IntToStr(I + 1);
end;

{ the name of a series, from its JSON object }
procedure TForm1.ChartJSONAddSeries(ASender: TObject; ASerie: TTMSFNCChartSerie; ASerieJSONValue: TJSONValue);
begin
  ASerie.LegendText := TTMSFNCUtils.GetJSONProp(ASerieJSONValue, 'name');
end;

{ the series made from the text as bars per category, in the modern layout; the first one draws the axes }
procedure TForm1.ShowBars;
var
  I: Integer;
  s: TTMSFNCChartSerie;
begin
  Chart.BeginUpdate;
  try
    for I := 0 to Chart.Series.Count - 1 do
    begin
      s := Chart.Series[I];
      s.ChartType := ctBar;
      s.Mode := smStatistical;
      s.AutoXRange := arCommon;
      s.AutoYRange := arCommonZeroBased;
      s.YValues.NiceBounds := True;
      s.YValues.Decimals := -2;
      s.YGrid.Visible := I = 0;
      if I > 0 then
      begin
        s.XValues.Positions := [];
        s.YValues.Positions := [];
      end;
    end;
  finally
    Chart.EndUpdate;
  end;
  Chart.ApplyModernLayout;
end;

procedure TForm1.SourceComboChange(Sender: TObject);
begin
  ShowSource;
end;

procedure TForm1.LoadButtonClick(Sender: TObject);
begin
  LoadText;
end;

procedure TForm1.ThemeComboChange(Sender: TObject);
begin
  ApplyThemeChoice(ThemeCombo, ThemeManager);
end;

end.
