unit UDemo;

{ TMS FNC Chart - Dataset

  The chart reads a dataset in one of two ways: through its DataSource and the fields of its DataOptions, one series
  per value of a field, or through a TTMSFNCChartDatabaseAdapter that names the field of every series. A changed row
  shows in the chart at once. }

interface

uses
  {$IFDEF VCL}
  System.SysUtils, System.Types, System.Classes, Vcl.Controls, Vcl.Forms, Vcl.Graphics, Vcl.StdCtrls, Vcl.ExtCtrls,
  Data.DB, Datasnap.DBClient, MidasLib,
  VCL.TMSFNCTypes, VCL.TMSFNCGraphicsTypes, VCL.TMSFNCCustomControl, VCL.TMSFNCCustomComponent, VCL.TMSFNCTheme,
  VCL.TMSFNCChart, VCL.TMSFNCChartDatabaseAdapter, UChartDemoChrome;
  {$ENDIF}

  {$IFDEF FMX}
  System.SysUtils, System.Types, System.UITypes, System.Classes, FMX.Types, FMX.Controls, FMX.Forms, FMX.Graphics,
  FMX.Objects, FMX.Layouts, FMX.StdCtrls, FMX.ListBox, FMX.Controls.Presentation, Data.DB, Datasnap.DBClient,
  {$IFDEF MSWINDOWS}MidasLib,{$ENDIF} // iOS and Android link midas statically; macOS deploys libmidas.dylib
  FMX.TMSFNCTypes, FMX.TMSFNCGraphicsTypes, FMX.TMSFNCCustomControl, FMX.TMSFNCCustomComponent, FMX.TMSFNCTheme,
  FMX.TMSFNCChart, FMX.TMSFNCChartDatabaseAdapter, UChartDemoChrome;
  {$ENDIF}

  {$IFDEF WEBLIB}
  SysUtils, Types, Classes, WEBLib.Graphics, WEBLib.Controls, WEBLib.Forms, WEBLib.StdCtrls, WEBLib.ExtCtrls, DB,
  WEBLib.CDS,
  WEBLib.TMSFNCTypes, WEBLib.TMSFNCGraphicsTypes, WEBLib.TMSFNCCustomControl, WEBLib.TMSFNCCustomComponent,
  WEBLib.TMSFNCLooks, WEBLib.TMSFNCTheme, WEBLib.TMSFNCChart, WEBLib.TMSFNCChartDatabaseAdapter, UChartDemoChrome;
  {$ENDIF}

type
  TForm1 = class(TForm)
    Header: TDemoBox;
    ThemeCombo: TComboBox;
    HeaderText: TDemoBox;
    TitleLabel: TLabel;
    DescriptionLabel: TLabel;
    Options: TDemoCard;
    BoundCaption: TLabel;
    BoundCombo: TComboBox;
    FieldsCaption: TLabel;
    CategoryLabel: TLabel;
    CategoryCombo: TComboBox;
    ValueLabel: TLabel;
    ValueCombo: TComboBox;
    TableCaption: TLabel;
    RowList: TListBox;
    RowButtons: TDemoBox;
    LowerButton: TButton;
    HigherButton: TButton;
    Content: TDemoBox;
    CodeCard: TDemoCard;
    CodeCaption: TLabel;
    CodeText: TDemoCode;
    Chart: TTMSFNCChart;
    Orders: TClientDataSet;
    OrdersSource: TDataSource;
    Adapter: TTMSFNCChartDatabaseAdapter;
    ThemeManager: TTMSFNCThemeManager;
    procedure FormCreate(Sender: TObject);
    procedure OrdersFilterRecord(DataSet: TDataSet; var Accept: Boolean);
    procedure SettingChange(Sender: TObject);
    procedure LowerButtonClick(Sender: TObject);
    procedure HigherButtonClick(Sender: TObject);
    procedure ThemeComboChange(Sender: TObject);
  private
    procedure FillOrders;
    procedure Bind;
    procedure ShowBars;
    procedure BindDataSource;
    procedure BindAdapter;
    procedure ShowRows;
    procedure ChangeRow(AStep: Integer);
  end;

var
  Form1: TForm1;

implementation

{$IFDEF FMX}
{$R *.fmx}
{$ELSE}
{$R *.dfm}
{$ENDIF}

const
  CMonths: array[0..5] of string = ('Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun');
  CRegions: array[0..2] of string = ('North', 'South', 'West');
  { the orders of every region per month }
  COnline: array[0..2] of array[0..5] of Integer = ((65, 59, 70, 75, 78, 85), (45, 43, 48, 53, 58, 65),
    (47, 50, 53, 57, 62, 65));
  CStore: array[0..2] of array[0..5] of Integer = ((77, 69, 81, 88, 92, 99), (73, 69, 77, 86, 94, 106),
    (39, 41, 44, 47, 50, 54));
  { a click on Lower or Higher }
  CStep = 10;

procedure TForm1.FormCreate(Sender: TObject);
begin
  FillOrders;
  ShowRows;
  Bind;
  StartDemo(Self, ThemeCombo);
end;

procedure TForm1.FillOrders;
var
  m, r: Integer;
begin
  Orders.FieldDefs.Add('Month', ftString, 3);
  Orders.FieldDefs.Add('Region', ftString, 10);
  Orders.FieldDefs.Add('Online', ftInteger);
  Orders.FieldDefs.Add('Store', ftInteger);
  Orders.CreateDataSet;
  {$IFDEF WEBLIB}
  Orders.Active := True; // CreateDataSet does not open a TMS WEB Core client dataset
  {$ENDIF}
  for m := 0 to High(CMonths) do
    for r := 0 to High(CRegions) do
    begin
      Orders.Append;
      Orders.FieldByName('Month').AsString := CMonths[m];
      Orders.FieldByName('Region').AsString := CRegions[r];
      Orders.FieldByName('Online').AsInteger := COnline[r][m];
      Orders.FieldByName('Store').AsInteger := CStore[r][m];
      Orders.Post;
    end;
end;

{ the chart on the dataset, in the chosen way }
procedure TForm1.Bind;
var
  byAdapter: Boolean;
begin
  byAdapter := BoundCombo.ItemIndex = 1;
  if byAdapter then
    BindAdapter
  else
    BindDataSource;
  ShowBars;
  CategoryCombo.Enabled := not byAdapter;
  ValueCombo.Enabled := not byAdapter;
end;

{ the series made from the data as bars per category, in the modern layout }
procedure TForm1.ShowBars;
var
  I: Integer;
begin
  Chart.BeginUpdate;
  try
    for I := 0 to Chart.Series.Count - 1 do
    begin
      Chart.Series[I].ChartType := ctBar;
      Chart.Series[I].Mode := smStatistical;
      Chart.Series[I].YValues.NiceBounds := True;
      Chart.Series[I].YValues.Decimals := -2;
    end;
  finally
    Chart.EndUpdate;
  end;
  Chart.ApplyModernLayout;
end;

{ a series per value of the series field: the regions over the months, or the months over the regions }
procedure TForm1.BindDataSource;
var
  category, value, split: string;
begin
  category := CategoryCombo.Items[CategoryCombo.ItemIndex];
  split := CategoryCombo.Items[1 - CategoryCombo.ItemIndex];
  value := ValueCombo.Items[ValueCombo.ItemIndex];
  Adapter.Active := False;
  Chart.Adapter := nil;
  Orders.Filtered := False;
  Chart.BeginUpdate;
  try
    Chart.DataOptions.CategoryField := category;
    Chart.DataOptions.ValueFields := value;
    Chart.DataOptions.SeriesField := split;
    Chart.DataSource := OrdersSource;
    Chart.Title.Subtitle := value;
  finally
    Chart.EndUpdate;
  end;
  SetCode(CodeText, 'Chart.DataSource := OrdersSource;' + sLineBreak +
    'Chart.DataOptions.CategoryField := ''' + category + ''';' + sLineBreak +
    'Chart.DataOptions.ValueFields := ''' + value + ''';' + sLineBreak +
    'Chart.DataOptions.SeriesField := ''' + split + ''';');
end;

{ a series per field: the rows of one region hold a point per month (OrdersFilterRecord) }
procedure TForm1.BindAdapter;
begin
  Chart.DataSource := nil;
  Orders.Filtered := True;
  Chart.Adapter := Adapter;
  // BindSeries adds to the series of an earlier choice
  Adapter.Source.Series.Clear;
  Adapter.BindSeries(['Online', 'Store'], '', 'Month');
  Adapter.Active := True;
  Chart.Title.Subtitle := CRegions[0];
  SetCode(CodeText, 'Chart.Adapter := Adapter;' + sLineBreak +
    'Adapter.BindSeries([''Online'', ''Store''], '''', ''Month'');' + sLineBreak +
    'Adapter.Active := True;');
end;

procedure TForm1.OrdersFilterRecord(DataSet: TDataSet; var Accept: Boolean);
begin
  Accept := DataSet.FieldByName('Region').AsString = CRegions[0];
end;

{ the rows of the dataset in the list; the chosen row stays chosen }
procedure TForm1.ShowRows;
var
  row: Integer;
begin
  row := RowList.ItemIndex;
  RowList.Items.BeginUpdate;
  Orders.DisableControls;
  try
    RowList.Items.Clear;
    Orders.First;
    while not Orders.Eof do
    begin
      RowList.Items.Add(Orders.FieldByName('Month').AsString + '  ' + Orders.FieldByName('Region').AsString + ':  ' +
        Orders.FieldByName('Online').AsString + ' online, ' + Orders.FieldByName('Store').AsString + ' store');
      Orders.Next;
    end;
  finally
    Orders.EnableControls;
    RowList.Items.EndUpdate;
  end;
  if (row < 0) or (row >= RowList.Items.Count) then
    row := 0;
  RowList.ItemIndex := row;
end;

{ the figure of the chosen row changes; the chart follows at the post }
procedure TForm1.ChangeRow(AStep: Integer);
var
  field: TField;
begin
  if RowList.ItemIndex < 0 then
    Exit;
  Orders.First;
  Orders.MoveBy(RowList.ItemIndex);
  field := Orders.FieldByName(ValueCombo.Items[ValueCombo.ItemIndex]);
  if field.AsInteger + AStep < 0 then
    Exit;
  Orders.Edit;
  field.AsInteger := field.AsInteger + AStep;
  Orders.Post;
  ShowRows;
end;

procedure TForm1.SettingChange(Sender: TObject);
begin
  Bind;
  ShowRows;
end;

procedure TForm1.LowerButtonClick(Sender: TObject);
begin
  ChangeRow(-CStep);
end;

procedure TForm1.HigherButtonClick(Sender: TObject);
begin
  ChangeRow(CStep);
end;

procedure TForm1.ThemeComboChange(Sender: TObject);
begin
  ApplyThemeChoice(ThemeCombo, ThemeManager);
end;

end.
