unit uLogin_form;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls, Vcl.Imaging.jpeg, System.Hash;

type
  TLogin = class(TForm)
    Image_login: TImage;
    Label1: TLabel;
    Button1: TButton;
    Button2: TButton;
    Edit_pasword: TEdit;
    Label2: TLabel;
    Label3: TLabel;
    procedure FormShow(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Login: TLogin;

implementation
  uses
    FinCalMain;

{$R *.dfm}

const
  SALT = 'PONNEPON';
  PASSWORD_HASH = 'e3608b4fcf5d5056b4ab53b44ea803e480cb88f0648acbf7f14980f01dfb6945';


function ProjectDir: string;
var Dir, Parent: string;
i: Integer;
begin
  Dir := ExcludeTrailingPathDelimiter(ExtractFilePath(ParamStr(0)));
  for i := 1 to 5 do
    begin
      if FileExists(Dir + '\loginform\photo_login.jpg') then
        Exit(IncludeTrailingPathDelimiter(Dir));
      Parent := ExtractFileDir(Dir);
      if (Parent = '') or (Parent = Dir) then
        Break;
      Dir := Parent;

    end;
  Result := IncludeTrailingPathDelimiter(ExtractFilePath(ParamStr(0)));
end;

procedure TLogin.Button1Click(Sender: TObject);
begin
  if THashSHA2.GetHashString(SALT + Edit_pasword.Text, SHA256) = PASSWORD_HASH then
    begin
      Form20.Enabled := True;
      Form20.Panel1.Visible := False;
      Form20.TabSheet1.Enabled := True;
      Form20.PageControl1.Enabled := True;
      Login.Close;
    end;
end;

procedure TLogin.Button2Click(Sender: TObject);
begin
  Application.Terminate;
end;

procedure TLogin.FormShow(Sender: TObject);
begin
  Image_login.Width := ClientWidth div 2;
  Image_login.Height := ClientHeight;

  if FileExists(ProjectDir + 'loginform\photo_login.jpg') then
    Image_login.Picture.LoadFromFile(ProjectDir + 'loginform\photo_login.jpg')
  else
    ShowMessage('Image wasnt found: ' + ProjectDir + 'loginform\photo_login.jpg');
end;

end.
