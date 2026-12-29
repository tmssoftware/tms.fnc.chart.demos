unit UChartDemoChrome;

{ TMS FNC Chart demos - the chrome of a demo page

  A feature demo has a header with the theme choice, a card with the options on the left, the chart, and a card with the
  code that matters; a real-world case has a layout of its own. All but the charts are the framework's own controls (FMX,
  VCL, WEB). A demo calls StartDemo when its form is created and ApplyThemeChoice when the theme choice changes; the page
  takes the colors of the theme in effect (TTMSFNCTheme) and follows every change of it. In the form file, Tag = 1
  (CTagged) marks a panel as a card and a label as secondary text; SetTone gives a label the color of good or bad news. On VCL the buttons, check boxes, combo boxes, memos and scroll bars take the dark look of Windows under a dark
  theme.

  A check box sits in a row with a label beside it: a VCL check box draws its own caption in the system color, which
  is unreadable on a dark theme. A click on the label toggles the box (ToggleRowCheck). }

interface

uses
  {$IFDEF VCL}
  Winapi.UxTheme, System.Classes, Vcl.Controls, Vcl.Forms, Vcl.Graphics, Vcl.StdCtrls, Vcl.ExtCtrls,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCTheme;
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Classes, System.UITypes, FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics, FMX.Objects,
  FMX.Layouts, FMX.StdCtrls, FMX.ListBox,
  FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCTheme;
  {$ENDIF}

  {$IFDEF WEBLIB}
  Classes, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCTheme;
  {$ENDIF}

type
  { the parts of the page: rectangles, layouts and a label for the code on FMX; panels and a memo on VCL and WEB }
  {$IFDEF FMX}
  TDemoCard = TRectangle;
  TDemoBox = TLayout;
  TDemoCode = TLabel;
  {$ELSE}
  TDemoCard = TPanel;
  TDemoBox = TPanel;
  TDemoCode = TMemo;
  {$ENDIF}

  { the color of a label, kept in its Tag: the text, secondary text, good news or bad news }
  TDemoTone = (dtText, dtSecondary, dtGood, dtBad);

procedure StartDemo(AForm: TForm; AThemeCombo: TComboBox);
procedure ApplyThemeChoice(ACombo: TComboBox; AManager: TTMSFNCThemeManager);
procedure SetText(ALabel: TLabel; const AText: string);
procedure SetTone(ALabel: TLabel; ATone: TDemoTone);
function GoodOrBad(AGood: Boolean): TDemoTone;
procedure SetCode(ACode: TDemoCode; const AText: string);
function IsChecked(ACheck: TCheckBox): Boolean;
procedure SetChecked(ACheck: TCheckBox; AChecked: Boolean);
procedure ToggleRowCheck(ALabel: TLabel);
function SampleValue(AIndex: Integer): Double;

implementation

const
  { the Tag of a card and of a label with secondary text (Ord of dtSecondary) }
  CTagged = 1;

type
  { the colors of the page: the theme's, or the platform's without a theme }
  TDemoColors = record
    Window: TTMSFNCGraphicsColor;
    Surface: TTMSFNCGraphicsColor;
    Border: TTMSFNCGraphicsColor;
    Text: TTMSFNCGraphicsColor;
    Secondary: TTMSFNCGraphicsColor;
    Good: TTMSFNCGraphicsColor;
    Bad: TTMSFNCGraphicsColor;
    Dark: Boolean;
  end;

  { colors the page of its owner whenever the theme changes }
  TDemoPage = class(TComponent)
  private
    ThemeCombo: TComboBox;
    procedure ThemeChanged(Sender: TObject);
  public
    constructor Create(AOwner: TComponent); override;
    destructor Destroy; override;
  end;

function ThemeColors: TDemoColors;
var
  t: TTMSFNCResolvedTheme;
begin
  t := TTMSFNCTheme.Resolve(TTMSFNCTheme.Current);
  if Assigned(t) then
  begin
    Result.Window := t[ttWindowBackground];
    Result.Surface := t[ttSurface];
    Result.Border := t[ttBorder];
    Result.Text := t[ttText];
    Result.Secondary := t[ttTextSecondary];
    Result.Good := t[ttSuccess];
    Result.Bad := t[ttError];
    Result.Dark := t.Mode = tmDark;
  end
  else
  begin
    {$IFDEF FMX}
    Result.Window := gcNull;
    Result.Surface := gcNull;
    Result.Border := gcSilver;
    Result.Text := gcBlack;
    Result.Secondary := gcDimgray;
    {$ELSE}
    Result.Window := clBtnFace;
    Result.Surface := clBtnFace;
    Result.Border := clBtnShadow;
    Result.Text := clWindowText;
    Result.Secondary := clGrayText;
    {$ENDIF}
    Result.Good := gcGreen;
    Result.Bad := gcFirebrick;
    Result.Dark := False;
  end;
end;

{$IFDEF FMX}
{ a theme of the Glass family shows its glass in the window, as the FNC demos do (the theme's backdrop, wbdAuto). FMX
  only: there the standard controls draw on glass; a standard VCL control cannot draw on a glass window, so the VCL
  window stays solid in the theme's colors }
function GlassWindow: Boolean;
begin
  Result := SameText(TTMSFNCTheme.ThemeFamily(TTMSFNCTheme.Current), 'Glass');
end;

{ the window of AForm with the glass of a Glass theme (GlassWindow), as it is under the other themes }
procedure PaintWindow(AForm: TForm);
var
  I: Integer;
begin
  for I := 0 to AForm.ComponentCount - 1 do
    if AForm.Components[I] is TTMSFNCThemeManager then
    begin
      if GlassWindow then
        TTMSFNCThemeManager(AForm.Components[I]).WindowBackdrop := wbdAuto
      else
        TTMSFNCThemeManager(AForm.Components[I]).WindowBackdrop := wbdNone;
    end;
end;
{$ENDIF}

{$IFNDEF FMX}
{ the native controls of AParent and below: the scroll boxes, memos and list boxes in the surface color; on VCL the
  dark look of Windows on buttons, check boxes, combo boxes, memos, list boxes and scroll bars under a dark theme
  ('DarkMode_Explorer' and 'DarkMode_CFD', Windows 10 1809 and later; older Windows keeps the light look) }
procedure PaintNative(AParent: TWinControl; const AColors: TDemoColors);

  { the dark look ADark under a dark theme, else the control's own look }
  procedure Look(AControl: TWinControl; const ADark: string);
  begin
    {$IFDEF VCL}
    if AColors.Dark then
      SetWindowTheme(AControl.Handle, PChar(ADark), nil)
    else
      SetWindowTheme(AControl.Handle, nil, nil);
    {$ENDIF}
  end;

var
  I: Integer;
  c: TControl;
begin
  for I := 0 to AParent.ControlCount - 1 do
  begin
    c := AParent.Controls[I];
    if c is TScrollBox then
      TScrollBox(c).Color := AColors.Surface
    else if c is TMemo then
    begin
      TMemo(c).Color := AColors.Surface;
      TMemo(c).Font.Color := AColors.Text;
    end
    else if c is TListBox then
    begin
      TListBox(c).Color := AColors.Surface;
      TListBox(c).Font.Color := AColors.Text;
    end;
    {$IFDEF WEBLIB}
    // a WEB button or combo box takes the surface and text colors of the theme
    if c is TButton then
    begin
      TButton(c).Color := AColors.Surface;
      TButton(c).Font.Color := AColors.Text;
    end
    else if c is TComboBox then
    begin
      TComboBox(c).Color := AColors.Surface;
      TComboBox(c).Font.Color := AColors.Text;
    end;
    {$ENDIF}
    if (c is TScrollBox) or (c is TMemo) or (c is TListBox) or (c is TButton) or (c is TCheckBox) then
      Look(TWinControl(c), 'DarkMode_Explorer')
    else if c is TComboBox then
      Look(TWinControl(c), 'DarkMode_CFD');
    if c is TWinControl then
      PaintNative(TWinControl(c), AColors);
  end;
end;
{$ENDIF}

{ the form in the window color, and its native controls (PaintNative) }
procedure PaintForm(AForm: TForm; const AColors: TDemoColors);
begin
  {$IFDEF FMX}
  // a glass window: the theme manager fills the form with the glass
  if GlassWindow then
    Exit;
  if AColors.Window = gcNull then
    AForm.Fill.Kind := TBrushKind.None
  else
  begin
    AForm.Fill.Kind := TBrushKind.Solid;
    AForm.Fill.Color := AColors.Window;
  end;
  {$ELSE}
  AForm.Color := AColors.Window;
  PaintNative(AForm, AColors);
  {$ENDIF}
end;

{ a card in the surface color, a box in the color of what it lies on }
{$IFDEF FMX}
procedure PaintCard(ACard: TRectangle; const AColors: TDemoColors);
begin
  ACard.Stroke.Color := AColors.Border;
  if AColors.Surface = gcNull then
    ACard.Fill.Kind := TBrushKind.None
  else
  begin
    ACard.Fill.Kind := TBrushKind.Solid;
    ACard.Fill.Color := AColors.Surface;
  end;
end;
{$ELSE}
procedure PaintPanel(APanel: TPanel; const AColors: TDemoColors);
begin
  {$IFDEF VCL}
  // a VCL panel shows its color without the bevel and the parent background (the WEB form file has neither)
  APanel.BevelOuter := bvNone;
  APanel.ParentBackground := False;
  {$ENDIF}
  if (APanel.Tag = CTagged) or (APanel.Parent.Tag = CTagged) then
    APanel.Color := AColors.Surface
  else
    APanel.Color := AColors.Window;
end;
{$ENDIF}

procedure PaintText(ALabel: TLabel; const AColors: TDemoColors);
var
  c: TTMSFNCGraphicsColor;
begin
  case TDemoTone(ALabel.Tag) of
    dtSecondary: c := AColors.Secondary;
    dtGood: c := AColors.Good;
    dtBad: c := AColors.Bad;
  else
    c := AColors.Text;
  end;
  {$IFDEF FMX}
  ALabel.StyledSettings := ALabel.StyledSettings - [TStyledSetting.FontColor];
  ALabel.FontColor := c;
  {$ELSE}
  ALabel.Font.Color := c;
  {$ENDIF}
end;

{ the page in the colors of the theme in effect }
procedure PaintDemo(AForm: TForm);
var
  I: Integer;
  c: TDemoColors;
begin
  c := ThemeColors;
  PaintForm(AForm, c);
  for I := 0 to AForm.ComponentCount - 1 do
  begin
    if AForm.Components[I] is TLabel then
      PaintText(TLabel(AForm.Components[I]), c)
    {$IFDEF FMX}
    else if AForm.Components[I] is TRectangle then
      PaintCard(TRectangle(AForm.Components[I]), c);
    {$ELSE}
    else if AForm.Components[I] is TPanel then
      PaintPanel(TPanel(AForm.Components[I]), c);
    {$ENDIF}
  end;
end;

procedure SetText(ALabel: TLabel; const AText: string);
begin
  {$IFDEF FMX}
  ALabel.Text := AText;
  {$ELSE}
  ALabel.Caption := AText;
  {$ENDIF}
end;

{ the label in the color of ATone, now and after every change of the theme }
procedure SetTone(ALabel: TLabel; ATone: TDemoTone);
begin
  ALabel.Tag := Ord(ATone);
  PaintText(ALabel, ThemeColors);
end;

function GoodOrBad(AGood: Boolean): TDemoTone;
begin
  if AGood then
    Result := dtGood
  else
    Result := dtBad;
end;

procedure SetCode(ACode: TDemoCode; const AText: string);
begin
  {$IFDEF FMX}
  ACode.Text := AText;
  {$ELSE}
  ACode.Lines.Text := AText;
  {$ENDIF}
end;

function IsChecked(ACheck: TCheckBox): Boolean;
begin
  {$IFDEF FMX}
  Result := ACheck.IsChecked;
  {$ELSE}
  Result := ACheck.Checked;
  {$ENDIF}
end;

{ the check box takes AChecked and fires its event, on every framework }
procedure SetChecked(ACheck: TCheckBox; AChecked: Boolean);
begin
  {$IFDEF FMX}
  ACheck.IsChecked := AChecked;
  {$ELSE}
  ACheck.Checked := AChecked;
  {$ENDIF}
  {$IFDEF WEBLIB}
  // a WEB check box changed in code fires no event
  if Assigned(ACheck.OnClick) then
    ACheck.OnClick(ACheck);
  {$ENDIF}
end;

{ a repeatable value between 0 and 1 for the made-up data: the same on every run and every framework }
function SampleValue(AIndex: Integer): Double;
var
  x: Double;
begin
  x := Abs(Sin(AIndex * 12.9898) * 43758.5453);
  Result := x - Trunc(x);
end;

{ the check box in the row of ALabel changes, when it is enabled }
procedure ToggleRowCheck(ALabel: TLabel);

  procedure Toggle(AControl: TControl);
  begin
    if (AControl is TCheckBox) and AControl.Enabled then
      SetChecked(TCheckBox(AControl), not IsChecked(TCheckBox(AControl)));
  end;

var
  I: Integer;
begin
  {$IFDEF FMX}
  for I := 0 to ALabel.ParentControl.ControlsCount - 1 do
    Toggle(ALabel.ParentControl.Controls[I]);
  {$ELSE}
  for I := 0 to ALabel.Parent.ControlCount - 1 do
    Toggle(ALabel.Parent.Controls[I]);
  {$ENDIF}
end;

{$IFDEF FMX}
{ every control takes its place in the tab order of its parent }
procedure OrderChildren(AParent: TFmxObject);
var
  I, order: Integer;
begin
  order := 0;
  for I := 0 to AParent.ChildrenCount - 1 do
  begin
    if AParent.Children[I] is TControl then
    begin
      TControl(AParent.Children[I]).TabOrder := order;
      Inc(order);
    end;
    OrderChildren(AParent.Children[I]);
  end;
end;
{$ENDIF}

{ Tab walks the controls of the page in order: FMX adds a control to the tab list of its parent only when the form file
  streams its TabOrder, which a form written by hand does not; on VCL and WEB the creation order is the tab order }
procedure OrderTabs(AForm: TForm);
begin
  {$IFDEF FMX}
  OrderChildren(AForm);
  {$ENDIF}
end;

{$IFDEF FMX}
{ the texts of AParent and its children that take the size of the style (labels, buttons, check boxes and the items of
  lists and combo boxes) in the text size of the page; captions and titles keep the size of their own }
procedure SizeChildren(AParent: TFmxObject; ASize: Single);
var
  I: Integer;
  t: ITextSettings;
begin
  for I := 0 to AParent.ChildrenCount - 1 do
  begin
    if Supports(AParent.Children[I], ITextSettings, t) and (TStyledSetting.Size in t.StyledSettings) then
    begin
      t.StyledSettings := t.StyledSettings - [TStyledSetting.Size];
      t.TextSettings.Font.Size := ASize;
    end;
    SizeChildren(AParent.Children[I], ASize);
  end;
end;
{$ENDIF}

{ the text of the page in the size of the TMS FNC demos (CTextSize): the form file sets it on VCL and WEB (its font),
  an FMX control takes the smaller size of the style; call it when the lists hold their items }
procedure SizeTexts(AForm: TForm);
{$IFDEF FMX}
const
  CTextSize = 13;
{$ENDIF}
begin
  {$IFDEF FMX}
  SizeChildren(AForm, CTextSize);
  {$ENDIF}
end;

{ the window does not shrink below a share of its design size (CMinSizePercent): the charts, the notes and the buttons of
  the page keep the room their layout needs; a browser page sizes itself, FMX constraints need Delphi 11 }
{$IFDEF VCL}
{$DEFINE DEMOMINSIZE}
{$ENDIF}
{$IFDEF FMX}{$IF CompilerVersion >= 35}
{$DEFINE DEMOMINSIZE}
{$IFEND}{$ENDIF}
procedure LimitFormSize(AForm: TForm);
{$IFDEF DEMOMINSIZE}
const
  CMinSizePercent = 90;
{$ENDIF}
begin
  {$IFDEF DEMOMINSIZE}
  AForm.Constraints.MinWidth := AForm.Width * CMinSizePercent div 100;
  AForm.Constraints.MinHeight := AForm.Height * CMinSizePercent div 100;
  {$ENDIF}
end;

{ the page follows the theme in effect, whoever changes it }

constructor TDemoPage.Create(AOwner: TComponent);
begin
  inherited Create(AOwner);
  TTMSFNCTheme.AddChangeListener({$IFDEF WEBLIB}@{$ENDIF}ThemeChanged);
end;

destructor TDemoPage.Destroy;
begin
  TTMSFNCTheme.RemoveChangeListener({$IFDEF WEBLIB}@{$ENDIF}ThemeChanged);
  inherited Destroy;
end;

{ the theme choice shows the theme in effect (none without a theme) }
procedure TDemoPage.ThemeChanged(Sender: TObject);
begin
  if csDestroying in ComponentState then
    Exit;
  ThemeCombo.ItemIndex := ThemeCombo.Items.IndexOf(TTMSFNCTheme.Current);
  {$IFDEF FMX}
  PaintWindow(Owner as TForm);
  {$ENDIF}
  PaintDemo(Owner as TForm);
end;

{ the page of AForm, when its lists hold their items: the tab order, the text size, the smallest size and the colors }
procedure StartDemo(AForm: TForm; AThemeCombo: TComboBox);
var
  page: TDemoPage;
begin
  OrderTabs(AForm);
  SizeTexts(AForm);
  LimitFormSize(AForm);
  page := TDemoPage.Create(AForm);
  page.ThemeCombo := AThemeCombo;
  page.ThemeChanged(nil);
end;

procedure ApplyThemeChoice(ACombo: TComboBox; AManager: TTMSFNCThemeManager);
begin
  if (ACombo.ItemIndex >= 0) and (AManager.Theme <> ACombo.Items[ACombo.ItemIndex]) then
    AManager.Theme := ACombo.Items[ACombo.ItemIndex];
end;

end.
