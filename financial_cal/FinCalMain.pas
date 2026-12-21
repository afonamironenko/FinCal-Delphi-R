unit FinCalMain;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.Menus, Vcl.ComCtrls, Vcl.StdCtrls, Math, uLogin_form,
  VCLTee.TeEngine, VCLTee.Series, Vcl.ExtCtrls, VCLTee.TeeProcs, VCLTee.Chart, ShellAPI, Vcl.Imaging.pngimage, System.Win.Registry, iniFiles;

type
  TForm20 = class(TForm)
    PageControl1: TPageControl;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    TabSheet3: TTabSheet;
    TabSheet4: TTabSheet;
    amountDeposit_Edit: TEdit;
    Label1: TLabel;
    percentEdit_Deposit: TEdit;
    Label2: TLabel;
    Label3: TLabel;
    evryday_choose_point: TRadioButton;
    everymonth_choose_point: TRadioButton;
    everyyer_choose_point: TRadioButton;
    Label4: TLabel;
    Label5: TLabel;
    Memo_Deposit: TMemo;
    ButtonDeposit: TButton;
    Label6: TLabel;
    Edit_Time: TEdit;
    Chart1: TChart;
    Series1: TLineSeries;
    Image_Deposit: TImage;
    ButtonCredit: TButton;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    EditAmountCredit: TEdit;
    percentEdit_Credit: TEdit;
    evryday_choose_point_Credit: TRadioButton;
    everymonth_choose_point_Credit: TRadioButton;
    everyyer_choose_point_Credit: TRadioButton;
    Edit_Time_Credit: TEdit;
    Memo_Credit: TMemo;
    Image_Credit: TImage;
    Coupon_Bonds_Edit: TEdit;
    N_Price_Edit: TEdit;
    R_Price_Edit: TEdit;
    Label11: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Image_Bonds: TImage;
    Label15: TLabel;
    RadioButton_Year: TRadioButton;
    RadioButton_Month: TRadioButton;
    RadioButton_Quarter: TRadioButton;
    RadioButton_HY: TRadioButton;
    Memo_Bonds: TMemo;
    Button_Bonds: TButton;
    Button_NPV: TButton;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Edit_FI_NPV: TEdit;
    Edit_AOP_NPV: TEdit;
    Edit_IFP_NPV: TEdit;
    Edit_LOI_NPV: TEdit;
    Image_NPV: TImage;
    Memo_NPV: TMemo;
    MainMenu: TMainMenu;
    File1: TMenuItem;
    File2: TMenuItem;
    SaveDialog1: TSaveDialog;
    Label20: TLabel;
    YBP_bonds_Edit: TEdit;
    Memo_Bonds_History: TMemo;
    Label12: TLabel;
    Label21: TLabel;
    Memo_Deposit_History: TMemo;
    Label22: TLabel;
    Label23: TLabel;
    Label24: TLabel;
    Label25: TLabel;
    Memo_Credit_History: TMemo;
    Label26: TLabel;
    Label27: TLabel;
    Memo_NPV_History: TMemo;
    Button_Clear_History_Deposit: TButton;
    Button_Clear_History_NPV: TButton;
    Button_Clear_History_Bonds: TButton;
    Button_Clear_History_Credit: TButton;
    Timer1: TTimer;
    Panel1: TPanel;
    procedure ButtonDepositClick(Sender: TObject);
    procedure ButtonCreditClick(Sender: TObject);
    procedure Button_BondsClick(Sender: TObject);
    procedure Button_NPVClick(Sender: TObject);
    procedure File2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure Button_Clear_History_DepositClick(Sender: TObject);
    procedure Button_Clear_History_CreditClick(Sender: TObject);
    procedure Button_Clear_History_BondsClick(Sender: TObject);
    procedure Button_Clear_History_NPVClick(Sender: TObject);
    procedure Timer1Timer(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    sum_operations_credit, sum_operations_deposit, sum_operations_bonds, sum_operations_NPV: Integer;
  public
    Ini: TIniFile;

  end;

var
  Form20: TForm20;
  FS: TFormatSettings;

implementation

{$R *.dfm}

// Folder of the project (the one that contains Deposit_R\plot.R), with '\' at the end.
// The program is started from Win32\Debug (or similar), so we go up folder by folder.
function ProjectDir: string;
var
  Dir, Parent: string;
  i: Integer;
begin
  Dir := ExcludeTrailingPathDelimiter(ExtractFilePath(ParamStr(0)));
  for i := 1 to 5 do
  begin
    if FileExists(Dir + '\Deposit_R\plot.R') then
      Exit(IncludeTrailingPathDelimiter(Dir));
    Parent := ExtractFileDir(Dir);
    if (Parent = '') or (Parent = Dir) then
      Break;
    Dir := Parent;
  end;
  // not found: use the folder of the .exe
  Result := IncludeTrailingPathDelimiter(ExtractFilePath(ParamStr(0)));
end;

// file for data (Delphi writes it, R reads it)
function CsvPath: string;
begin
  Result := ProjectDir + 'CSV_files\data.csv';
end;

// picture (R writes it, Delphi shows it)
function ChartPath: string;
begin
  Result := ProjectDir + 'Deposit_R\chart.png';
end;

// Arguments for Rscript: script, input csv, output png.
// Quotes are needed because a path can contain spaces.
function PlotArguments: string;
begin
  Result := AnsiQuotedStr(ProjectDir + 'Deposit_R\plot.R', '"') + ' ' +
            AnsiQuotedStr(CsvPath, '"') + ' ' +
            AnsiQuotedStr(ChartPath, '"');
end;

// Folder where R is installed, read from the Windows registry ('' if not found)
function ReadRInstallPath(RootKey: HKEY): string;
var
  Reg: TRegistry;
begin
  Result := '';
  Reg := TRegistry.Create(KEY_READ or KEY_WOW64_64KEY);
  try
    Reg.RootKey := RootKey;
    if Reg.OpenKeyReadOnly('SOFTWARE\R-core\R') then
      if Reg.ValueExists('InstallPath') then
        Result := Reg.ReadString('InstallPath');
  finally
    Reg.Free;
  end;
end;

// Full path to Rscript.exe. If R is not found in the registry,
// we hope that Rscript.exe is in PATH.
function FindRscript: string;
var
  InstallPath: string;
begin
  InstallPath := ReadRInstallPath(HKEY_LOCAL_MACHINE);
  if InstallPath = '' then
    InstallPath := ReadRInstallPath(HKEY_CURRENT_USER);
  if InstallPath <> '' then
  begin
    Result := IncludeTrailingPathDelimiter(InstallPath) + 'bin\Rscript.exe';
    if FileExists(Result) then
      Exit;
  end;
  Result := 'Rscript.exe';
end;

function RunAndWait(const ExePath, Params: string): Boolean;
var
  SEI: TShellExecuteInfo;
begin
  FillChar(SEI, SizeOf(SEI), 0);
  SEI.cbSize := SizeOf(SEI);
  SEI.fMask := SEE_MASK_NOCLOSEPROCESS;
  SEI.lpVerb := 'open';
  SEI.lpFile := PChar(ExePath);    // action file
  SEI.lpParameters := PChar(Params); // arguements for this file
  SEI.nShow := SW_HIDE;
  Result := ShellExecuteEx(@SEI);
  if Result then
  begin
    WaitForSingleObject(SEI.hProcess, 30000);
    CloseHandle(SEI.hProcess);
  end;
end;

procedure TForm20.Button_NPVClick(Sender: TObject);
var NPV, i_0, CF_year, CFn, Inflation, income_com: Real;
n, i_1: Integer;
csv_list_outputs: TStringList; //for csv list
line_csv, temporary: String; //lines for csv
begin
  Series1.Clear; //clear delphi graphics
  Memo_NPV.Lines.Clear;

  csv_list_outputs := TStringList.Create; //create csv

  temporary := Edit_FI_NPV.Text;
  if pos(',', temporary) > 0 then
    temporary := StringReplace(temporary, ',', '.', [rfReplaceAll, rfIgnoreCase]);
  i_0 := StrToFloat(temporary, FS);

  temporary := Edit_AOP_NPV.Text;
  if pos(',', temporary) > 0 then
    temporary := StringReplace(temporary, ',', '.', [rfReplaceAll, rfIgnoreCase]);
  n := Round(StrToFloat(temporary, FS));

  temporary := Edit_IFP_NPV.Text;
  if pos(',',temporary) > 0 then
    temporary := StringReplace(temporary, ',', '.', [rfReplaceAll, rfIgnoreCase]);
  CF_year := StrToFloat(temporary, FS);

  temporary := Edit_LOI_NPV.Text;
  if pos(',', temporary) > 0 then
    temporary := StringReplace(temporary, ',', '.', [rfReplaceAll, rfIgnoreCase]);
  Inflation := StrToFloat(temporary, FS);


  try

  csv_list_outputs.Add('period;balance'); // head for csv

    for I_1 := 1 to n do
      begin

      income_com := I_1 * (CF_year / Power(1 + Inflation / 100, n));
      NPV := -1 * i_0 + income_com;

      Series1.AddXY(I_1, NPV); //delphi graphics

      // for csv
      //create csv
      line_csv := FloatToStr(NPV);
      line_csv := StringReplace(line_csv, ',', '.', []); //change , for . in money
      csv_list_outputs.Add(IntToStr(I_1) + ';' + line_csv); // add line
      end;
    csv_list_outputs.SaveToFile(CsvPath, TEncoding.UTF8);
  finally
    csv_list_outputs.Free; // clean csv
  end;

  Memo_NPV.Lines.Add(FloatToStr(Round(NPV)) + 'EUR');
  Inc(sum_operations_NPV);
  Memo_NPV_History.Lines.Add(IntToStr(sum_operations_NPV) + ') ' + FloatToStr(Round(NPV)) + 'EUR');
  Ini.WriteInteger('NPV', 'NPV_sum_operations', sum_operations_NPV);
  Ini.WriteString('NPV', 'NPV_History', StringReplace(Memo_NPV_History.Lines.Text, sLineBreak, '\n', [rfReplaceAll]));

  //open R
  if RunAndWait(FindRscript, PlotArguments) then
    Image_NPV.Picture.LoadFromFile(ChartPath)
  else
    ShowMessage('Checking R');
end;



procedure TForm20.File2Click(Sender: TObject);
var b: Boolean;
begin
  b := SaveDialog1.Execute;
  if b = True then
    begin
    ShowMessage('save successful');
      if Length(Memo_Deposit.Text) > 0 then
        Memo_Deposit.Lines.SaveToFile(SaveDialog1.Filename + '.txt');
      if Length(Memo_Credit.Text) > 0 then
        Memo_Credit.Lines.SaveToFIle(SaveDialog1.Filename + '.txt');
      if Length(Memo_Bonds.Text) > 0 then
        Memo_Bonds.Lines.SaveToFile(SaveDialog1.Filename + '.txt');
      if Length(Memo_NPV.Text) > 0 then
        Memo_NPV.Lines.SaveToFile(SaveDialog1.Filename + '.txt');
    end
  else
    ShowMessage('unsuccessful :(');
end;

procedure TForm20.FormCreate(Sender: TObject);
var
  Str: String;
begin
  Timer1.Enabled := True;
  FS := TFormatSettings.Create;
  FS.DecimalSeparator := '.';

  Str := ExtractFileDir(Application.ExeName) + '\config.ini';
  Ini := TIniFile.Create(Str);

  Memo_Deposit_History.Lines.Text :=
    StringReplace(Ini.ReadString('Deposit', 'Deposit_History', ''),
      '\n', sLineBreak, [rfReplaceAll]);

  Memo_Credit_History.Lines.Text :=
    StringReplace(Ini.ReadString('Credit', 'Credit_History', ''),
      '\n', sLineBreak, [rfReplaceAll]);

  Memo_Bonds_History.Lines.Text :=
    StringReplace(Ini.ReadString('Bonds', 'Bonds_History', ''),
      '\n', sLineBreak, [rfReplaceAll]);

  Memo_NPV_History.Lines.Text :=
    StringReplace(Ini.ReadString('NPV', 'NPV_History', ''),
      '\n', sLineBreak, [rfReplaceAll]);

  sum_operations_credit := Ini.ReadInteger('Credit', 'Credit_sum_operations', 0);
  sum_operations_bonds := Ini.ReadInteger('Bonds', 'Bonds_sum_operations', 0);
  sum_operations_deposit := Ini.ReadInteger('Deposit', 'Deposit_sum_operations', 0);
  sum_operations_NPV := Ini.ReadInteger('NPV', 'NPV_sum_operations', 0);
end;

procedure TForm20.FormDestroy(Sender: TObject);
begin
  //memo
  if Memo_Deposit_History.Lines.Count > 0 then
    Ini.WriteString('Deposit', 'Deposit_History',
      StringReplace(Memo_Deposit_History.Lines.Text, sLineBreak, '\n', [rfReplaceAll]));
  if Memo_Credit_History.Lines.Count > 0 then
    Ini.WriteString('Credit', 'Credit_History',
      StringReplace(Memo_Credit_History.Lines.Text, sLineBreak, '\n', [rfReplaceAll]));
  if Memo_Bonds_History.Lines.Count > 0 then
    Ini.WriteString('Bonds', 'Bonds_History',
      StringReplace(Memo_Bonds_History.Lines.Text, sLineBreak, '\n', [rfReplaceAll]));
  if Memo_NPV_History.Lines.Count > 0 then
    Ini.WriteString('NPV', 'NPV_History',
      StringReplace(Memo_NPV_History.Lines.Text, sLineBreak, '\n', [rfReplaceAll]));

  //sum operations
  if sum_operations_credit <> 0 then
    Ini.WriteInteger('Credit', 'Credit_sum_operations', sum_operations_credit);
  if sum_operations_bonds <> 0 then
    ini.WriteInteger('Bonds', 'Bonds_sum_operations', sum_operations_bonds);
  if sum_operations_deposit <> 0 then
    ini.WriteInteger('Deposit', 'Deposits_sum_operations', sum_operations_deposit);
  if sum_operations_NPV <> 0 then
    ini.WriteInteger('NPV', 'NPV_sum_operations', sum_operations_NPV);

  Ini.Free;
end;

procedure TForm20.FormShow(Sender: TObject);
begin
  Panel1.Visible := True;
  Login.Show;
  TabSheet1.Enabled := False;
  PageControl1.Enabled := False;
end;

procedure TForm20.Timer1Timer(Sender: TObject);
begin
  //Application.Terminate;
end;

procedure TForm20.ButtonCreditClick(Sender: TObject);
var n, time: Integer;
ED, EM, EY: Boolean;
percent_for_period, amount_money, percent, percent_all, output, amount_m_grph, i1, i2: Real;
csv_list_outputs: TStringList; //for csv list
line_csv, temporary: String; //lines for csv
begin
  Series1.Clear; //clear delphi graphics
  Memo_Credit.Lines.Clear;

  csv_list_outputs := TStringList.Create; //create csv

  try
    csv_list_outputs.Add('period;balance'); // head for csv

    //amount_money := StrToFloat(EditAmountCredit.Text);
    //percent := StrToFloat(percentEdit_Credit.Text);
    //time := StrToInt(Edit_Time_Credit.Text);

    ED := evryday_choose_point_Credit.Checked;
    EM := everymonth_choose_point_Credit.Checked;
    EY := everyyer_choose_point_Credit.Checked;

    temporary := EditAmountCredit.Text;
    if pos(',', temporary) > 0 then
      temporary := StringReplace(temporary, ',', '.', [rfReplaceAll, rfIgnoreCase]);
    amount_money := StrToFloat(temporary, FS);

    temporary := Edit_Time_Credit.Text;
    if pos(',', temporary) > 0 then
      temporary := StringReplace(temporary, ',', '.', [rfReplaceAll, rfIgnoreCase]);
    time := Round(StrToFloat(temporary, FS));

    temporary := percentEdit_Credit.Text;
    if pos(',',temporary) > 0 then
      temporary := StringReplace(temporary, ',', '.', [rfReplaceAll, rfIgnoreCase]);
    percent := StrToFloat(temporary, FS);

    if ED then // percent for one day
      begin
      percent_for_period := Power(1 + percent / 100, 1 / 365) - 1;
      end;
    if EM then // percent for one month
      begin
      percent_for_period := Power(1 + percent / 100, 1 / 12) - 1;
      end;
    if EY then // percent for one year
      begin
      percent_for_period := Power(1 + percent / 100, 1) - 1;
      end;

    // percent all time
    percent_all := Power(1 + percent_for_period, time);

    //output
    i1 := percent_for_period * percent_all;
    i2 := percent_all - 1;
    output := amount_money * i1 / i2;
    Memo_Credit.Lines.Add((FloatToStr(Round(output))) + ' Eur every period');
    Inc(sum_operations_credit);
    Memo_Credit_History.Lines.Add(IntToStr(sum_operations_credit) + ') ' + FloatToStr(Round(output)) + ' Eur every period');
    Ini.WriteInteger('Credit', 'Credit_sum_operations', sum_operations_credit);
    Ini.WriteString('Credit', 'Credit_History', StringReplace(Memo_Credit_History.Lines.Text, sLineBreak, '\n', [rfReplaceAll]));

    //draw graphics
    for n := 1 to time do
      begin
      percent_all := Power(1 + percent_for_period, n);
      amount_m_grph := (amount_money * percent_all)
                     - output * (percent_all - 1) / percent_for_period;
      Series1.AddXY(n, amount_m_grph); //delphi graphics

      // for csv
      //create csv
      line_csv := FloatToStr(amount_m_grph);
      line_csv := StringReplace(line_csv, ',', '.', []); //change , for . in money
      csv_list_outputs.Add(IntToStr(n) + ';' + line_csv); // add line
      end;

    csv_list_outputs.SaveToFile(CsvPath, TEncoding.UTF8);
  finally
    csv_list_outputs.Free; // clean csv
  end;

  //open R
  if RunAndWait(FindRscript, PlotArguments) then
    Image_Credit.Picture.LoadFromFile(ChartPath)
  else
    ShowMessage('Checking R');

end;



procedure TForm20.ButtonDepositClick(Sender: TObject);
var n, time: Integer;
ED, EM, EY: Boolean;
percent_for_period, amount_money, percent, percent_all, output, amount_m_grph: Real;
csv_list_outputs: TStringList; //for csv list
line_csv, temporary: String; //lines for csv

begin
  Series1.Clear; //clear delphi graphics
  Memo_Deposit.Lines.Clear;

  csv_list_outputs := TStringList.Create; //create csv

  try
    csv_list_outputs.Add('period;balance'); // head for csv

    //amount_money := StrToFloat(amountDeposit_Edit.Text);
    //percent := StrToFloat(percentEdit_Deposit.Text);
    //time := StrToInt(Edit_Time.Text);

    temporary := amountDeposit_Edit.Text;
    if pos(',', temporary) > 0 then
      temporary := StringReplace(temporary, ',', '.', [rfReplaceAll, rfIgnoreCase]);
    amount_money := StrToFloat(temporary, FS);

    temporary := Edit_Time.Text;
    if pos(',', temporary) > 0 then
      temporary := StringReplace(temporary, ',', '.', [rfReplaceAll, rfIgnoreCase]);
    time := Round(StrToFloat(temporary, FS));

    temporary := percentEdit_Deposit.Text;
    if pos(',',temporary) > 0 then
      temporary := StringReplace(temporary, ',', '.', [rfReplaceAll, rfIgnoreCase]);
    percent := StrToFloat(temporary, FS);

    ED := evryday_choose_point.Checked;
    EM := everymonth_choose_point.Checked;
    EY := everyyer_choose_point.Checked;

    if ED then // percent for one day
      begin
      percent_for_period := Power(1 + percent / 100, 1 / 365);
      end;
    if EM then // percent for one month
      begin
      percent_for_period := Power(1 + percent / 100, 1 / 12);
      end;
    if EY then // percent for one year
      begin
      percent_for_period := Power(1 + percent / 100, 1);
      end;
    // percent all time
    percent_all := Power(percent_for_period, time);

    //output
    output := amount_money * percent_all;
    Memo_Deposit.Lines.Add(FloatToStr(Round(output)) + ' EUR');
    Inc(sum_operations_deposit);
    Memo_Deposit_History.Lines.Add(IntToStr(sum_operations_deposit) + ') ' + FloatToStr(Round(output)) + ' EUR');
    Ini.WriteInteger('Deposit', 'Deposit_sum_operations', sum_operations_deposit);
    Ini.WriteString('Deposit', 'Deposit_History', StringReplace(Memo_Deposit_History.Lines.Text, sLineBreak, '\n', [rfReplaceAll]));
    //draw graphics
    for n := 1 to time do
      begin
      amount_m_grph := amount_money * Power(percent_for_period, n);
      Series1.AddXY(n, amount_m_grph); //delphi graphics

      // for csv
      //create line
      line_csv := FloatToStr(amount_m_grph);
      line_csv := StringReplace(line_csv, ',', '.', []); //change , for . in money
      csv_list_outputs.Add(IntToStr(n) + ';' + line_csv); // add line
      end;

    csv_list_outputs.SaveToFile(CsvPath, TEncoding.UTF8);
  finally
    csv_list_outputs.Free; // clean csv
  end;


  //open R
  if RunAndWait(FindRscript, PlotArguments) then
    Image_Deposit.Picture.LoadFromFile(ChartPath)
  else
    ShowMessage('Checking R');
end;


procedure TForm20.Button_BondsClick(Sender: TObject);
var c, n_p, r_p, ytm, YBP, amount_graph_money: Real;
i: Integer;
Y_Bonds, M_Bonds, Q_Bonds, HY_Bonds: Boolean;
csv_list_outputs: TStringList; //for csv list
line_csv, temporary: String; //lines for csv
begin
  Series1.Clear; //clear delphi graphics
  Memo_Bonds.Lines.Clear;

  csv_list_outputs := TStringList.Create; //create csv

  try
    csv_list_outputs.Add('period;balance'); // head for csv

    //c := StrToFloat(Coupon_Bonds_Edit.Text);
    //n_p := StrToFloat(N_Price_Edit.Text);
    //r_p := StrToFloat(R_Price_Edit.Text);
    //YBP := StrToFloat(YBP_bonds_Edit.Text);

    temporary := Coupon_Bonds_Edit.Text;
    if pos(',', temporary) > 0 then
      temporary := StringReplace(temporary, ',', '.', [rfReplaceAll, rfIgnoreCase]);
    c := StrToFloat(temporary, FS);

    temporary := N_Price_Edit.Text;
    if pos(',', temporary) > 0 then
      temporary := StringReplace(temporary, ',', '.', [rfReplaceAll, rfIgnoreCase]);
    n_p := StrToFloat(temporary, FS);

    temporary := R_Price_Edit.Text;
    if pos(',',temporary) > 0 then
      temporary := StringReplace(temporary, ',', '.', [rfReplaceAll, rfIgnoreCase]);
    r_p := StrToFloat(temporary, FS);

    temporary := YBP_bonds_Edit.Text;
    if pos(',',temporary) > 0 then
      temporary := StringReplace(temporary, ',', '.', [rfReplaceAll, rfIgnoreCase]);
    YBP := StrToFloat(temporary, FS);

    Y_Bonds := RadioButton_Year.Checked;
    M_Bonds := RadioButton_Month.Checked;
    Q_Bonds := RadioButton_Quarter.Checked;
    HY_Bonds := RadioButton_HY.Checked;

    if Y_Bonds then // find cupon income for year
    Begin
      c := c * 1;
    End;

    if M_Bonds then
    Begin
      c := c * 12;
    End;

    if Q_Bonds then
    Begin
      c := c * 4;
    End;

    if HY_Bonds then
    Begin
      c := c * 2;
    End;

    //output
    ytm := ((c + ((n_p - r_p) / YBP)) / ((n_p + r_p) / 2)) * 100;
    Memo_Bonds.Lines.Add(FloatToStr(Round(ytm)) + '%');
    Inc(sum_operations_bonds);
    Memo_Bonds_History.Lines.Add(IntToStr(sum_operations_bonds) + ') ' + FloatToStr(Round(ytm)) + '%');
    Ini.WriteInteger('Bonds', 'Bonds_sum_operations', sum_operations_Bonds);
    Ini.WriteString('Bonds', 'Bonds_History', StringReplace(Memo_Bonds_History.Lines.Text, sLineBreak, '\n', [rfReplaceAll]));

    for I := 1 to Round(YBP) do
      begin
       amount_graph_money := ((n_p + r_p) / 2) * Power(1 + (ytm / 100), i);

       Series1.AddXY(i, amount_graph_money); //delphi graphics

       // for csv
       //create line
       line_csv := FloatToStr(amount_graph_money);
       line_csv := StringReplace(line_csv, ',', '.', []); //change , for . in money
       csv_list_outputs.Add(IntToStr(i) + ';' + line_csv); // add line
      end;

    csv_list_outputs.SaveToFile(CsvPath, TEncoding.UTF8); // save once, after the loop
  finally
    csv_list_outputs.Free; // clean csv
  end;

  //open R
  if RunAndWait(FindRscript, PlotArguments) then
    Image_Bonds.Picture.LoadFromFile(ChartPath)
  else
    ShowMessage('Checking R');
end;

procedure TForm20.Button_Clear_History_BondsClick(Sender: TObject);
begin
  Memo_bonds.clear;
  Memo_bonds_history.clear;
  sum_operations_bonds := 0;
  Ini.writeInteger('Bonds', 'Bonds_sum_operations', 0);
  Ini.writestring('Bonds', 'Bonds_History', '');
end;

procedure TForm20.Button_Clear_History_CreditClick(Sender: TObject);
begin
  Memo_credit.clear;
  Memo_credit_history.clear;
  sum_operations_credit := 0;
  Ini.writeInteger('Credit', 'Credit_sum_operations', 0);
  Ini.writestring('Credit', 'Credit_History', '');
end;

procedure TForm20.Button_Clear_History_DepositClick(Sender: TObject);
begin
  Memo_deposit.clear;
  Memo_deposit_history.clear;
  sum_operations_deposit := 0;
  Ini.writeInteger('Deposit', 'Deposit_sum_operations', 0);
  Ini.writestring('Deposit', 'Deposit_History', '');
end;

procedure TForm20.Button_Clear_History_NPVClick(Sender: TObject);
begin
  Memo_NPV.clear;
  Memo_NPV_history.clear;
  sum_operations_NPV := 0;
  Ini.writeInteger('NPV', 'NPV_sum_operations', 0);
  Ini.writestring('NPV', 'NPV_History', '');
end;

end.
