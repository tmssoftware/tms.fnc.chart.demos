object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'TMS FNC Chart - Sales Dashboard'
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
        Caption = 'Sales Dashboard'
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
        Caption = 'The sales of a year in three charts: point at a value, click a legend item to hide its series, or ask the charts about their data.'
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
    object TryCaption: TLabel
      Align = alTop
      Left = 16
      Top = 16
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
      Top = 44
      Width = 228
      Height = 80
      Caption = 'Point at a value to see it in a tooltip. Click a chart, then press the arrow keys, Home and End. Click a legend item to hide or show its series.'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      WordWrap = True
    end
    object AskBox: TPanel
      Align = alClient
      Left = 16
      Top = 124
      Width = 228
      Height = 492
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 0
      object AskCaption: TLabel
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 24
        Margins.Right = 0
        Margins.Bottom = 0
        Left = 0
        Top = 24
        Width = 228
        Height = 24
        Caption = 'Ask about the data'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -17
        Font.Name = 'Segoe UI Semibold'
        Font.Style = []
        ParentFont = False
        Layout = tlCenter
      end
      object AskChartCombo: TComboBox
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 8
        Margins.Right = 0
        Margins.Bottom = 0
        Left = 0
        Top = 56
        Width = 228
        Height = 32
        Style = csDropDownList
        Items.Strings = (
          'Revenue per month'
          'Orders per quarter')
        ItemIndex = 0
        TabOrder = 0
        OnChange = AskChartComboChange
      end
      object ExplainButton: TButton
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 8
        Margins.Right = 0
        Margins.Bottom = 0
        Left = 0
        Top = 96
        Width = 228
        Height = 32
        Caption = 'Explain the trend'
        TabOrder = 1
        OnClick = ExplainButtonClick
      end
      object SuggestButton: TButton
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 8
        Margins.Right = 0
        Margins.Bottom = 0
        Left = 0
        Top = 136
        Width = 228
        Height = 32
        Caption = 'Suggest a chart type'
        TabOrder = 2
        OnClick = SuggestButtonClick
      end
      object ProposalBox: TPanel
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 8
        Margins.Right = 0
        Margins.Bottom = 0
        Left = 0
        Top = 176
        Width = 228
        Height = 32
        BorderStyle = bsNone
        ShowCaption = False
        TabOrder = 3
        object AcceptButton: TButton
          Align = alLeft
          Left = 0
          Top = 0
          Width = 110
          Height = 32
          Caption = 'Accept'
          TabOrder = 0
          Enabled = False
          OnClick = AcceptButtonClick
        end
        object SkipButton: TButton
          Align = alLeft
          AlignWithMargins = True
          Margins.Left = 8
          Margins.Top = 0
          Margins.Right = 0
          Margins.Bottom = 0
          Left = 118
          Top = 0
          Width = 110
          Height = 32
          Caption = 'Skip'
          TabOrder = 1
          Enabled = False
          OnClick = SkipButtonClick
        end
      end
      object UndoButton: TButton
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 8
        Margins.Right = 0
        Margins.Bottom = 0
        Left = 0
        Top = 216
        Width = 228
        Height = 32
        Caption = 'Undo'
        TabOrder = 4
        Enabled = False
        OnClick = UndoButtonClick
      end
      object AskNote: TLabel
        Align = alBottom
        Left = 0
        Top = 444
        Width = 228
        Height = 48
        Caption = 'The chart computes every figure from its data: no AI service, key or model is needed.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        WordWrap = True
      end
      object AnswerLabel: TLabel
        Align = alTop
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 12
        Margins.Right = 0
        Margins.Bottom = 0
        Left = 0
        Top = 260
        Width = 228
        Height = 60
        Caption = 'Pick a chart, then let it explain its trend or suggest the chart type that fits its data.'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'Segoe UI'
        Font.Style = []
        ParentFont = False
        WordWrap = True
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
    Left = 292
    Top = 72
    Width = 892
    Height = 632
    BorderStyle = bsNone
    ShowCaption = False
    TabOrder = 2
    object SideColumn: TPanel
      Align = alRight
      AlignWithMargins = True
      Margins.Left = 16
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 0
      Left = 552
      Top = 0
      Width = 340
      Height = 632
      BorderStyle = bsNone
      ShowCaption = False
      TabOrder = 0
      object OrdersChart: TTMSFNCChart
        Align = alTop
        Left = 0
        Top = 0
        Width = 340
        Height = 300
        TabOrder = 0
        Look = lkModern
        InteractionOptions.ShowTooltips = True
        InteractionOptions.AllowKeyboardNavigation = True
        Legend.Interactive = True
        Title.TextHorizontalAlignment = gtaLeading
        Legend.Beside = True
        Title.Line = False
        YAxis.Line = False
        Legend.Wrap = True
        Title.Text = 'Orders per quarter'
        Title.Subtitle = '2025 and 2026'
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
            LegendText = '2025'
            Labels.Format = '%.0n'
            Mode = smStatistical
            YValues.NiceBounds = True
            YValues.Decimals = -2
            YValues.CompactNumbers = True
            YGrid.Visible = True
            YValues.MajorUnitTickMarkColor = -1
            Points = <
              item
                XValue = 0.000000000000000000
                XValueText = 'Q1'
                YValue = 5480.000000000000000000
              end
              item
                XValue = 1.000000000000000000
                XValueText = 'Q2'
                YValue = 5920.000000000000000000
              end
              item
                XValue = 2.000000000000000000
                XValueText = 'Q3'
                YValue = 6110.000000000000000000
              end
              item
                XValue = 3.000000000000000000
                XValueText = 'Q4'
                YValue = 7240.000000000000000000
              end>
          end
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
            LegendText = '2026'
            Labels.Format = '%.0n'
            Mode = smStatistical
            YValues.NiceBounds = True
            YValues.Decimals = -2
            YValues.CompactNumbers = True
            XValues.Positions = []
            YValues.Positions = []
            YValues.MajorUnitTickMarkColor = -1
            Points = <
              item
                XValue = 0.000000000000000000
                XValueText = 'Q1'
                YValue = 6020.000000000000000000
              end
              item
                XValue = 1.000000000000000000
                XValueText = 'Q2'
                YValue = 6650.000000000000000000
              end
              item
                XValue = 2.000000000000000000
                XValueText = 'Q3'
                YValue = 6890.000000000000000000
              end
              item
                XValue = 3.000000000000000000
                XValueText = 'Q4'
                YValue = 8130.000000000000000000
              end>
          end>
      end
      object ChannelChart: TTMSFNCChart
        Align = alClient
        AlignWithMargins = True
        Margins.Left = 0
        Margins.Top = 16
        Margins.Right = 0
        Margins.Bottom = 0
        Left = 0
        Top = 316
        Width = 340
        Height = 316
        TabOrder = 1
        Look = lkModern
        InteractionOptions.ShowTooltips = True
        InteractionOptions.AllowKeyboardNavigation = True
        Legend.Visible = False
        Title.TextHorizontalAlignment = gtaLeading
        Title.Line = False
        YAxis.Line = False
        Legend.Beside = True
        Legend.Wrap = True
        Title.Text = 'Revenue by channel'
        Title.Subtitle = 'Thousand EUR, 2026'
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
            ChartType = ctPie
            LegendText = 'Revenue'
            Labels.Format = #8364' %.0fk'
            Legend.Visible = True
            Legend.Position = lpCenterRight
            Pie.AutoSize = False
            Pie.Size = 180.000000000000000000
            Pie.InnerSize = 115.200000000000002842
            Pie.Position = ppCenterLeft
            Pie.Margins.Left = 24
            YValues.MajorUnitTickMarkColor = -1
            Points = <
              item
                LegendText = 'Web shop'
                YValue = 3218.000000000000000000
              end
              item
                LegendText = 'Resellers'
                YValue = 1992.000000000000000000
              end
              item
                LegendText = 'Direct sales'
                YValue = 1379.000000000000000000
              end
              item
                LegendText = 'Marketplaces'
                YValue = 1073.000000000000000000
              end>
          end>
      end
    end
    object RevenueChart: TTMSFNCChart
      Align = alClient
      Left = 0
      Top = 0
      Width = 536
      Height = 632
      TabOrder = 1
      Look = lkModern
      InteractionOptions.ShowTooltips = True
      InteractionOptions.AllowKeyboardNavigation = True
      Legend.Interactive = True
      Title.TextHorizontalAlignment = gtaLeading
      Legend.Beside = True
      Title.Line = False
      YAxis.Line = False
      Legend.Wrap = True
      Title.Text = 'Revenue per month'
      Title.Subtitle = 'Thousand EUR, three regions, 2026'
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
          ChartType = ctArea
          LegendText = 'North'
          Labels.Format = #8364' %.0fk'
          Mode = smStatistical
          YValues.NiceBounds = True
          YValues.Decimals = -2
          Stroke.Width = 2
          YGrid.Visible = True
          YValues.MajorUnitTickMarkColor = -1
          Smoothing = clsSpline
          Points = <
            item
              XValue = 0.000000000000000000
              XValueText = 'Jan'
              YValue = 212.000000000000000000
            end
            item
              XValue = 1.000000000000000000
              XValueText = 'Feb'
              YValue = 226.000000000000000000
            end
            item
              XValue = 2.000000000000000000
              XValueText = 'Mar'
              YValue = 241.000000000000000000
            end
            item
              XValue = 3.000000000000000000
              XValueText = 'Apr'
              YValue = 255.000000000000000000
            end
            item
              XValue = 4.000000000000000000
              XValueText = 'May'
              YValue = 270.000000000000000000
            end
            item
              XValue = 5.000000000000000000
              XValueText = 'Jun'
              YValue = 289.000000000000000000
            end
            item
              XValue = 6.000000000000000000
              XValueText = 'Jul'
              YValue = 301.000000000000000000
            end
            item
              XValue = 7.000000000000000000
              XValueText = 'Aug'
              YValue = 283.000000000000000000
            end
            item
              XValue = 8.000000000000000000
              XValueText = 'Sep'
              YValue = 318.000000000000000000
            end
            item
              XValue = 9.000000000000000000
              XValueText = 'Oct'
              YValue = 334.000000000000000000
            end
            item
              XValue = 10.000000000000000000
              XValueText = 'Nov'
              YValue = 352.000000000000000000
            end
            item
              XValue = 11.000000000000000000
              XValueText = 'Dec'
              YValue = 371.000000000000000000
            end>
        end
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
          ChartType = ctLine
          LegendText = 'South'
          Labels.Format = #8364' %.0fk'
          Mode = smStatistical
          YValues.NiceBounds = True
          YValues.Decimals = -2
          Stroke.Width = 2
          XValues.Positions = []
          YValues.Positions = []
          YValues.MajorUnitTickMarkColor = -1
          Smoothing = clsSpline
          Points = <
            item
              XValue = 0.000000000000000000
              XValueText = 'Jan'
              YValue = 168.000000000000000000
            end
            item
              XValue = 1.000000000000000000
              XValueText = 'Feb'
              YValue = 172.000000000000000000
            end
            item
              XValue = 2.000000000000000000
              XValueText = 'Mar'
              YValue = 181.000000000000000000
            end
            item
              XValue = 3.000000000000000000
              XValueText = 'Apr'
              YValue = 178.000000000000000000
            end
            item
              XValue = 4.000000000000000000
              XValueText = 'May'
              YValue = 192.000000000000000000
            end
            item
              XValue = 5.000000000000000000
              XValueText = 'Jun'
              YValue = 204.000000000000000000
            end
            item
              XValue = 6.000000000000000000
              XValueText = 'Jul'
              YValue = 212.000000000000000000
            end
            item
              XValue = 7.000000000000000000
              XValueText = 'Aug'
              YValue = 199.000000000000000000
            end
            item
              XValue = 8.000000000000000000
              XValueText = 'Sep'
              YValue = 221.000000000000000000
            end
            item
              XValue = 9.000000000000000000
              XValueText = 'Oct'
              YValue = 229.000000000000000000
            end
            item
              XValue = 10.000000000000000000
              XValueText = 'Nov'
              YValue = 240.000000000000000000
            end
            item
              XValue = 11.000000000000000000
              XValueText = 'Dec'
              YValue = 246.000000000000000000
            end>
        end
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
          ChartType = ctLine
          LegendText = 'West'
          Labels.Format = #8364' %.0fk'
          Mode = smStatistical
          YValues.NiceBounds = True
          YValues.Decimals = -2
          Stroke.Width = 2
          XValues.Positions = []
          YValues.Positions = []
          YValues.MajorUnitTickMarkColor = -1
          Smoothing = clsSpline
          Points = <
            item
              XValue = 0.000000000000000000
              XValueText = 'Jan'
              YValue = 121.000000000000000000
            end
            item
              XValue = 1.000000000000000000
              XValueText = 'Feb'
              YValue = 128.000000000000000000
            end
            item
              XValue = 2.000000000000000000
              XValueText = 'Mar'
              YValue = 125.000000000000000000
            end
            item
              XValue = 3.000000000000000000
              XValueText = 'Apr'
              YValue = 134.000000000000000000
            end
            item
              XValue = 4.000000000000000000
              XValueText = 'May'
              YValue = 140.000000000000000000
            end
            item
              XValue = 5.000000000000000000
              XValueText = 'Jun'
              YValue = 146.000000000000000000
            end
            item
              XValue = 6.000000000000000000
              XValueText = 'Jul'
              YValue = 153.000000000000000000
            end
            item
              XValue = 7.000000000000000000
              XValueText = 'Aug'
              YValue = 149.000000000000000000
            end
            item
              XValue = 8.000000000000000000
              XValueText = 'Sep'
              YValue = 158.000000000000000000
            end
            item
              XValue = 9.000000000000000000
              XValueText = 'Oct'
              YValue = 164.000000000000000000
            end
            item
              XValue = 10.000000000000000000
              XValueText = 'Nov'
              YValue = 171.000000000000000000
            end
            item
              XValue = 11.000000000000000000
              XValueText = 'Dec'
              YValue = 179.000000000000000000
            end>
        end>
    end
  end
  object ThemeManager: TTMSFNCThemeManager
    Theme = 'Fluent Light'
  end
end
