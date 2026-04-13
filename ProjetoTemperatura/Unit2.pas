unit Unit2;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls;

type
  TForm2 = class(TForm)
    Edit1: TEdit;
    Edit4: TEdit;
    Button1: TButton;
    Button2: TButton;
    Label1: TLabel;
    Label2: TLabel;
    Panel1: TPanel;
    Label3: TLabel;
    Label4: TLabel;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);

    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form2: TForm2;

implementation

{$R *.dfm}

procedure TForm2.Button1Click(Sender: TObject);
// C -> F
var
  C, F: Double;
begin
  try
    C := StrToFloat(Edit1.Text);
    F := (9 / 5 * C) + 32;

    Label1.Caption := 'Fahrenheit: ' + Format('%.2f', [F]);
    Edit1.Clear;
  except
    ShowMessage('Digite um número válido!');
  end;
end;

procedure TForm2.Button2Click(Sender: TObject);
// F -> C
var
  F, C: Double;
begin
  try
    F := StrToFloat(Edit4.Text);
    C := (F - 32) * 5 / 9;

    Label2.Caption := 'Celsius: ' + Format('%.2f', [C]);
    Edit4.Clear;
  except
    ShowMessage('Digite um número válido!');
  end;
end;
end.

