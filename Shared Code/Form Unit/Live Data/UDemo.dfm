object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'TMS FNC Chart - Live Data'
  ClientHeight = 720
  ClientWidth = 1200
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
    Align = alTop
    Left = 0
    Top = 0
    Width = 1200
    Height = 72
    BorderStyle = bsNone
    ShowCaption = False
    TabOrder = 0
    object ThemeCombo: TComboBox
      Align = alRight
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 20
      Margins.Right = 24
      Margins.Bottom = 20
      Left = 976
      Top = 20
      Width = 200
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
      Margins.Left = 24
      Margins.Top = 10
      Margins.Right = 16
      Margins.Bottom = 6
      Left = 24
      Top = 10
      Width = 936
      Height = 56
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 1
      object TitleLabel: TLabel
        Align = alTop
        Left = 0
        Top = 0
        Width = 936
        Height = 34
        Caption = 'Live Data'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -27
        Font.Name = 'Segoe UI Semibold'
        Font.Style = []
        ParentFont = False
        Layout = tlCenter
      end
      object DescriptionLabel: TLabel
        Align = alTop
        Left = 0
        Top = 34
        Width = 936
        Height = 20
        Caption = 'A machine monitor fed by a timer: two linked charts keep the latest readings and share one tooltip.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        Layout = tlCenter
      end
    end
  end
  object SettingsPanel: TPanel
    Align = alLeft
    AlignWithMargins = True
    Margins.Left = 16
    Margins.Top = 0
    Margins.Right = 0
    Margins.Bottom = 16
    Left = 16
    Top = 72
    Width = 260
    Height = 632
    Padding.Left = 16
    Padding.Top = 16
    Padding.Right = 16
    Padding.Bottom = 16
    BorderStyle = bsNone
    ShowCaption = False
    TabOrder = 1
    object FeedCaption: TLabel
      Align = alTop
      Left = 16
      Top = 16
      Width = 228
      Height = 24
      Caption = 'Feed'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -17
      Font.Name = 'Segoe UI Semibold'
      Font.Style = []
      ParentFont = False
      Layout = tlCenter
    end
    object FeedButton: TButton
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 8
      Margins.Right = 0
      Margins.Bottom = 0
      Left = 16
      Top = 48
      Width = 228
      Height = 32
      Caption = 'Pause'
      TabOrder = 0
      OnClick = FeedButtonClick
    end
    object StatusLabel: TLabel
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 8
      Margins.Right = 0
      Margins.Bottom = 0
      Left = 16
      Top = 88
      Width = 228
      Height = 40
      Caption = 'A reading every half second.'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      WordWrap = True
    end
    object PointsCaption: TLabel
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 16
      Margins.Right = 0
      Margins.Bottom = 0
      Left = 16
      Top = 144
      Width = 228
      Height = 24
      Caption = 'Points kept'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -17
      Font.Name = 'Segoe UI Semibold'
      Font.Style = []
      ParentFont = False
      Layout = tlCenter
    end
    object PointsCombo: TComboBox
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 8
      Margins.Right = 0
      Margins.Bottom = 0
      Left = 16
      Top = 176
      Width = 228
      Height = 32
      Style = csDropDownList
      TabOrder = 1
      OnChange = PointsComboChange
    end
    object TryCaption: TLabel
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 24
      Margins.Right = 0
      Margins.Bottom = 0
      Left = 16
      Top = 232
      Width = 228
      Height = 24
      Caption = 'Try this'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -17
      Font.Name = 'Segoe UI Semibold'
      Font.Style = []
      ParentFont = False
      Layout = tlCenter
    end
    object TryText: TLabel
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 4
      Margins.Right = 0
      Margins.Bottom = 0
      Left = 16
      Top = 260
      Width = 228
      Height = 140
      Caption = 'Point at a chart: both stop scrolling and one tooltip shows the readings of that moment. Drag a rectangle to zoom; drag the window of the navigator to move through the run; a double-click shows all again.'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      WordWrap = True
    end
  end
  object Content: TPanel
    Align = alClient
    AlignWithMargins = True
    Margins.Left = 16
    Margins.Top = 0
    Margins.Right = 16
    Margins.Bottom = 16
    Left = 292
    Top = 72
    Width = 892
    Height = 632
    BorderStyle = bsNone
    ShowCaption = False
    TabOrder = 2
    object Navigator: TTMSFNCChartRangeNavigator
      Align = alBottom
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 12
      Margins.Right = 0
      Margins.Bottom = 0
      Left = 0
      Top = 568
      Width = 892
      Height = 64
      TabOrder = 0
      Link = ChartLink
      Look = lkModern
    end
    object TemperatureChart: TTMSFNCChart
      Align = alTop
      Left = 0
      Top = 0
      Width = 892
      Height = 280
      TabOrder = 1
      Look = lkModern
      InteractionOptions.ModernZoomPan = True
      InteractionOptions.ShowTooltips = True
      InteractionOptions.AllowKeyboardNavigation = True
      InteractionOptions.PauseOnHover = True
      Legend.Visible = False
      Link = ChartLink
      Title.TextHorizontalAlignment = gtaLeading
      SeriesMargins.Right = 20
      YAxis.AutoSize = False
      YAxis.Positions = [ypLeft]
      YAxis.Width = 44.000000000000000000
      Title.Line = False
      YAxis.Line = False
      Legend.Beside = True
      Legend.Wrap = True
      Title.Text = 'Temperature'
      Title.Subtitle = 'Bearing, degrees Celsius'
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
          Labels.Format = '%.1f '#176'C'
          MaxPoints = 120
          Stroke.Width = 2
          XValues.CalendarUnits = True
          YGrid.Visible = True
          YValues.NiceBounds = True
          YValues.Decimals = -2
          AutoYRange = arDisabled
          MaxY = 100.000000000000000000
          MinY = 40.000000000000000000
          YValues.MajorUnitTickMarkColor = -1
          Smoothing = clsSpline
          YValues.ReferenceLines = <
            item
              Value = 90.000000000000000000
              Text = 'Alarm at 90 '#176'C'
            end>
        end>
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
      Width = 892
      Height = 264
      TabOrder = 2
      Look = lkModern
      InteractionOptions.ModernZoomPan = True
      InteractionOptions.ShowTooltips = True
      InteractionOptions.AllowKeyboardNavigation = True
      InteractionOptions.PauseOnHover = True
      Legend.Visible = False
      Link = ChartLink
      Title.TextHorizontalAlignment = gtaLeading
      SeriesMargins.Right = 20
      YAxis.AutoSize = False
      YAxis.Positions = [ypLeft]
      YAxis.Width = 44.000000000000000000
      Title.Line = False
      YAxis.Line = False
      Legend.Beside = True
      Legend.Wrap = True
      Title.Text = 'Vibration'
      Title.Subtitle = 'Velocity, mm/s'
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
          Labels.Format = '%.2f mm/s'
          MaxPoints = 120
          Stroke.Width = 2
          XValues.CalendarUnits = True
          YGrid.Visible = True
          YValues.NiceBounds = True
          YValues.Decimals = -2
          AutoYRange = arEnabledZeroBased
          YValues.MajorUnitTickMarkColor = -1
          Smoothing = clsSpline
        end>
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
