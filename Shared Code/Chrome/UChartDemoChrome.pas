unit UChartDemoChrome;

{ TMS FNC Chart demos - the chrome of a demo page

  The header, the settings panel and their labels and check boxes are the framework's own controls (FMX, VCL, WEB).
  The routines below color them from the theme in effect (TTMSFNCTheme), so the page follows the theme the
  TTMSFNCThemeManager of the form applies, and read and set them the same way on every framework. On VCL the
  buttons, check boxes, combo boxes, memos and scroll bars take the dark look of Windows under a dark theme.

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
  { the bars and panels of the page: a rectangle on FMX, a panel on VCL and WEB }
  {$IFDEF FMX}
  TDemoBar = TRectangle;
  TDemoScroll = TVertScrollBox;
  {$ELSE}
  TDemoBar = TPanel;
  TDemoScroll = TScrollBox;
  {$ENDIF}

  { the colors of the page: the theme's, or the platform's without a theme }
  TDemoColors = record
    Window: TTMSFNCGraphicsColor;
    Surface: TTMSFNCGraphicsColor;
    Text: TTMSFNCGraphicsColor;
    Secondary: TTMSFNCGraphicsColor;
    Dark: Boolean;
  end;

function ThemeColors: TDemoColors;
procedure PaintForm(AForm: TForm; const AColors: TDemoColors);
procedure PaintBars(const ABars: array of TDemoBar; AColor: TTMSFNCGraphicsColor);
procedure PaintTexts(const ALabels: array of TLabel; AColor: TTMSFNCGraphicsColor);
procedure SetText(ALabel: TLabel; const AText: string);
function IsChecked(ACheck: TCheckBox): Boolean;
procedure SetChecked(ACheck: TCheckBox; AChecked: Boolean);
procedure ToggleRowCheck(ALabel: TLabel);
procedure OrderTabs(AForm: TForm);
procedure SizeTexts(AForm: TForm);
procedure LimitFormSize(AForm: TForm);
procedure ShowThemeChoice(ACombo: TComboBox);
procedure ApplyThemeChoice(ACombo: TComboBox; AManager: TTMSFNCThemeManager);

implementation

function ThemeColors: TDemoColors;
var
  t: TTMSFNCResolvedTheme;
begin
  t := TTMSFNCTheme.Resolve(TTMSFNCTheme.Current);
  if Assigned(t) then
  begin
    Result.Window := t[ttWindowBackground];
    Result.Surface := t[ttSurface];
    Result.Text := t[ttText];
    Result.Secondary := t[ttTextSecondary];
    Result.Dark := t.Mode = tmDark;
  end
  else
  begin
    {$IFDEF FMX}
    Result.Window := gcNull;
    Result.Surface := gcNull;
    Result.Text := gcBlack;
    Result.Secondary := gcDimgray;
    {$ELSE}
    Result.Window := clBtnFace;
    Result.Surface := clBtnFace;
    Result.Text := clWindowText;
    Result.Secondary := clGrayText;
    {$ENDIF}
    Result.Dark := False;
  end;
end;

{$IFNDEF FMX}
{ the native controls of AParent and below: the scroll boxes in the surface color, the memos too under a dark theme
  (else in the window color of the platform); on VCL the dark look of Windows on buttons, check boxes, combo boxes,
  memos, list boxes and scroll bars under a dark theme ('DarkMode_Explorer' and 'DarkMode_CFD', Windows 10 1809 and later;
  older Windows keeps the light look) }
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
    else if (c is TMemo) and AColors.Dark then
    begin
      TMemo(c).Color := AColors.Surface;
      TMemo(c).Font.Color := AColors.Text;
    end
    else if c is TMemo then
    begin
      TMemo(c).Color := clWindow;
      TMemo(c).Font.Color := clWindowText;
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

procedure PaintBars(const ABars: array of TDemoBar; AColor: TTMSFNCGraphicsColor);
var
  I: Integer;
begin
  for I := 0 to High(ABars) do
  begin
    {$IFDEF FMX}
    if AColor = gcNull then
      ABars[I].Fill.Kind := TBrushKind.None
    else
    begin
      ABars[I].Fill.Kind := TBrushKind.Solid;
      ABars[I].Fill.Color := AColor;
    end;
    {$ELSE}
    {$IFDEF VCL}
    // a VCL panel shows its color without the bevel and the parent background (the WEB form file has neither)
    ABars[I].BevelOuter := bvNone;
    ABars[I].ParentBackground := False;
    {$ENDIF}
    ABars[I].Color := AColor;
    {$ENDIF}
  end;
end;

procedure PaintTexts(const ALabels: array of TLabel; AColor: TTMSFNCGraphicsColor);
var
  I: Integer;
begin
  for I := 0 to High(ALabels) do
  begin
    {$IFDEF FMX}
    ALabels[I].StyledSettings := ALabels[I].StyledSettings - [TStyledSetting.FontColor];
    ALabels[I].FontColor := AColor;
    {$ELSE}
    ALabels[I].Font.Color := AColor;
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

{ the theme selector shows the theme in effect (none without a theme) }
procedure ShowThemeChoice(ACombo: TComboBox);
begin
  ACombo.ItemIndex := ACombo.Items.IndexOf(TTMSFNCTheme.Current);
end;

procedure ApplyThemeChoice(ACombo: TComboBox; AManager: TTMSFNCThemeManager);
begin
  if (ACombo.ItemIndex >= 0) and (AManager.Theme <> ACombo.Items[ACombo.ItemIndex]) then
    AManager.Theme := ACombo.Items[ACombo.ItemIndex];
end;

end.
