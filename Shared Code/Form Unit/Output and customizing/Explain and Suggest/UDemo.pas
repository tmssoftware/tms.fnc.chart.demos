unit UDemo;

{ TMS FNC Chart - Explain and Suggest

  TTMSFNCChartAI explains the trend of a series in a sentence and suggests a chart type that suits the data, worked
  out from the figures on this computer, without an AI service. A suggestion waits for Accept or Skip. Not made for
  WEB. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Types, System.Classes, Vcl.Controls, Vcl.Forms, Vcl.Graphics, Vcl.StdCtrls, Vcl.ExtCtrls,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCCustomComponent, VCL.TMSFNCTheme,
  VCL.TMSFNCChart, VCL.TMSFNCAICompanion, VCL.TMSFNCChartAI, UChartDemoChrome;
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics,
  FMX.Objects, FMX.Layouts, FMX.StdCtrls, FMX.ListBox, FMX.Controls.Presentation,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCCustomComponent, FMX.TMSFNCTheme,
  FMX.TMSFNCChart, FMX.TMSFNCAICompanion, FMX.TMSFNCChartAI, UChartDemoChrome;
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Types, Classes, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCCustomComponent,
  WEBLib.TMSFNCLooks, WEBLib.TMSFNCTheme, WEBLib.TMSFNCChart, WEBLib.TMSFNCAICompanion, WEBLib.TMSFNCChartAI,
  UChartDemoChrome;
  {$ENDIF}

type
  TForm1 = class(TForm)
    Header: TDemoBox;
    ThemeCombo: TComboBox;
    HeaderText: TDemoBox;
    TitleLabel: TLabel;
    DescriptionLabel: TLabel;
    Options: TDemoCard;
    ExplainCaption: TLabel;
    SerieLabel: TLabel;
    SerieCombo: TComboBox;
    ExplainButton: TButton;
    SuggestCaption: TLabel;
    SuggestButton: TButton;
    ProposalButtons: TDemoBox;
    AcceptButton: TButton;
    SkipButton: TButton;
    UndoButton: TButton;
    AnswerNote: TLabel;
    Content: TDemoBox;
    CodeCard: TDemoCard;
    CodeCaption: TLabel;
    CodeText: TDemoCode;
    Chart: TTMSFNCChart;
    ChartAI: TTMSFNCChartAI;
    ThemeManager: TTMSFNCThemeManager;
    procedure FormCreate(Sender: TObject);
    procedure ChartAIStatusChanged(Sender: TObject);
    procedure ExplainButtonClick(Sender: TObject);
    procedure SerieComboChange(Sender: TObject);
    procedure SuggestButtonClick(Sender: TObject);
    procedure AcceptButtonClick(Sender: TObject);
    procedure SkipButtonClick(Sender: TObject);
    procedure UndoButtonClick(Sender: TObject);
    procedure ThemeComboChange(Sender: TObject);
  private
    FAccepted: Integer;
    procedure AddData;
    procedure ShowState;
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
  AddData;
  ShowState;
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

{ the answer of the last question, and the buttons that fit it }
procedure TForm1.ChartAIStatusChanged(Sender: TObject);
begin
  SetText(AnswerNote, ChartAI.StatusText);
  ShowState;
end;

procedure TForm1.ShowState;
begin
  AcceptButton.Enabled := ChartAI.ChartTypeProposed;
  SkipButton.Enabled := ChartAI.ChartTypeProposed;
  UndoButton.Enabled := FAccepted > 0;
end;

procedure TForm1.ExplainButtonClick(Sender: TObject);
begin
  ChartAI.ExplainTrend(Chart.Series[SerieCombo.ItemIndex]);
end;

procedure TForm1.SerieComboChange(Sender: TObject);
begin
  ChartAI.ExplainTrend(Chart.Series[SerieCombo.ItemIndex]);
end;

procedure TForm1.SuggestButtonClick(Sender: TObject);
begin
  ChartAI.SuggestChartType;
end;

procedure TForm1.AcceptButtonClick(Sender: TObject);
begin
  Inc(FAccepted);
  ChartAI.AcceptProposal;
end;

procedure TForm1.SkipButtonClick(Sender: TObject);
begin
  ChartAI.SkipProposal;
end;

procedure TForm1.UndoButtonClick(Sender: TObject);
begin
  Dec(FAccepted);
  ChartAI.Undo;
end;

procedure TForm1.ThemeComboChange(Sender: TObject);
begin
  ApplyThemeChoice(ThemeCombo, ThemeManager);
end;

end.
