object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'TMS FNC Chart - Data and Import'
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
        Caption = 'Data and import'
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
        Caption = 'The same sales four ways: a dataset with field roles, CSV, JSON or arrays. Pick a source, then change the roles or a row.'
      end
    end
  end
  object Settings: TPanel
    AlignWithMargins = True
    Top = 72
    Width = 260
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
      object SourceCaption: TLabel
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
        Caption = 'Source'
      end
      object SourceCombo: TComboBox
        AlignWithMargins = True
        Top = 44
        Height = 28
        Margins.Left = 16
        Margins.Top = 0
        Margins.Right = 16
        Margins.Bottom = 8
        Align = alTop
        Items.Strings = (
          'Dataset with field roles'
          'CSV text'
          'JSON text'
          'Arrays')
        ItemIndex = 0
        OnChange = SourceComboChange
        Style = csDropDownList
      end
      object SourceNote: TLabel
        AlignWithMargins = True
        Top = 80
        Height = 58
        Margins.Left = 16
        Margins.Top = 0
        Margins.Right = 16
        Margins.Bottom = 4
        Align = alTop
        AutoSize = False
        WordWrap = True
        Caption = ''
      end
      object RolesCaption: TLabel
        AlignWithMargins = True
        Top = 142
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
        Caption = 'Field roles'
      end
      object SeriesFieldLabel: TLabel
        AlignWithMargins = True
        Top = 190
        Height = 20
        Margins.Left = 16
        Margins.Top = 0
        Margins.Right = 16
        Margins.Bottom = 4
        Align = alTop
        AutoSize = False
        Layout = tlCenter
        Caption = 'One series per'
      end
      object SeriesFieldCombo: TComboBox
        AlignWithMargins = True
        Top = 214
        Height = 28
        Margins.Left = 16
        Margins.Top = 0
        Margins.Right = 16
        Margins.Bottom = 8
        Align = alTop
        Items.Strings = (
          'Region'
          'Channel')
        ItemIndex = 0
        OnChange = RolesChange
        Style = csDropDownList
      end
      object RevenueRow: TPanel
        AlignWithMargins = True
        Top = 250
        Height = 28
        Margins.Left = 16
        Margins.Top = 0
        Margins.Right = 16
        Margins.Bottom = 0
        Align = alTop
        BorderStyle = bsNone
        ShowCaption = False
        object RevenueCheck: TCheckBox
          Top = 0
          Width = 24
          Align = alLeft
          Checked = True
          OnClick = RolesChange
        end
        object RevenueLabel: TLabel
          Top = 0
          Align = alClient
          AutoSize = False
          Layout = tlCenter
          OnClick = CheckLabelClick
          Caption = 'Revenue'
        end
      end
      object CostRow: TPanel
        AlignWithMargins = True
        Top = 278
        Height = 28
        Margins.Left = 16
        Margins.Top = 0
        Margins.Right = 16
        Margins.Bottom = 0
        Align = alTop
        BorderStyle = bsNone
        ShowCaption = False
        object CostCheck: TCheckBox
          Top = 0
          Width = 24
          Align = alLeft
          OnClick = RolesChange
        end
        object CostLabel: TLabel
          Top = 0
          Align = alClient
          AutoSize = False
          Layout = tlCenter
          OnClick = CheckLabelClick
          Caption = 'Cost'
        end
      end
      object ChangeRowButton: TButton
        AlignWithMargins = True
        Top = 306
        Height = 32
        Margins.Left = 16
        Margins.Top = 8
        Margins.Right = 16
        Margins.Bottom = 0
        Align = alTop
        OnClick = ChangeRowButtonClick
        Caption = 'Change a random row'
      end
      object KindCaption: TLabel
        AlignWithMargins = True
        Top = 346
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
        Caption = 'Show as'
      end
      object KindCombo: TComboBox
        AlignWithMargins = True
        Top = 394
        Height = 28
        Margins.Left = 16
        Margins.Top = 0
        Margins.Right = 16
        Margins.Bottom = 16
        Align = alTop
        Items.Strings = (
          'Bars'
          'Stacked bars'
          'Lines')
        ItemIndex = 0
        OnChange = KindComboChange
        Style = csDropDownList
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
    object DataMemo: TMemo
      AlignWithMargins = True
      Top = 0
      Height = 170
      Margins.Left = 0
      Margins.Top = 16
      Margins.Right = 0
      Margins.Bottom = 0
      Align = alBottom
      ReadOnly = True
      WordWrap = False
    end
    object Chart: TTMSFNCChart
      Top = 186
      Align = alClient
      DataSource = OrdersSource
      Look = lkModern
      DataOptions.CategoryField = 'Month'
      DataOptions.ValueFields = 'Revenue'
      DataOptions.SeriesField = 'Region'
      DefaultLoadOptions.CSVFirstLine = cflFirstLineLabel
      InteractionOptions.ShowTooltips = True
      InteractionOptions.AllowKeyboardNavigation = True
      Legend.Interactive = True
      Legend.Beside = True
      Legend.Wrap = True
      Title.TextHorizontalAlignment = gtaLeading
      Title.Line = False
      YAxis.Line = False
      Title.Text = 'Revenue per month'
      Title.Subtitle = 'Thousands'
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
          ChartType = ctBar
          LegendText = 'Revenue'
          Mode = smStatistical
          YValues.NiceBounds = True
          YValues.Decimals = -2
          YGrid.Visible = True
          YValues.MajorUnitTickMarkColor = -1
        end>
      OnJSONAddSeries = ChartJSONAddSeries
    end
  end
  object ThemeManager: TTMSFNCThemeManager
    Theme = 'Fluent Light'
    Left = 1100
    Top = 660
  end
  object Orders: TClientDataSet
    Left = 1052
    Top = 660
  end
  object OrdersSource: TDataSource
    DataSet = Orders
    Left = 1004
    Top = 660
  end
end
