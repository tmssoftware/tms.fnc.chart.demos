program Demo;

uses
  System.StartUpCopy,
  FMX.Forms,
  UChartDemoChrome in '..\..\..\Shared Code\Chrome\UChartDemoChrome.pas',
  UDemo in '..\..\..\Shared Code\Form Unit\Output and customizing\Custom Drawing\UDemo.pas' {Form1};

{$R *.res}

begin
  Application.Initialize;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
