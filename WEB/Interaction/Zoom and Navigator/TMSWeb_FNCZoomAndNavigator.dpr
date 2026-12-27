program TMSWeb_FNCZoomAndNavigator;

uses
  WEBLib.Forms,
  UChartDemoChrome in '..\..\..\Shared Code\Chrome\UChartDemoChrome.pas',
  UDemo in '..\..\..\Shared Code\Form Unit\Interaction\Zoom and Navigator\UDemo.pas' {Form1: TWebForm} {*.html};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
