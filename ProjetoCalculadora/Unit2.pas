unit Unit2;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.Menus;

type
  TForm2 = class(TForm)
    Shape1: TShape;
    Shape2: TShape;
    Button1: TButton;
    Button2: TButton;
    Button3: TButton;
    Button4: TButton;
    Button5: TButton;
    Button6: TButton;
    Button7: TButton;
    Button10: TButton;
    Button11: TButton;
    Button12: TButton;
    Button13: TButton;
    Button14: TButton;
    Button15: TButton;
    Button16: TButton;
    Button17: TButton;
    Button18: TButton;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    procedure BtnNumeroClick(Sender: TObject);
    procedure BtnOperacaoClick(Sender: TObject);
    procedure BtnClearClick(Sender: TObject);
    procedure BtnIgualClick(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form2: TForm2;
  Valor1: Double;
  Operacao: String;
  NovoNumero: Boolean;
  TextContent: String;

implementation

{$R *.dfm}

procedure TForm2.BtnNumeroClick(Sender: TObject);
begin
  try

    TextContent := Label3.Caption + (Sender as TButton).Caption;
    Label3.Caption := TextContent;

  except

    ShowMessage('Digite um numero valido!');

  end;

end;

procedure TForm2.BtnOperacaoClick(Sender: TObject);
begin
  Valor1 := StrToFloat(Label3.Caption);
  Operacao := (Sender as TButton).Caption;

  Label1.Caption := Label3.Caption;
  Label2.Caption := Operacao;
  Label3.Caption := '';

  NovoNumero := True;
end;

procedure TForm2.BtnClearClick(Sender: TObject);
begin
  Label1.Caption := '';
  Label2.Caption := '';
  Label3.Caption := '';

  Valor1 := 0;
  Operacao := '';
  NovoNumero := True;
end;

procedure TForm2.BtnIgualClick(Sender: TObject);
var
  Valor2, Resultado: Double;
begin
  Valor2 := StrToFloat(Label3.Caption);

  if Operacao = '+' then
    Resultado := Valor1 + Valor2
  else if Operacao = '-' then
    Resultado := Valor1 - Valor2
  else if Operacao = 'X' then
    Resultado := Valor1 * Valor2
  else if Operacao = '/' then
    Resultado := Valor1 / Valor2;

  Label3.Caption := Resultado.ToString;

  Label1.Caption := '';
  Label2.Caption := '';

  NovoNumero := True;
end;

end.
