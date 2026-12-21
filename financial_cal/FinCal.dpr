program FinCal;

uses
  Vcl.Forms,
  FinCalMain in 'FinCalMain.pas' {Form20},
  uLogin_form in 'loginform\uLogin_form.pas' {Login};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TForm20, Form20);
  Application.CreateForm(TLogin, Login);
  Application.Run;
end.
