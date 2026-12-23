program TMSWeb_FNCChartGallery;

uses
  WEBLib.Forms,
  UChartDemoChrome in '..\..\Shared Code\Chrome\UChartDemoChrome.pas',
  UDemo in '..\..\Shared Code\Form Unit\Chart Gallery\UDemo.pas' {Form1: TWebForm} {*.html};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm1, Form1);
  Application.Run;
end.
