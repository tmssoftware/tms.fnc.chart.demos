unit UDemo;

{ TMS FNC Chart - Sales Dashboard

  The sales of a year in three charts, designed in UDemo.fmx (FMX) and UDemo.dfm (VCL, WEB): the revenue per month
  of three regions (an area and two lines), the orders per quarter of two years (bars) and the revenue per sales
  channel (a donut). Each chart shows the values under the pointer in a tooltip, moves a highlighted value with the
  arrow keys, Home and End when it has the focus, and hides or shows a series with a click on its legend item. The
  TTMSFNCThemeManager themes the charts in Fluent Light or Fluent Dark; the panels and labels are the framework's
  own controls, colored from the theme whenever it changes.

  Ask about the data (FMX and VCL; a WEB application runs no AI): a TTMSFNCChartAI per chart with a trend (the revenue
  and the orders) explains the trend of the first series the legend shows and suggests the chart type that fits the
  data, which waits for Accept or Skip and can be undone. The chart computes the figures from its own values, so this works without an AI service: the
  demo has no service, no key and no model. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Classes, System.Math, Vcl.Controls, Vcl.Forms, Vcl.Graphics, Vcl.StdCtrls, Vcl.ExtCtrls,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCTheme, VCL.TMSFNCChart,
  VCL.TMSFNCAICompanion, VCL.TMSFNCChartAI;
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, System.Math, FMX.Types, FMX.Controls, FMX.Forms,
  FMX.Graphics, FMX.Objects, FMX.Layouts, FMX.StdCtrls, FMX.ListBox, FMX.Controls.Presentation,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCTheme, FMX.TMSFNCChart,
  FMX.TMSFNCAICompanion, FMX.TMSFNCChartAI;
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Classes, Math, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCTheme,
  WEBLib.TMSFNCChart;
  {$ENDIF}

type
  { the parts of the page: a layout and a rectangle on FMX, panels on VCL and WEB }
  {$IFDEF FMX}
  TDemoBox = TLayout;
  TDemoCard = TRectangle;
  {$ELSE}
  TDemoBox = TPanel;
  TDemoCard = TPanel;
  {$ENDIF}

  TForm1 = class(TForm)
    Header: TDemoBox;
    ThemeCombo: TComboBox;
    HeaderText: TDemoBox;
    TitleLabel: TLabel;
    DescriptionLabel: TLabel;
    SettingsPanel: TDemoCard;
    TryCaption: TLabel;
    TryText: TLabel;
    AskBox: TDemoBox;
    AskCaption: TLabel;
    AskChartCombo: TComboBox;
    ExplainButton: TButton;
    SuggestButton: TButton;
    ProposalBox: TDemoBox;
    AcceptButton: TButton;
    SkipButton: TButton;
    UndoButton: TButton;
    AskNote: TLabel;
    AnswerLabel: TLabel;
    Content: TDemoBox;
    SideColumn: TDemoBox;
    OrdersChart: TTMSFNCChart;
    ChannelChart: TTMSFNCChart;
    RevenueChart: TTMSFNCChart;
    ThemeManager: TTMSFNCThemeManager;
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure ThemeComboChange(Sender: TObject);
    procedure AskChartComboChange(Sender: TObject);
    procedure ExplainButtonClick(Sender: TObject);
    procedure SuggestButtonClick(Sender: TObject);
    procedure AcceptButtonClick(Sender: TObject);
    procedure SkipButtonClick(Sender: TObject);
    procedure UndoButtonClick(Sender: TObject);
  private
    {$IFNDEF WEBLIB}
    FCompanions: array[0..1] of TTMSFNCChartAI;
    FApplied: array[0..1] of Integer;
    procedure CreateCompanions;
    function Companion: TTMSFNCChartAI;
    procedure CompanionStatusChanged(Sender: TObject);
    procedure ShowAskState;
    {$ENDIF}
    procedure ThemeChanged(Sender: TObject);
    procedure ChannelChartResize(Sender: TObject);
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
  { the share of the width of the charts that the column of the orders and the channels takes }
  CSideShare = 0.36;
  { the donut takes this part of the width (the rest is for its legend) and of the height of its chart; its hole
    this part of the donut }
  CDonutWidth = 0.38;
  CDonutHeight = 0.66;
  CDonutHole = 0.6;
  { the area of the first region lets the grid and the other regions show through (the opacity of a fill is a
    published property on FMX only, so it is set here for every framework) }
  CAreaOpacity = 0.25;

procedure PaintTexts(const ALabels: array of TLabel; AColor: TTMSFNCGraphicsColor);
var
  I: Integer;
begin
  for I := 0 to High(ALabels) do
    {$IFDEF FMX}
    ALabels[I].TextSettings.FontColor := AColor;
    {$ELSE}
    ALabels[I].Font.Color := AColor;
    {$ENDIF}
end;

{ the panels without a surface of their own show the window background (VCL and WEB; an FMX layout has none) }
procedure PaintBoxes(const ABoxes: array of TDemoBox; AColor: TTMSFNCGraphicsColor);
{$IFNDEF FMX}
var
  I: Integer;
{$ENDIF}
begin
  {$IFNDEF FMX}
  for I := 0 to High(ABoxes) do
    ABoxes[I].Color := AColor;
  {$ENDIF}
end;

procedure PaintCard(ACard: TDemoCard; ATheme: TTMSFNCResolvedTheme);
begin
  {$IFDEF FMX}
  ACard.Fill.Color := ATheme[ttSurface];
  ACard.Stroke.Color := ATheme[ttBorder];
  {$ELSE}
  ACard.Color := ATheme[ttSurface];
  {$ENDIF}
end;

{$IFDEF VCL}
{ a VCL panel shows its color without the bevel and the parent background (the WEB form file has neither) }
procedure PlainPanels(const APanels: array of TPanel);
var
  I: Integer;
begin
  for I := 0 to High(APanels) do
  begin
    APanels[I].BevelOuter := bvNone;
    APanels[I].ParentBackground := False;
  end;
end;
{$ENDIF}

{$IFNDEF WEBLIB}
procedure SetText(ALabel: TLabel; const AText: string);
begin
  {$IFDEF FMX}
  ALabel.Text := AText;
  {$ELSE}
  ALabel.Caption := AText;
  {$ENDIF}
end;
{$ENDIF}

procedure TForm1.FormCreate(Sender: TObject);
begin
  {$IFDEF VCL}
  PlainPanels([Header, HeaderText, SettingsPanel, AskBox, ProposalBox, Content, SideColumn]);
  {$ENDIF}
  RevenueChart.Series[0].Fill.Opacity := CAreaOpacity;
  {$IFDEF WEBLIB}
  // a WEB application runs no AI: the settings keep what to try
  AskBox.Visible := False;
  {$ELSE}
  CreateCompanions;
  ShowAskState;
  {$ENDIF}
  TTMSFNCTheme.AddChangeListener({$IFDEF WEBLIB}@{$ENDIF}ThemeChanged);
  ThemeChanged(nil);
  // assigned here, not in the form file: a VCL form resizes while it is read, before all its parts exist
  OnResize := {$IFDEF WEBLIB}@{$ENDIF}FormResize;
  ChannelChart.OnResize := {$IFDEF WEBLIB}@{$ENDIF}ChannelChartResize;
  FormResize(Self);
  ChannelChartResize(Self);
end;

procedure TForm1.FormDestroy(Sender: TObject);
begin
  TTMSFNCTheme.RemoveChangeListener({$IFDEF WEBLIB}@{$ENDIF}ThemeChanged);
end;

{ the layout }

{ the column of the orders and the channels keeps its share of the width, the two charts in it share its height }
procedure TForm1.FormResize(Sender: TObject);
begin
  SideColumn.Width := Round((ClientWidth - SettingsPanel.Width) * CSideShare);
  OrdersChart.Height := Round((ClientHeight - Header.Height) / 2);
end;

{ the donut grows with its chart; its hole stays the same part of it }
procedure TForm1.ChannelChartResize(Sender: TObject);
var
  pie: TTMSFNCChartSeriePie;
begin
  pie := ChannelChart.Series[0].Pie;
  pie.Size := Max(1, Min(ChannelChart.Width * CDonutWidth, ChannelChart.Height * CDonutHeight));
  pie.InnerSize := pie.Size * CDonutHole;
end;

{ the theme }

procedure TForm1.ThemeComboChange(Sender: TObject);
begin
  if ThemeCombo.ItemIndex >= 0 then
    ThemeManager.Theme := ThemeCombo.Items[ThemeCombo.ItemIndex];
end;

{ the panels and labels take the colors of the theme in effect; the combo box shows its name }
procedure TForm1.ThemeChanged(Sender: TObject);
var
  t: TTMSFNCResolvedTheme;
begin
  ThemeCombo.ItemIndex := ThemeCombo.Items.IndexOf(TTMSFNCTheme.Current);
  t := TTMSFNCTheme.Resolve(TTMSFNCTheme.Current);
  if not Assigned(t) then
    Exit;
  PaintBoxes([Header, HeaderText, Content, SideColumn], t[ttWindowBackground]);
  PaintCard(SettingsPanel, t);
  PaintBoxes([AskBox, ProposalBox], t[ttSurface]);
  PaintTexts([TitleLabel, TryCaption, AskCaption, AnswerLabel], t[ttText]);
  PaintTexts([DescriptionLabel, TryText, AskNote], t[ttTextSecondary]);
end;

{ ask about the data }

{$IFNDEF WEBLIB}
{ one companion per chart of the picker, in its order: each keeps the chart types it can undo }
procedure TForm1.CreateCompanions;
var
  charts: array[0..1] of TTMSFNCChart;
  I: Integer;
begin
  charts[0] := RevenueChart;
  charts[1] := OrdersChart;
  for I := 0 to High(FCompanions) do
  begin
    FCompanions[I] := TTMSFNCChartAI.Create(Self);
    FCompanions[I].Target := charts[I];
    // a suggested chart type waits for Accept or Skip; the buttons of this panel are the only way to ask
    FCompanions[I].ApplyMode := acamPropose;
    FCompanions[I].Surfaces := [];
    FCompanions[I].OnStatusChanged := CompanionStatusChanged;
  end;
end;

function TForm1.Companion: TTMSFNCChartAI;
begin
  Result := FCompanions[AskChartCombo.ItemIndex];
end;

procedure TForm1.CompanionStatusChanged(Sender: TObject);
begin
  if Sender = Companion then
    SetText(AnswerLabel, Companion.StatusText);
  ShowAskState;
end;

procedure TForm1.ShowAskState;
begin
  AcceptButton.Enabled := Companion.ChartTypeProposed;
  SkipButton.Enabled := Companion.ChartTypeProposed;
  UndoButton.Enabled := FApplied[AskChartCombo.ItemIndex] > 0;
end;
{$ENDIF}

procedure TForm1.AskChartComboChange(Sender: TObject);
begin
  {$IFNDEF WEBLIB}
  SetText(AnswerLabel, Companion.StatusText);
  ShowAskState;
  {$ENDIF}
end;

{ the trend of the first series the legend shows }
procedure TForm1.ExplainButtonClick(Sender: TObject);
{$IFNDEF WEBLIB}
var
  chart: TTMSFNCChart;
  I: Integer;
{$ENDIF}
begin
  {$IFNDEF WEBLIB}
  chart := Companion.Chart;
  for I := 0 to chart.Series.Count - 1 do
    if not chart.Series[I].HiddenByLegend then
    begin
      Companion.ExplainTrend(chart.Series[I]);
      Exit;
    end;
  SetText(AnswerLabel, 'Every series is hidden: click a legend item to show one.');
  {$ENDIF}
end;

procedure TForm1.SuggestButtonClick(Sender: TObject);
begin
  {$IFNDEF WEBLIB}
  Companion.SuggestChartType;
  {$ENDIF}
end;

procedure TForm1.AcceptButtonClick(Sender: TObject);
begin
  {$IFNDEF WEBLIB}
  Inc(FApplied[AskChartCombo.ItemIndex]);
  Companion.AcceptProposal;
  {$ENDIF}
end;

procedure TForm1.SkipButtonClick(Sender: TObject);
begin
  {$IFNDEF WEBLIB}
  Companion.SkipProposal;
  {$ENDIF}
end;

procedure TForm1.UndoButtonClick(Sender: TObject);
begin
  {$IFNDEF WEBLIB}
  Dec(FApplied[AskChartCombo.ItemIndex]);
  Companion.Undo;
  {$ENDIF}
end;

end.
