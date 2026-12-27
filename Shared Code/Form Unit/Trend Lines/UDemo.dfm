object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'TMS FNC Chart - Trend Lines'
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
        Caption = 'Trend Lines'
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
        Caption = 'Lines the chart works out from your data.'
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
    object OrdersCaption: TLabel
      Align = alTop
      Left = 16
      Top = 16
      Width = 216
      Height = 24
      Caption = 'Orders per day'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'Segoe UI Semibold'
      Font.Style = []
      ParentFont = False
      AutoSize = False
      Layout = tlCenter
    end
    object AverageRow: TPanel
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 4
      Margins.Right = 0
      Margins.Bottom = 0
      Left = 16
      Top = 44
      Width = 216
      Height = 26
      TabOrder = 1
      BorderStyle = bsNone
      ShowCaption = False
      object AverageCheck: TCheckBox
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
      object AverageLabel: TLabel
        Align = alClient
        Left = 24
        Top = 0
        Width = 192
        Height = 26
        Caption = 'Moving average'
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
    object DaysLabel: TLabel
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 8
      Margins.Right = 0
      Margins.Bottom = 0
      Left = 16
      Top = 78
      Width = 216
      Height = 20
      Tag = 1
      Caption = 'Days'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      AutoSize = False
      Layout = tlCenter
    end
    object DaysCombo: TComboBox
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 2
      Margins.Right = 0
      Margins.Bottom = 0
      Left = 16
      Top = 100
      Width = 216
      Height = 28
      Style = csDropDownList
      Items.Strings = (
        '3'
        '7'
        '14')
      ItemIndex = 1
      TabOrder = 3
      OnChange = SettingChange
    end
    object TrendRow: TPanel
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 4
      Margins.Right = 0
      Margins.Bottom = 0
      Left = 16
      Top = 132
      Width = 216
      Height = 26
      TabOrder = 4
      BorderStyle = bsNone
      ShowCaption = False
      object TrendCheck: TCheckBox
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
      object TrendLabel: TLabel
        Align = alClient
        Left = 24
        Top = 0
        Width = 192
        Height = 26
        Caption = 'Trend line'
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
    object ChannelRow: TPanel
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 4
      Margins.Right = 0
      Margins.Bottom = 0
      Left = 16
      Top = 162
      Width = 216
      Height = 26
      TabOrder = 5
      BorderStyle = bsNone
      ShowCaption = False
      object ChannelCheck: TCheckBox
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
      object ChannelLabel: TLabel
        Align = alClient
        Left = 24
        Top = 0
        Width = 192
        Height = 26
        Caption = 'Trend channel'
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
    object CausesCaption: TLabel
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 16
      Margins.Right = 0
      Margins.Bottom = 0
      Left = 16
      Top = 204
      Width = 216
      Height = 24
      Caption = 'Complaints'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'Segoe UI Semibold'
      Font.Style = []
      ParentFont = False
      AutoSize = False
      Layout = tlCenter
    end
    object ParetoRow: TPanel
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 4
      Margins.Right = 0
      Margins.Bottom = 0
      Left = 16
      Top = 232
      Width = 216
      Height = 26
      TabOrder = 7
      BorderStyle = bsNone
      ShowCaption = False
      object ParetoCheck: TCheckBox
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
      object ParetoLabel: TLabel
        Align = alClient
        Left = 24
        Top = 0
        Width = 192
        Height = 26
        Caption = 'Pareto line'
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
      Top = 446
      Width = 748
      Height = 146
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
        Height = 88
        TabStop = False
        BorderStyle = bsNone
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Consolas'
        Font.Style = []
        Lines.Strings = (
          'Chart.AddMovingAverage(0, 0, 39, 7);'
          'Chart.AddTrendLine(0, 0, 39);'
          'Chart.AddTrendChannelBand(0, 0, 39);'
          'CausesChart.AddParetoLine(0, 0, 4, False);')
        ParentFont = False
        ReadOnly = True
        TabOrder = 0
        WordWrap = False
      end
    end
    object ChartArea: TPanel
      Align = alClient
      Left = 0
      Top = 0
      Width = 748
      Height = 434
      TabOrder = 0
      BorderStyle = bsNone
      ShowCaption = False
      object OrdersChart: TTMSFNCChart
        Align = alLeft
        Left = 0
        Top = 0
        Width = 430
        Height = 434
        TabOrder = 0
        Look = lkModern
        InteractionOptions.ShowTooltips = True
        InteractionOptions.AllowKeyboardNavigation = True
        Title.TextHorizontalAlignment = gtaLeading
        Title.Line = False
        YAxis.Line = False
        Legend.Beside = True
        Legend.Wrap = True
        Title.Text = 'Orders per day'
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
            AutoXRange = arCommon
            AutoYRange = arCommon
            ChartType = ctXYMarker
            LegendText = 'Orders'
            YValues.NiceBounds = True
            YValues.Decimals = -2
            YValues.MajorUnitTickMarkColor = -1
            YGrid.Visible = True
            Markers.Visible = True
            XValues.MajorUnit = 10.000000000000000000
            XValues.Decimals = -2
          end>
      end
      object CausesChart: TTMSFNCChart
        Align = alClient
        AlignWithMargins = True
        Margins.Left = 12
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 0
        Left = 442
        Top = 0
        Width = 306
        Height = 434
        TabOrder = 1
        Look = lkModern
        InteractionOptions.ShowTooltips = True
        InteractionOptions.AllowKeyboardNavigation = True
        Title.TextHorizontalAlignment = gtaLeading
        Title.Line = False
        YAxis.Line = False
        Legend.Beside = True
        Legend.Wrap = True
        Title.Text = 'Complaints by cause'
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
            AutoXRange = arCommon
            AutoYRange = arCommonZeroBased
            ChartType = ctBar
            LegendText = 'Complaints'
            Mode = smStatistical
            YValues.NiceBounds = True
            YValues.Decimals = -2
            YValues.MajorUnitTickMarkColor = -1
            YGrid.Visible = True
          end>
      end
    end
  end
  object ThemeManager: TTMSFNCThemeManager
    Theme = 'Fluent Light'
  end
end
