object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'TMS FNC Chart - Machine Monitor'
  ClientHeight = 760
  ClientWidth = 1200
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
    Width = 1200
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
      Left = 1000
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
      Width = 968
      Height = 56
      TabOrder = 1
      BorderStyle = bsNone
      ShowCaption = False
      object TitleLabel: TLabel
        Align = alTop
        Left = 0
        Top = 0
        Width = 968
        Height = 34
        Caption = 'Machine Monitor'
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
        Width = 968
        Height = 20
        Tag = 1
        Caption = 'A press that reports twice a second. Both charts, their pointer and the half hour below stay together.'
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
  object Content: TPanel
    Align = alClient
    AlignWithMargins = True
    Margins.Left = 16
    Margins.Top = 0
    Margins.Right = 16
    Margins.Bottom = 16
    Left = 16
    Top = 72
    Width = 1168
    Height = 672
    TabOrder = 1
    BorderStyle = bsNone
    ShowCaption = False
    object MachineCard: TPanel
      Align = alRight
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 0
      Left = 872
      Top = 0
      Width = 296
      Height = 672
      Padding.Left = 16
      Padding.Top = 16
      Padding.Right = 16
      Padding.Bottom = 16
      Tag = 1
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 1
      object MachineRow: TPanel
        Align = alTop
        Left = 16
        Top = 16
        Width = 264
        Height = 24
        TabOrder = 0
        BorderStyle = bsNone
        ShowCaption = False
        object StateLabel: TLabel
          Align = alRight
          Left = 184
          Top = 0
          Width = 80
          Height = 24
          Tag = 1
          Caption = 'Running'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -13
          Font.Name = 'Segoe UI'
          Font.Style = []
          ParentFont = False
          AutoSize = False
          Layout = tlCenter
        end
        object MachineCaption: TLabel
          Align = alClient
          Left = 0
          Top = 0
          Width = 184
          Height = 24
          Caption = 'Press 4'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Segoe UI Semibold'
          Font.Style = []
          ParentFont = False
          AutoSize = False
          Layout = tlCenter
        end
      end
      object FeedRow: TPanel
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 8
        Margins.Right = 0
        Margins.Bottom = 0
        Left = 16
        Top = 48
        Width = 264
        Height = 32
        TabOrder = 1
        BorderStyle = bsNone
        ShowCaption = False
        object StartButton: TButton
          Align = alLeft
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 0
          Margins.Right = 8
          Margins.Bottom = 0
          Left = 0
          Top = 0
          Width = 82
          Height = 32
          Caption = 'Start'
          TabOrder = 0
          OnClick = StartButtonClick
        end
        object PauseButton: TButton
          Align = alLeft
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 0
          Margins.Right = 8
          Margins.Bottom = 0
          Left = 90
          Top = 0
          Width = 82
          Height = 32
          Caption = 'Pause'
          TabOrder = 1
          OnClick = PauseButtonClick
        end
        object LatestButton: TButton
          Align = alClient
          Left = 180
          Top = 0
          Width = 84
          Height = 32
          Caption = 'Latest'
          TabOrder = 2
          OnClick = LatestButtonClick
        end
      end
      object KeepLabel: TLabel
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 12
        Margins.Right = 0
        Margins.Bottom = 0
        Left = 16
        Top = 92
        Width = 264
        Height = 20
        Tag = 1
        Caption = 'Readings kept'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        AutoSize = False
        Layout = tlCenter
      end
      object KeepCombo: TComboBox
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 2
        Margins.Right = 0
        Margins.Bottom = 0
        Left = 16
        Top = 114
        Width = 264
        Height = 28
        Style = csDropDownList
        Items.Strings = (
          '2000'
          '4000'
          '8000')
        ItemIndex = 1
        TabOrder = 3
        OnChange = KeepComboChange
      end
      object HoverRow: TPanel
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 8
        Margins.Right = 0
        Margins.Bottom = 0
        Left = 16
        Top = 150
        Width = 264
        Height = 26
        TabOrder = 4
        BorderStyle = bsNone
        ShowCaption = False
        object HoverCheck: TCheckBox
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
        object HoverLabel: TLabel
          Align = alClient
          Left = 24
          Top = 0
          Width = 240
          Height = 26
          Caption = 'Wait while the pointer is on it'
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
      object AlarmCaption: TLabel
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 16
        Margins.Right = 0
        Margins.Bottom = 0
        Left = 16
        Top = 192
        Width = 264
        Height = 24
        Caption = 'Alarms'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -15
        Font.Name = 'Segoe UI Semibold'
        Font.Style = []
        ParentFont = False
        AutoSize = False
        Layout = tlCenter
      end
      object AlarmNote: TLabel
        Align = alTop
        Left = 16
        Top = 216
        Width = 264
        Height = 20
        Tag = 1
        Caption = 'Click one to go there.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        AutoSize = False
        Layout = tlCenter
      end
      object ExportButton: TButton
        Align = alBottom
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 8
        Margins.Right = 0
        Margins.Bottom = 0
        Left = 16
        Top = 624
        Width = 264
        Height = 32
        Caption = 'Export the chart...'
        TabOrder = 8
        OnClick = ExportButtonClick
      end
      object AlarmList: TListBox
        Align = alClient
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 8
        Margins.Right = 0
        Margins.Bottom = 0
        Left = 16
        Top = 244
        Width = 264
        Height = 372
        ItemHeight = 17
        TabOrder = 7
        OnClick = AlarmListClick
      end
    end
    object Charts: TPanel
      Align = alClient
      Left = 0
      Top = 0
      Width = 856
      Height = 672
      TabOrder = 0
      BorderStyle = bsNone
      ShowCaption = False
      object TemperatureChart: TTMSFNCChart
        Align = alTop
        Left = 0
        Top = 0
        Width = 856
        Height = 280
        TabOrder = 0
        Look = lkModern
        InteractionOptions.ShowTooltips = True
        InteractionOptions.AllowKeyboardNavigation = True
        Title.TextHorizontalAlignment = gtaLeading
        Title.Line = False
        YAxis.Line = False
        Legend.Beside = True
        Legend.Wrap = True
        Title.Text = 'Temperature'
        Title.Subtitle = 'Degrees Celsius'
        Legend.Visible = False
        Link = ChartLink
        InteractionOptions.ModernZoomPan = True
        SeriesMargins.Right = 24
        YAxis.AutoSize = False
        YAxis.Width = 44.000000000000000000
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
            ChartType = ctLine
            LegendText = 'Temperature'
            Stroke.Width = 2
            YValues.NiceBounds = True
            YValues.Decimals = -2
            YValues.MajorUnitTickMarkColor = -1
            YGrid.Visible = True
            AutoYRange = arDisabled
            MinY = 50.000000000000000000
            MaxY = 90.000000000000000000
            Labels.Format = '%.1f'
            XValues.CalendarUnits = True
            YValues.ReferenceLines = <
              item
                Kind = crlkBand
                Value = 60.000000000000000000
                EndValue = 75.000000000000000000
                Text = 'Good'
              end
              item
                Value = 80.000000000000000000
                Text = 'Too hot'
              end>
          end>
        OnRangeChanged = ChartRangeChanged
      end
      object Navigator: TTMSFNCChartRangeNavigator
        Align = alBottom
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 12
        Margins.Right = 0
        Margins.Bottom = 0
        Left = 0
        Top = 552
        Width = 856
        Height = 120
        TabOrder = 2
        Link = ChartLink
        Look = lkModern
      end
      object VibrationChart: TTMSFNCChart
        Align = alClient
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 12
        Margins.Right = 0
        Margins.Bottom = 0
        Left = 0
        Top = 292
        Width = 856
        Height = 248
        TabOrder = 1
        Look = lkModern
        InteractionOptions.ShowTooltips = True
        InteractionOptions.AllowKeyboardNavigation = True
        Title.TextHorizontalAlignment = gtaLeading
        Title.Line = False
        YAxis.Line = False
        Legend.Beside = True
        Legend.Wrap = True
        Title.Text = 'Vibration'
        Title.Subtitle = 'Millimeters per second'
        Legend.Visible = False
        Link = ChartLink
        InteractionOptions.ModernZoomPan = True
        SeriesMargins.Right = 24
        YAxis.AutoSize = False
        YAxis.Width = 44.000000000000000000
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
            ChartType = ctLine
            LegendText = 'Vibration'
            Stroke.Width = 2
            YValues.NiceBounds = True
            YValues.Decimals = -2
            YValues.MajorUnitTickMarkColor = -1
            YGrid.Visible = True
            AutoYRange = arDisabled
            MinY = 0.000000000000000000
            MaxY = 6.000000000000000000
            Labels.Format = '%.1f'
            XValues.CalendarUnits = True
            YValues.ReferenceLines = <
              item
                Value = 4.500000000000000000
                Text = 'Too much'
              end>
          end>
        OnRangeChanged = ChartRangeChanged
      end
    end
  end
  object ChartLink: TTMSFNCChartLink
  end
  object FeedTimer: TTimer
    Enabled = False
    Interval = 500
    OnTimer = FeedTimerTimer
  end
  object ThemeManager: TTMSFNCThemeManager
    Theme = 'Fluent Light'
  end
end
