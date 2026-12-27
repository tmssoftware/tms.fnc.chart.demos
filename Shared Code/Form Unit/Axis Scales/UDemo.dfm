object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'TMS FNC Chart - Axis Scales'
  ClientHeight = 680
  ClientWidth = 1040
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -13
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poScreenCenter
  OnCreate = FormCreate
  TextHeight = 17
  object Header: TPanel
    Align = alTop
    Left = 0
    Top = 0
    Width = 1040
    Height = 72
    TabOrder = 0
    BorderStyle = bsNone
    ShowCaption = False
    object ThemeCombo: TComboBox
      Align = alRight
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 20
      Margins.Right = 16
      Margins.Bottom = 20
      Left = 840
      Top = 20
      Width = 184
      Height = 32
      Style = csDropDownList
      Items.Strings = (
        'Fluent Light'
        'Fluent Dark')
      ItemIndex = 0
      TabOrder = 0
      OnChange = ThemeComboChange
    end
    object HeaderText: TPanel
      Align = alClient
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 10
      Margins.Right = 16
      Margins.Bottom = 6
      Left = 16
      Top = 10
      Width = 808
      Height = 56
      TabOrder = 1
      BorderStyle = bsNone
      ShowCaption = False
      object TitleLabel: TLabel
        Align = alTop
        Left = 0
        Top = 0
        Width = 808
        Height = 34
        Caption = 'Axis Scales'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -27
        Font.Name = 'Segoe UI Semibold'
        Font.Style = []
        ParentFont = False
        AutoSize = False
        Layout = tlCenter
      end
      object DescriptionLabel: TLabel
        Align = alTop
        Left = 0
        Top = 34
        Width = 808
        Height = 20
        Tag = 1
        Caption = 'Linear, logarithmic, upside down or broken, with steps you can read.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        AutoSize = False
        Layout = tlCenter
      end
    end
  end
  object Options: TPanel
    Align = alLeft
    AlignWithMargins = True
    Margins.Left = 16
    Margins.Top = 0
    Margins.Right = 0
    Margins.Bottom = 16
    Left = 16
    Top = 72
    Width = 248
    Height = 592
    Padding.Left = 16
    Padding.Top = 16
    Padding.Right = 16
    Padding.Bottom = 16
    Tag = 1
    BorderStyle = bsNone
    ShowCaption = False
    TabOrder = 1
    object ScaleCaption: TLabel
      Align = alTop
      Left = 16
      Top = 16
      Width = 216
      Height = 24
      Caption = 'Vertical axis'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'Segoe UI Semibold'
      Font.Style = []
      ParentFont = False
      AutoSize = False
      Layout = tlCenter
    end
    object ScaleCombo: TComboBox
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 8
      Margins.Right = 0
      Margins.Bottom = 0
      Left = 16
      Top = 48
      Width = 216
      Height = 28
      Style = csDropDownList
      Items.Strings = (
        'Linear'
        'Logarithmic')
      ItemIndex = 1
      TabOrder = 1
      OnChange = SettingChange
    end
    object ReversedRow: TPanel
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 4
      Margins.Right = 0
      Margins.Bottom = 0
      Left = 16
      Top = 80
      Width = 216
      Height = 26
      TabOrder = 2
      BorderStyle = bsNone
      ShowCaption = False
      object ReversedCheck: TCheckBox
        Align = alLeft
        Left = 0
        Top = 0
        Width = 24
        Height = 26
        Caption = ''
        TabOrder = 0
        OnClick = SettingChange
      end
      object ReversedLabel: TLabel
        Align = alClient
        Left = 24
        Top = 0
        Width = 192
        Height = 26
        Caption = 'Upside down'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        AutoSize = False
        Layout = tlCenter
        OnClick = CheckLabelClick
      end
    end
    object BreakRow: TPanel
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 4
      Margins.Right = 0
      Margins.Bottom = 0
      Left = 16
      Top = 110
      Width = 216
      Height = 26
      TabOrder = 3
      BorderStyle = bsNone
      ShowCaption = False
      object BreakCheck: TCheckBox
        Align = alLeft
        Left = 0
        Top = 0
        Width = 24
        Height = 26
        Caption = ''
        TabOrder = 0
        OnClick = SettingChange
      end
      object BreakLabel: TLabel
        Align = alClient
        Left = 24
        Top = 0
        Width = 192
        Height = 26
        Caption = 'Leave out 2,500 to 4,500'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        AutoSize = False
        Layout = tlCenter
        OnClick = CheckLabelClick
      end
    end
    object StepsCaption: TLabel
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 16
      Margins.Right = 0
      Margins.Bottom = 0
      Left = 16
      Top = 152
      Width = 216
      Height = 24
      Caption = 'Steps'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'Segoe UI Semibold'
      Font.Style = []
      ParentFont = False
      AutoSize = False
      Layout = tlCenter
    end
    object RoundRow: TPanel
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 4
      Margins.Right = 0
      Margins.Bottom = 0
      Left = 16
      Top = 180
      Width = 216
      Height = 26
      TabOrder = 5
      BorderStyle = bsNone
      ShowCaption = False
      object RoundCheck: TCheckBox
        Align = alLeft
        Left = 0
        Top = 0
        Width = 24
        Height = 26
        Caption = ''
        Checked = True
        State = cbChecked
        TabOrder = 0
        OnClick = SettingChange
      end
      object RoundLabel: TLabel
        Align = alClient
        Left = 24
        Top = 0
        Width = 192
        Height = 26
        Caption = 'Round values'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        AutoSize = False
        Layout = tlCenter
        OnClick = CheckLabelClick
      end
    end
    object TicksRow: TPanel
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 4
      Margins.Right = 0
      Margins.Bottom = 0
      Left = 16
      Top = 210
      Width = 216
      Height = 26
      TabOrder = 6
      BorderStyle = bsNone
      ShowCaption = False
      object TicksCheck: TCheckBox
        Align = alLeft
        Left = 0
        Top = 0
        Width = 24
        Height = 26
        Caption = ''
        Checked = True
        State = cbChecked
        TabOrder = 0
        OnClick = SettingChange
      end
      object TicksLabel: TLabel
        Align = alClient
        Left = 24
        Top = 0
        Width = 192
        Height = 26
        Caption = 'Small ticks between'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        AutoSize = False
        Layout = tlCenter
        OnClick = CheckLabelClick
      end
    end
    object CompactRow: TPanel
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 4
      Margins.Right = 0
      Margins.Bottom = 0
      Left = 16
      Top = 240
      Width = 216
      Height = 26
      TabOrder = 7
      BorderStyle = bsNone
      ShowCaption = False
      object CompactCheck: TCheckBox
        Align = alLeft
        Left = 0
        Top = 0
        Width = 24
        Height = 26
        Caption = ''
        TabOrder = 0
        OnClick = SettingChange
      end
      object CompactLabel: TLabel
        Align = alClient
        Left = 24
        Top = 0
        Width = 192
        Height = 26
        Caption = 'Short numbers (10k)'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        AutoSize = False
        Layout = tlCenter
        OnClick = CheckLabelClick
      end
    end
    object CalendarRow: TPanel
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 4
      Margins.Right = 0
      Margins.Bottom = 0
      Left = 16
      Top = 270
      Width = 216
      Height = 26
      TabOrder = 8
      BorderStyle = bsNone
      ShowCaption = False
      object CalendarCheck: TCheckBox
        Align = alLeft
        Left = 0
        Top = 0
        Width = 24
        Height = 26
        Caption = ''
        Checked = True
        State = cbChecked
        TabOrder = 0
        OnClick = SettingChange
      end
      object CalendarLabel: TLabel
        Align = alClient
        Left = 24
        Top = 0
        Width = 192
        Height = 26
        Caption = 'Months on the date axis'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        AutoSize = False
        Layout = tlCenter
        OnClick = CheckLabelClick
      end
    end
  end
  object Content: TPanel
    Align = alClient
    AlignWithMargins = True
    Margins.Left = 12
    Margins.Top = 0
    Margins.Right = 16
    Margins.Bottom = 16
    Left = 276
    Top = 72
    Width = 748
    Height = 592
    TabOrder = 2
    BorderStyle = bsNone
    ShowCaption = False
    object CodeCard: TPanel
      Align = alBottom
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 12
      Margins.Right = 0
      Margins.Bottom = 0
      Left = 0
      Top = 460
      Width = 748
      Height = 132
      Padding.Left = 16
      Padding.Top = 16
      Padding.Right = 16
      Padding.Bottom = 16
      Tag = 1
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 1
      object CodeCaption: TLabel
        Align = alTop
        Left = 16
        Top = 16
        Width = 716
        Height = 24
        Caption = 'The code'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'Segoe UI Semibold'
        Font.Style = []
        ParentFont = False
        AutoSize = False
        Layout = tlCenter
      end
      object CodeText: TMemo
        Align = alClient
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 2
        Margins.Right = 0
        Margins.Bottom = 0
        Left = 16
        Top = 42
        Width = 716
        Height = 74
        TabStop = False
        BorderStyle = bsNone
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Consolas'
        Font.Style = []
        Lines.Strings = (
          'Serie.LogarithmicY := True;'
          'Serie.YValues.NiceBounds := True;'
          'Serie.YValues.Breaks.AddBreak(2500, 4500);'
          'Serie.XValues.CalendarUnits := True;')
        ParentFont = False
        ReadOnly = True
        TabOrder = 0
        WordWrap = False
      end
    end
    object Chart: TTMSFNCChart
      Align = alClient
      Left = 0
      Top = 0
      Width = 748
      Height = 448
      TabOrder = 0
      Look = lkModern
      InteractionOptions.ShowTooltips = True
      InteractionOptions.AllowKeyboardNavigation = True
      Title.TextHorizontalAlignment = gtaLeading
      Title.Line = False
      YAxis.Line = False
      Legend.Beside = True
      Legend.Wrap = True
      Title.Text = 'Growth in a year'
      Title.Subtitle = 'Users per month'
      Legend.Visible = False
      SeriesMargins.Right = 24
      Series = <
        item
          Labels.Font.Height = -12
          Legend.Font.Height = -12
          CrossHair.XTextFont.Height = -12
          CrossHair.YTextFont.Height = -12
          XValues.MajorUnitFont.Height = -12
          XValues.MajorUnitSpacing = 5.000000000000000000
          XValues.MajorUnitTickMarkSize = 10.000000000000000000
          XValues.MinorUnitFont.Height = -12
          XValues.MinorUnitSpacing = 5.000000000000000000
          XValues.MinorUnitTickMarkSize = 7.000000000000000000
          XValues.Title.Font.Height = -12
          YValues.MajorUnitFont.Height = -12
          YValues.MajorUnitSpacing = 5.000000000000000000
          YValues.MajorUnitTickMarkSize = 10.000000000000000000
          YValues.MinorUnitFont.Height = -12
          YValues.MinorUnitSpacing = 5.000000000000000000
          YValues.MinorUnitTickMarkSize = 7.000000000000000000
          YValues.Title.Font.Height = -12
          Bar.Spacing = 20.000000000000000000
          Labels.OffsetY = -10.000000000000000000
          Markers.Height = 10.000000000000000000
          Markers.Width = 10.000000000000000000
          Offset3DX = 15.000000000000000000
          Offset3DY = 15.000000000000000000
          Pie.Size = 200.000000000000000000
          Pie.Margins.Left = 10
          Pie.Margins.Top = 10
          Pie.Margins.Right = 10
          Pie.Margins.Bottom = 10
          AutoXRange = arEnabled
          AutoYRange = arCommonZeroBased
          ChartType = ctLine
          LegendText = 'Users'
          Stroke.Width = 2
          YValues.NiceBounds = True
          YValues.Decimals = -2
          YValues.MajorUnitTickMarkColor = -1
          YGrid.Visible = True
          Markers.Visible = True
          Labels.Format = '%.0n'
          YValues.MajorUnitFormat = '%.0n'
          XValues.CalendarUnits = True
          XValues.MajorUnitFormat = 'd mmm'
          XValues.MajorUnitFormatType = vftDateTime
        end>
    end
  end
  object ThemeManager: TTMSFNCThemeManager
    Theme = 'Fluent Light'
  end
end
