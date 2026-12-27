program TMSWeb_FNCTrendLines;

uses
  WEBLib.Forms,
  UChartDemoChrome in '..\..\..\Shared Code\Chrome\UChartDemoChrome.pas',
  UDemo in '..\..\..\Shared Code\Form Unit\Lines and axes\Trend Lines\UDemo.pas' {Form1: TWebForm} {*.html};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
