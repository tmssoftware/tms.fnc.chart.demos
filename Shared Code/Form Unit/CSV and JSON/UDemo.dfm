object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'TMS FNC Chart - CSV and JSON'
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
        Caption = 'CSV and JSON'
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
        Caption = 'Fill a chart from text or from an array.'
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
    object SourceCaption: TLabel
      Align = alTop
      Left = 16
      Top = 16
      Width = 216
      Height = 24
      Caption = 'Source'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -15
      Font.Name = 'Segoe UI Semibold'
      Font.Style = []
      ParentFont = False
      AutoSize = False
      Layout = tlCenter
    end
    object SourceCombo: TComboBox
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
        'CSV text'
        'JSON text'
        'Array of values')
      ItemIndex = 0
      TabOrder = 1
      OnChange = SourceComboChange
    end
    object SourceNote: TLabel
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 8
      Margins.Right = 0
      Margins.Bottom = 0
      Left = 16
      Top = 84
      Width = 216
      Height = 38
      Tag = 1
      Caption = 'Change the text and press Load.'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      WordWrap = True
    end
    object LoadButton: TButton
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 8
      Margins.Right = 0
      Margins.Bottom = 0
      Left = 16
      Top = 130
      Width = 216
      Height = 32
      Caption = 'Load'
      TabOrder = 3
      OnClick = LoadButtonClick
    end
    object ResultNote: TLabel
      Align = alTop
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 8
      Margins.Right = 0
      Margins.Bottom = 0
      Left = 16
      Top = 170
      Width = 216
      Height = 74
      Tag = 1
      Caption = ''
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
          'Chart.LoadFromCSVTextData(Text, [1, 2], -1, 0);')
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
      Height = 448
      TabOrder = 0
      BorderStyle = bsNone
      ShowCaption = False
      object SourceCard: TPanel
        Align = alLeft
        Left = 0
        Top = 0
        Width = 292
        Height = 448
        Padding.Left = 16
        Padding.Top = 16
        Padding.Right = 16
        Padding.Bottom = 16
        Tag = 1
        BorderStyle = bsNone
        ShowCaption = False
        TabOrder = 0
        object SourceTitle: TLabel
          Align = alTop
          Left = 16
          Top = 16
          Width = 260
          Height = 24
          Caption = 'Text'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clWindowText
          Font.Height = -15
          Font.Name = 'Segoe UI Semibold'
          Font.Style = []
          ParentFont = False
          AutoSize = False
          Layout = tlCenter
        end
        object SourceMemo: TMemo
          Align = alClient
          AlignWithMargins = True
          Margins.Left = 0
          Margins.Top = 4
          Margins.Right = 0
          Margins.Bottom = 0
          Left = 16
          Top = 42
          Width = 0
          Height = 390
          TabOrder = 1
          WordWrap = False
        end
      end
      object Chart: TTMSFNCChart
        Align = alClient
        AlignWithMargins = True
        Margins.Left = 12
        Margins.Top = 0
        Margins.Right = 0
        Margins.Bottom = 0
        Left = 304
        Top = 0
        Width = 444
        Height = 448
        TabOrder = 1
        Look = lkModern
        InteractionOptions.ShowTooltips = True
        InteractionOptions.AllowKeyboardNavigation = True
        Title.TextHorizontalAlignment = gtaLeading
        Title.Line = False
        YAxis.Line = False
        Legend.Beside = True
        Legend.Wrap = True
        Title.Text = 'Read from the text'
        DefaultLoadOptions.CSVFirstLine = cflFirstLineLabel
        OnJSONAddSeries = ChartJSONAddSeries
      end
    end
  end
  object ThemeManager: TTMSFNCThemeManager
    Theme = 'Fluent Light'
  end
end
