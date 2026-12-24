object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'TMS FNC Chart - Export and Appearance'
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
        Caption = 'Export and appearance'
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
        Caption = 'Save or copy the charts, and change the legend, titles, labels and look on the left. Files go to a temporary folder.'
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
      object ExportCaption: TLabel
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
        Caption = 'Export'
      end
      object ExportWindowButton: TButton
        AlignWithMargins = True
        Top = 44
        Height = 32
        Margins.Left = 16
        Margins.Top = 0
        Margins.Right = 16
        Margins.Bottom = 0
        Align = alTop
        OnClick = ExportWindowButtonClick
        Caption = 'Export window...'
      end
      object PNGButton: TButton
        AlignWithMargins = True
        Top = 76
        Height = 32
        Margins.Left = 16
        Margins.Top = 8
        Margins.Right = 16
        Margins.Bottom = 0
        Align = alTop
        OnClick = PNGButtonClick
        Caption = 'Save as PNG, 800 x 450, 2x sharp'
      end
      object SVGButton: TButton
        AlignWithMargins = True
        Top = 116
        Height = 32
        Margins.Left = 16
        Margins.Top = 8
        Margins.Right = 16
        Margins.Bottom = 0
        Align = alTop
        OnClick = SVGButtonClick
        Caption = 'Save as SVG'
      end
      object CopyButton: TButton
        AlignWithMargins = True
        Top = 156
        Height = 32
        Margins.Left = 16
        Margins.Top = 8
        Margins.Right = 16
        Margins.Bottom = 0
        Align = alTop
        OnClick = CopyButtonClick
        Caption = 'Copy to the clipboard'
      end
      object ExportNote: TLabel
        AlignWithMargins = True
        Top = 196
        Height = 58
        Margins.Left = 16
        Margins.Top = 8
        Margins.Right = 16
        Margins.Bottom = 4
        Align = alTop
        AutoSize = False
        WordWrap = True
        Caption = ''
      end
      object LegendCaption: TLabel
        AlignWithMargins = True
        Top = 258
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
        Caption = 'Legend'
      end
      object LegendCombo: TComboBox
        AlignWithMargins = True
        Top = 306
        Height = 28
        Margins.Left = 16
        Margins.Top = 0
        Margins.Right = 16
        Margins.Bottom = 8
        Align = alTop
        Items.Strings = (
          'Legend at the top'
          'Legend at the right'
          'Legend at the bottom'
          'Legend at the left'
          'Legend in the plot')
        ItemIndex = 0
        OnChange = SettingChange
        Style = csDropDownList
      end
      object BesideRow: TPanel
        AlignWithMargins = True
        Top = 342
        Height = 28
        Margins.Left = 16
        Margins.Top = 0
        Margins.Right = 16
        Margins.Bottom = 0
        Align = alTop
        BorderStyle = bsNone
        ShowCaption = False
        object BesideCheck: TCheckBox
          Top = 0
          Width = 24
          Align = alLeft
          Checked = True
          OnClick = SettingChange
        end
        object BesideLabel: TLabel
          Top = 0
          Align = alClient
          AutoSize = False
          Layout = tlCenter
          OnClick = CheckLabelClick
          Caption = 'Own room beside the plot'
        end
      end
      object WrapRow: TPanel
        AlignWithMargins = True
        Top = 370
        Height = 28
        Margins.Left = 16
        Margins.Top = 0
        Margins.Right = 16
        Margins.Bottom = 0
        Align = alTop
        BorderStyle = bsNone
        ShowCaption = False
        object WrapCheck: TCheckBox
          Top = 0
          Width = 24
          Align = alLeft
          Checked = True
          OnClick = SettingChange
        end
        object WrapLabel: TLabel
          Top = 0
          Align = alClient
          AutoSize = False
          Layout = tlCenter
          OnClick = CheckLabelClick
          Caption = 'Items in rows'
        end
      end
      object PagingRow: TPanel
        AlignWithMargins = True
        Top = 398
        Height = 28
        Margins.Left = 16
        Margins.Top = 0
        Margins.Right = 16
        Margins.Bottom = 0
        Align = alTop
        BorderStyle = bsNone
        ShowCaption = False
        object PagingCheck: TCheckBox
          Top = 0
          Width = 24
          Align = alLeft
          OnClick = SettingChange
        end
        object PagingLabel: TLabel
          Top = 0
          Align = alClient
          AutoSize = False
          Layout = tlCenter
          OnClick = CheckLabelClick
          Caption = 'Pages when full'
        end
      end
      object TitlesCaption: TLabel
        AlignWithMargins = True
        Top = 426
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
        Caption = 'Titles'
      end
      object TitleWrapRow: TPanel
        AlignWithMargins = True
        Top = 474
        Height = 28
        Margins.Left = 16
        Margins.Top = 0
        Margins.Right = 16
        Margins.Bottom = 0
        Align = alTop
        BorderStyle = bsNone
        ShowCaption = False
        object TitleWrapCheck: TCheckBox
          Top = 0
          Width = 24
          Align = alLeft
          Checked = True
          OnClick = SettingChange
        end
        object TitleWrapLabel: TLabel
          Top = 0
          Align = alClient
          AutoSize = False
          Layout = tlCenter
          OnClick = CheckLabelClick
          Caption = 'Wrap a long title'
        end
      end
      object SubtitleRow: TPanel
        AlignWithMargins = True
        Top = 502
        Height = 28
        Margins.Left = 16
        Margins.Top = 0
        Margins.Right = 16
        Margins.Bottom = 0
        Align = alTop
        BorderStyle = bsNone
        ShowCaption = False
        object SubtitleCheck: TCheckBox
          Top = 0
          Width = 24
          Align = alLeft
          Checked = True
          OnClick = SettingChange
        end
        object SubtitleLabel: TLabel
          Top = 0
          Align = alClient
          AutoSize = False
          Layout = tlCenter
          OnClick = CheckLabelClick
          Caption = 'Subtitle'
        end
      end
      object LabelsCaption: TLabel
        AlignWithMargins = True
        Top = 530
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
        Caption = 'Labels'
      end
      object OverlapCombo: TComboBox
        AlignWithMargins = True
        Top = 578
        Height = 28
        Margins.Left = 16
        Margins.Top = 0
        Margins.Right = 16
        Margins.Bottom = 4
        Align = alTop
        Items.Strings = (
          'Labels: show all'
          'Labels: move apart'
          'Labels: hide covered ones')
        ItemIndex = 1
        OnChange = SettingChange
        Style = csDropDownList
      end
      object OutsideRow: TPanel
        AlignWithMargins = True
        Top = 610
        Height = 28
        Margins.Left = 16
        Margins.Top = 0
        Margins.Right = 16
        Margins.Bottom = 0
        Align = alTop
        BorderStyle = bsNone
        ShowCaption = False
        object OutsideCheck: TCheckBox
          Top = 0
          Width = 24
          Align = alLeft
          Checked = True
          OnClick = SettingChange
        end
        object OutsideLabel: TLabel
          Top = 0
          Align = alClient
          AutoSize = False
          Layout = tlCenter
          OnClick = CheckLabelClick
          Caption = 'Pie labels outside'
        end
      end
      object PercentRow: TPanel
        AlignWithMargins = True
        Top = 638
        Height = 28
        Margins.Left = 16
        Margins.Top = 0
        Margins.Right = 16
        Margins.Bottom = 0
        Align = alTop
        BorderStyle = bsNone
        ShowCaption = False
        object PercentCheck: TCheckBox
          Top = 0
          Width = 24
          Align = alLeft
          Checked = True
          OnClick = SettingChange
        end
        object PercentLabel: TLabel
          Top = 0
          Align = alClient
          AutoSize = False
          Layout = tlCenter
          OnClick = CheckLabelClick
          Caption = 'Pie percentages'
        end
      end
      object LookCaption: TLabel
        AlignWithMargins = True
        Top = 666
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
        Caption = 'Look'
      end
      object NotesRow: TPanel
        AlignWithMargins = True
        Top = 714
        Height = 28
        Margins.Left = 16
        Margins.Top = 0
        Margins.Right = 16
        Margins.Bottom = 0
        Align = alTop
        BorderStyle = bsNone
        ShowCaption = False
        object NotesCheck: TCheckBox
          Top = 0
          Width = 24
          Align = alLeft
          Checked = True
          OnClick = SettingChange
        end
        object NotesLabel: TLabel
          Top = 0
          Align = alClient
          AutoSize = False
          Layout = tlCenter
          OnClick = CheckLabelClick
          Caption = 'Notes on points'
        end
      end
      object ThreeDRow: TPanel
        AlignWithMargins = True
        Top = 742
        Height = 28
        Margins.Left = 16
        Margins.Top = 0
        Margins.Right = 16
        Margins.Bottom = 0
        Align = alTop
        BorderStyle = bsNone
        ShowCaption = False
        object ThreeDCheck: TCheckBox
          Top = 0
          Width = 24
          Align = alLeft
          OnClick = SettingChange
        end
        object ThreeDLabel: TLabel
          Top = 0
          Align = alClient
          AutoSize = False
          Layout = tlCenter
          OnClick = CheckLabelClick
          Caption = '3D'
        end
      end
      object DataRow: TPanel
        AlignWithMargins = True
        Top = 770
        Height = 28
        Margins.Left = 16
        Margins.Top = 0
        Margins.Right = 16
        Margins.Bottom = 0
        Align = alTop
        BorderStyle = bsNone
        ShowCaption = False
        object DataCheck: TCheckBox
          Top = 0
          Width = 24
          Align = alLeft
          Checked = True
          OnClick = DataCheckChange
        end
        object DataLabel: TLabel
          Top = 0
          Align = alClient
          AutoSize = False
          Layout = tlCenter
          OnClick = CheckLabelClick
          Caption = 'Data loaded'
        end
      end
      object PlayButton: TButton
        AlignWithMargins = True
        Top = 798
        Height = 32
        Margins.Left = 16
        Margins.Top = 8
        Margins.Right = 16
        Margins.Bottom = 16
        Align = alTop
        OnClick = PlayButtonClick
        Caption = 'Play the animation'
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
    object ChannelChart: TTMSFNCChart
      AlignWithMargins = True
      Top = 0
      Width = 340
      Margins.Left = 16
      Margins.Top = 0
      Margins.Right = 0
      Margins.Bottom = 0
      Align = alRight
      Look = lkModern
      Legend.Visible = False
      NoDataText = 'No sales loaded'
      Title.TextHorizontalAlignment = gtaLeading
      Title.Line = False
      YAxis.Line = False
      Legend.Beside = True
      Legend.Wrap = True
      Title.Text = 'Revenue by channel'
      Title.WordWrap = True
      Title.Subtitle = 'Thousands'
      InteractionOptions.ShowTooltips = True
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
          ChartType = ctPie
          LegendText = 'Channels'
          Legend.Visible = True
          Legend.Position = lpBottomCenter
          Labels.Format = '%.0f'
          Labels.Visible = True
          Labels.PiePosition = lpOutside
          Labels.PiePercentage = True
          Pie.InnerSize = 85
          YValues.MajorUnitTickMarkColor = -1
        end>
    end
    object RevenueChart: TTMSFNCChart
      Top = 0
      Align = alClient
      Look = lkModern
      Legend.Position = lpTopCenter
      Legend.Beside = True
      Legend.Wrap = True
      NoDataText = 'No sales loaded'
      Title.TextHorizontalAlignment = gtaLeading
      Title.Line = False
      YAxis.Line = False
      Title.Text = 'Revenue per month of the North, South and West regions, January to December'
      Title.WordWrap = True
      Title.Subtitle = 'Thousands'
      InteractionOptions.ShowTooltips = True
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
          AutoXRange = arCommon
          AutoYRange = arCommonZeroBased
          ChartType = ctLine
          LegendText = 'North'
          Labels.Format = '%.0f'
          Labels.Visible = True
          Labels.Overlap = cloMove
          Mode = smStatistical
          Stroke.Width = 2
          YValues.NiceBounds = True
          YValues.Decimals = -2
          YGrid.Visible = True
          YValues.MajorUnitTickMarkColor = -1
          Smoothing = clsSpline
        end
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
          AutoXRange = arCommon
          AutoYRange = arCommonZeroBased
          ChartType = ctLine
          LegendText = 'South'
          Labels.Format = '%.0f'
          Labels.Visible = True
          Labels.Overlap = cloMove
          Mode = smStatistical
          Stroke.Width = 2
          YValues.NiceBounds = True
          YValues.Decimals = -2
          XValues.Positions = []
          YValues.Positions = []
          YValues.MajorUnitTickMarkColor = -1
          Smoothing = clsSpline
        end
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
          AutoXRange = arCommon
          AutoYRange = arCommonZeroBased
          ChartType = ctLine
          LegendText = 'West'
          Labels.Format = '%.0f'
          Labels.Visible = True
          Labels.Overlap = cloMove
          Mode = smStatistical
          Stroke.Width = 2
          YValues.NiceBounds = True
          YValues.Decimals = -2
          XValues.Positions = []
          YValues.Positions = []
          YValues.MajorUnitTickMarkColor = -1
          Smoothing = clsSpline
        end>
    end
  end
  object ThemeManager: TTMSFNCThemeManager
    Theme = 'Fluent Light'
    Left = 1100
    Top = 660
  end
end
