object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'TMS FNC Chart - Chart Gallery'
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
        Caption = 'Chart Gallery'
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
        Caption = 'Every chart type with sample data that suits it: pick a type, point at a value, or edit the chart.'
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
    object TypeCaption: TLabel
      Align = alTop
      Left = 16
      Top = 16
      Width = 228
      Height = 24
      Caption = 'Chart type'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -17
      Font.Name = 'Segoe UI Semibold'
      Font.Style = []
      ParentFont = False
      Layout = tlCenter
    end
    object EditorButton: TButton
      Align = alBottom
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 12
      Margins.Right = 0
      Margins.Bottom = 0
      Left = 16
      Top = 584
      Width = 228
      Height = 32
      Caption = 'Edit the chart...'
      TabOrder = 0
      OnClick = EditorButtonClick
    end
    object NoteLabel: TLabel
      Align = alBottom
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 4
      Margins.Right = 0
      Margins.Bottom = 0
      Left = 16
      Top = 460
      Width = 228
      Height = 112
      Caption = 'Pick a chart type in the list.'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -13
      Font.Name = 'Segoe UI'
      Font.Style = []
      ParentFont = False
      WordWrap = True
    end
    object NoteCaption: TLabel
      Align = alBottom
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 16
      Margins.Right = 0
      Margins.Bottom = 0
      Left = 16
      Top = 432
      Width = 228
      Height = 24
      Caption = 'About this type'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -17
      Font.Name = 'Segoe UI Semibold'
      Font.Style = []
      ParentFont = False
      Layout = tlCenter
    end
    object TypeList: TListBox
      Align = alClient
      AlignWithMargins = True
      Margins.Left = 0
      Margins.Top = 8
      Margins.Right = 0
      Margins.Bottom = 0
      Left = 16
      Top = 48
      Width = 228
      Height = 368
      TabOrder = 1
      OnClick = TypeListChange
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
    object GalleryChart: TTMSFNCChart
      Align = alClient
      Left = 0
      Top = 0
      Width = 892
      Height = 632
      TabOrder = 0
      Look = lkModern
      InteractionOptions.ShowTooltips = True
      InteractionOptions.AllowKeyboardNavigation = True
      Legend.Interactive = True
      Legend.Beside = True
      Title.TextHorizontalAlignment = gtaLeading
      SeriesMargins.Right = 20
      Title.Line = False
      YAxis.Line = False
      Legend.Wrap = True
    end
  end
  object EditorDialog: TTMSFNCChartEditorDialog
    Chart = GalleryChart
  end
  object ThemeManager: TTMSFNCThemeManager
    Theme = 'Fluent Light'
  end
end
