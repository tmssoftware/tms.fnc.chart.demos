object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'TMS FNC Chart - Axes and Interaction'
  ClientHeight = 720
  ClientWidth = 1180
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  OnDestroy = FormDestroy
  TextHeight = 17
  object Header: TPanel
    Top = 0
    Height = 72
    Align = alTop
    BorderStyle = bsNone
    ShowCaption = False
    object ThemeCombo: TComboBox
      AlignWithMargins = True
      Top = 0
      Width = 160
      Margins.Left = 0
      Margins.Top = 22
      Margins.Right = 24
      Margins.Bottom = 22
      Align = alRight
      Items.Strings = (
        'Fluent Light'
        'Fluent Dark')
      ItemIndex = 0
      OnChange = ThemeComboChange
      Style = csDropDownList
    end
    object HeaderTexts: TPanel
      Top = 0
      Align = alClient
      BorderStyle = bsNone
      ShowCaption = False
      object TitleLabel: TLabel
        AlignWithMargins = True
        Top = 0
        Height = 36
        Margins.Left = 24
        Margins.Top = 8
        Margins.Right = 16
        Margins.Bottom = 0
        Align = alTop
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -27
        Font.Name = 'Segoe UI Semibold'
        Font.Style = []
        ParentFont = False
        Layout = tlCenter
        Caption = 'Axes and interaction'
      end
      object DescriptionLabel: TLabel
        AlignWithMargins = True
        Top = 44
        Height = 22
        Margins.Left = 24
        Margins.Top = 0
        Margins.Right = 16
        Margins.Bottom = 0
        Align = alTop
        AutoSize = False
        Layout = tlCenter
        Caption = 'A year of weekly visitors with a launch spike and two missing weeks. Switch the options on the left; drag on the chart to zoom.'
      end
    end
  end
  object Settings: TPanel
    AlignWithMargins = True
    Top = 72
    Width = 280
    Margins.Left = 16
    Margins.Top = 16
    Margins.Right = 0
    Margins.Bottom = 16
    Align = alLeft
    BorderStyle = bsNone
    ShowCaption = False
    object SettingsScroll: TScrollBox
      Top = 0
      Align = alClient
      BorderStyle = bsNone
      object AxesCaption: TLabel
        AlignWithMargins = True
        Top = 0
        Height = 24
        Margins.Left = 16
        Margins.Top = 16
        Margins.Right = 16
        Margins.Bottom = 4
        Align = alTop
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -17
        Font.Name = 'Segoe UI Semibold'
        Font.Style = []
        ParentFont = False
        Layout = tlCenter
        Caption = 'Axes'
      end
      object RoundRow: TPanel
        AlignWithMargins = True
        Top = 44
        Height = 28
        Margins.Left = 16
        Margins.Top = 0
        Margins.Right = 16
        Margins.Bottom = 0
        Align = alTop
        BorderStyle = bsNone
        ShowCaption = False
        object RoundCheck: TCheckBox
          Top = 0
          Width = 24
          Align = alLeft
          Checked = True
          OnClick = SettingChange
        end
        object RoundLabel: TLabel
          Top = 0
          Align = alClient
          AutoSize = False
          Layout = tlCenter
          OnClick = CheckLabelClick
          Caption = 'Round steps'
        end
      end
      object CompactRow: TPanel
        AlignWithMargins = True
        Top = 72
        Height = 28
        Margins.Left = 16
        Margins.Top = 0
        Margins.Right = 16
        Margins.Bottom = 0
        Align = alTop
        BorderStyle = bsNone
        ShowCaption = False
        object CompactCheck: TCheckBox
          Top = 0
          Width = 24
          Align = alLeft
          Checked = True
          OnClick = SettingChange
        end
        object CompactLabel: TLabel
          Top = 0
          Align = alClient
          AutoSize = False
          Layout = tlCenter
          OnClick = CheckLabelClick
          Caption = 'Short large numbers'
        end
      end
      object CalendarRow: TPanel
        AlignWithMargins = True
        Top = 100
        Height = 28
        Margins.Left = 16
        Margins.Top = 0
        Margins.Right = 16
        Margins.Bottom = 0
        Align = alTop
        BorderStyle = bsNone
        ShowCaption = False
        object CalendarCheck: TCheckBox
          Top = 0
          Width = 24
          Align = alLeft
          Checked = True
          OnClick = SettingChange
        end
        object CalendarLabel: TLabel
          Top = 0
          Align = alClient
          AutoSize = False
          Layout = tlCenter
          OnClick = CheckLabelClick
          Caption = 'Calendar steps on the dates'
        end
      end
      object MinorCombo: TComboBox
        AlignWithMargins = True
        Top = 128
        Height = 28
        Margins.Left = 16
        Margins.Top = 4
        Margins.Right = 16
        Margins.Bottom = 4
        Align = alTop
        Items.Strings = (
          'No minor ticks'
          'Minor ticks'
          'Minor ticks and grid')
        ItemIndex = 0
        OnChange = SettingChange
        Style = csDropDownList
      end
      object LogRow: TPanel
        AlignWithMargins = True
        Top = 164
        Height = 28
        Margins.Left = 16
        Margins.Top = 0
        Margins.Right = 16
        Margins.Bottom = 0
        Align = alTop
        BorderStyle = bsNone
        ShowCaption = False
        object LogCheck: TCheckBox
          Top = 0
          Width = 24
          Align = alLeft
          OnClick = SettingChange
        end
        object LogLabel: TLabel
          Top = 0
          Align = alClient
          AutoSize = False
          Layout = tlCenter
          OnClick = CheckLabelClick
          Caption = 'Logarithmic values'
        end
      end
      object BreakRow: TPanel
        AlignWithMargins = True
        Top = 192
        Height = 28
        Margins.Left = 16
        Margins.Top = 0
        Margins.Right = 16
        Margins.Bottom = 0
        Align = alTop
        BorderStyle = bsNone
        ShowCaption = False
        object BreakCheck: TCheckBox
          Top = 0
          Width = 24
          Align = alLeft
          OnClick = SettingChange
        end
        object BreakLabel: TLabel
          Top = 0
          Align = alClient
          AutoSize = False
          Layout = tlCenter
          OnClick = CheckLabelClick
          Caption = 'Leave out 180k to 420k'
        end
      end
      object ReverseXRow: TPanel
        AlignWithMargins = True
        Top = 220
        Height = 28
        Margins.Left = 16
        Margins.Top = 0
        Margins.Right = 16
        Margins.Bottom = 0
        Align = alTop
        BorderStyle = bsNone
        ShowCaption = False
        object ReverseXCheck: TCheckBox
          Top = 0
          Width = 24
          Align = alLeft
          OnClick = SettingChange
        end
        object ReverseXLabel: TLabel
          Top = 0
          Align = alClient
          AutoSize = False
          Layout = tlCenter
          OnClick = CheckLabelClick
          Caption = 'Reverse the dates'
        end
      end
      object ReverseYRow: TPanel
        AlignWithMargins = True
        Top = 248
        Height = 28
        Margins.Left = 16
        Margins.Top = 0
        Margins.Right = 16
        Margins.Bottom = 0
        Align = alTop
        BorderStyle = bsNone
        ShowCaption = False
        object ReverseYCheck: TCheckBox
          Top = 0
          Width = 24
          Align = alLeft
          OnClick = SettingChange
        end
        object ReverseYLabel: TLabel
          Top = 0
          Align = alClient
          AutoSize = False
          Layout = tlCenter
          OnClick = CheckLabelClick
          Caption = 'Reverse the values'
        end
      end
      object HorizontalRow: TPanel
        AlignWithMargins = True
        Top = 276
        Height = 28
        Margins.Left = 16
        Margins.Top = 0
        Margins.Right = 16
        Margins.Bottom = 0
        Align = alTop
        BorderStyle = bsNone
        ShowCaption = False
        object HorizontalCheck: TCheckBox
          Top = 0
          Width = 24
          Align = alLeft
          OnClick = SettingChange
        end
        object HorizontalLabel: TLabel
          Top = 0
          Align = alClient
          AutoSize = False
          Layout = tlCenter
          OnClick = CheckLabelClick
          Caption = 'Dates down the side'
        end
      end
      object LinesCaption: TLabel
        AlignWithMargins = True
        Top = 304
        Height = 24
        Margins.Left = 16
        Margins.Top = 20
        Margins.Right = 16
        Margins.Bottom = 4
        Align = alTop
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -17
        Font.Name = 'Segoe UI Semibold'
        Font.Style = []
        ParentFont = False
        Layout = tlCenter
        Caption = 'Line'
      end
      object ShapeCombo: TComboBox
        AlignWithMargins = True
        Top = 352
        Height = 28
        Margins.Left = 16
        Margins.Top = 0
        Margins.Right = 16
        Margins.Bottom = 8
        Align = alTop
        Items.Strings = (
          'Straight'
          'Smooth'
          'Smooth, within the values')
        ItemIndex = 2
        OnChange = SettingChange
        Style = csDropDownList
      end
      object GapCombo: TComboBox
        AlignWithMargins = True
        Top = 388
        Height = 28
        Margins.Left = 16
        Margins.Top = 0
        Margins.Right = 16
        Margins.Bottom = 8
        Align = alTop
        Items.Strings = (
          'Missing weeks: leave a gap'
          'Missing weeks: count as zero'
          'Missing weeks: connect')
        ItemIndex = 0
        OnChange = SettingChange
        Style = csDropDownList
      end
      object ThresholdRow: TPanel
        AlignWithMargins = True
        Top = 424
        Height = 28
        Margins.Left = 16
        Margins.Top = 0
        Margins.Right = 16
        Margins.Bottom = 0
        Align = alTop
        BorderStyle = bsNone
        ShowCaption = False
        object ThresholdCheck: TCheckBox
          Top = 0
          Width = 24
          Align = alLeft
          Checked = True
          OnClick = SettingChange
        end
        object ThresholdLabel: TLabel
          Top = 0
          Align = alClient
          AutoSize = False
          Layout = tlCenter
          OnClick = CheckLabelClick
          Caption = 'Red below the target'
        end
      end
      object ReferenceRow: TPanel
        AlignWithMargins = True
        Top = 452
        Height = 28
        Margins.Left = 16
        Margins.Top = 0
        Margins.Right = 16
        Margins.Bottom = 0
        Align = alTop
        BorderStyle = bsNone
        ShowCaption = False
        object ReferenceCheck: TCheckBox
          Top = 0
          Width = 24
          Align = alLeft
          Checked = True
          OnClick = SettingChange
        end
        object ReferenceLabel: TLabel
          Top = 0
          Align = alClient
          AutoSize = False
          Layout = tlCenter
          OnClick = CheckLabelClick
          Caption = 'Target line and typical band'
        end
      end
      object InteractionCaption: TLabel
        AlignWithMargins = True
        Top = 480
        Height = 24
        Margins.Left = 16
        Margins.Top = 20
        Margins.Right = 16
        Margins.Bottom = 4
        Align = alTop
        AutoSize = False
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -17
        Font.Name = 'Segoe UI Semibold'
        Font.Style = []
        ParentFont = False
        Layout = tlCenter
        Caption = 'Interaction'
      end
      object ZoomRow: TPanel
        AlignWithMargins = True
        Top = 528
        Height = 28
        Margins.Left = 16
        Margins.Top = 0
        Margins.Right = 16
        Margins.Bottom = 0
        Align = alTop
        BorderStyle = bsNone
        ShowCaption = False
        object ZoomCheck: TCheckBox
          Top = 0
          Width = 24
          Align = alLeft
          Checked = True
          OnClick = SettingChange
        end
        object ZoomLabel: TLabel
          Top = 0
          Align = alClient
          AutoSize = False
          Layout = tlCenter
          OnClick = CheckLabelClick
          Caption = 'Zoom and pan'
        end
      end
      object CrosshairRow: TPanel
        AlignWithMargins = True
        Top = 556
        Height = 28
        Margins.Left = 16
        Margins.Top = 0
        Margins.Right = 16
        Margins.Bottom = 0
        Align = alTop
        BorderStyle = bsNone
        ShowCaption = False
        object CrosshairCheck: TCheckBox
          Top = 0
          Width = 24
          Align = alLeft
          OnClick = SettingChange
        end
        object CrosshairLabel: TLabel
          Top = 0
          Align = alClient
          AutoSize = False
          Layout = tlCenter
          OnClick = CheckLabelClick
          Caption = 'Crosshair'
        end
      end
      object TooltipsRow: TPanel
        AlignWithMargins = True
        Top = 584
        Height = 28
        Margins.Left = 16
        Margins.Top = 0
        Margins.Right = 16
        Margins.Bottom = 0
        Align = alTop
        BorderStyle = bsNone
        ShowCaption = False
        object TooltipsCheck: TCheckBox
          Top = 0
          Width = 24
          Align = alLeft
          Checked = True
          OnClick = SettingChange
        end
        object TooltipsLabel: TLabel
          Top = 0
          Align = alClient
          AutoSize = False
          Layout = tlCenter
          OnClick = CheckLabelClick
          Caption = 'Tooltips'
        end
      end
      object KeyboardRow: TPanel
        AlignWithMargins = True
        Top = 612
        Height = 28
        Margins.Left = 16
        Margins.Top = 0
        Margins.Right = 16
        Margins.Bottom = 0
        Align = alTop
        BorderStyle = bsNone
        ShowCaption = False
        object KeyboardCheck: TCheckBox
          Top = 0
          Width = 24
          Align = alLeft
          Checked = True
          OnClick = SettingChange
        end
        object KeyboardLabel: TLabel
          Top = 0
          Align = alClient
          AutoSize = False
          Layout = tlCenter
          OnClick = CheckLabelClick
          Caption = 'Arrow keys move along the points'
        end
      end
      object ZoomNote: TLabel
        AlignWithMargins = True
        Top = 640
        Height = 76
        Margins.Left = 16
        Margins.Top = 0
        Margins.Right = 16
        Margins.Bottom = 4
        Align = alTop
        AutoSize = False
        WordWrap = True
        Caption = 'Wheel: zoom at the pointer. Drag: zoom into a rectangle. Shift+drag: pan. Double-click or Esc: all weeks again.'
      end
      object ResetButton: TButton
        AlignWithMargins = True
        Top = 720
        Height = 32
        Margins.Left = 16
        Margins.Top = 4
        Margins.Right = 16
        Margins.Bottom = 16
        Align = alTop
        OnClick = ResetButtonClick
        Caption = 'Show all weeks'
      end
    end
  end
  object Content: TPanel
    AlignWithMargins = True
    Top = 72
    Margins.Left = 16
    Margins.Top = 16
    Margins.Right = 16
    Margins.Bottom = 16
    Align = alClient
    BorderStyle = bsNone
    ShowCaption = False
    object Chart: TTMSFNCChart
      Top = 0
      Align = alClient
      Look = lkModern
      InteractionOptions.ModernZoomPan = True
      InteractionOptions.ShowTooltips = True
      InteractionOptions.AllowKeyboardNavigation = True
      Title.TextHorizontalAlignment = gtaLeading
      Title.Line = False
      Legend.Beside = True
      Legend.Wrap = True
      Title.Text = 'Website visitors per week'
      Title.Subtitle = '2026, with the launch in April'
      Series = <
        item
          Bar.Spacing = 20
          Pie.Size = 200
          Pie.Margins.Left = 10
          Pie.Margins.Top = 10
          Pie.Margins.Right = 10
          Pie.Margins.Bottom = 10
          Labels.Font.Height = -12
          Labels.OffsetY = -10
          Markers.Height = 10
          Markers.Width = 10
          Offset3DX = 15
          Offset3DY = 15
          Legend.Font.Height = -12
          Legend.Left = -10
          XValues.MajorUnitFont.Height = -12
          XValues.MajorUnitSpacing = 5
          XValues.MajorUnitTickMarkSize = 10
          XValues.MinorUnitFont.Height = -12
          XValues.MinorUnitSpacing = 5
          XValues.MinorUnitTickMarkSize = 7
          XValues.Title.Font.Height = -12
          Crosshair.XTextFont.Height = -12
          Crosshair.YTextFont.Height = -12
          YValues.MajorUnitFont.Height = -12
          YValues.MajorUnitSpacing = 5
          YValues.MajorUnitTickMarkSize = 10
          YValues.MinorUnitFont.Height = -12
          YValues.MinorUnitSpacing = 5
          YValues.MinorUnitTickMarkSize = 7
          YValues.Title.Font.Height = -12
          AutoXRange = arEnabled
          AutoYRange = arEnabledZeroBased
          ChartType = ctLine
          LegendText = 'Visitors'
          Stroke.Width = 2
          Threshold.Enabled = True
          Threshold.Value = 60000
          XValues.CalendarUnits = True
          XValues.MajorUnit = 30
          XValues.MajorUnitFormat = 'd mmm'
          XValues.MajorUnitFormatType = vftDateTime
          YValues.NiceBounds = True
          YValues.Decimals = -2
          YValues.CompactNumbers = True
          YGrid.Visible = True
          Smoothing = clsMonotone
          YValues.ReferenceLines = <
            item
              Font.Height = -12
              Kind = crlkBand
              Value = 80000
              EndValue = 110000
              Text = 'Typical week'
            end
            item
              Font.Height = -12
              Value = 60000
              Text = 'Target'
            end>
        end>
    end
  end
  object ThemeManager: TTMSFNCThemeManager
    Theme = 'Fluent Light'
    Left = 1100
    Top = 660
  end
end
