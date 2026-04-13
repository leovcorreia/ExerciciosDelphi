unit Unit2;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, System.DateUtils;

type
  TForm2 = class(TForm)
    Edit1: TEdit;
    Button1: TButton;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    procedure Button1Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  Form2: TForm2;

implementation

{$R *.dfm}

procedure TForm2.Button1Click(Sender: TObject);
var
  DataInformada, Hoje: TDateTime;
  Anos, Meses, Dias: Word;
begin
  try
    DataInformada := StrToDate(Edit1.Text);
    Hoje := Date;

    DecodeDate(DataInformada, Anos, Meses, Dias);
    DecodeDate(Hoje, Anos, Meses, Dias);

    Anos := YearsBetween(DataInformada, Hoje);
    Meses := MonthsBetween(DataInformada, Hoje);
    Dias := DaysBetween(DataInformada, Hoje);

    Label5.Caption := 'Anos = ' + IntToStr(Anos);
    Label6.Caption := 'Meses = ' + IntToStr(Meses mod 12);
    Label7.Caption := 'Dias = ' + IntToStr(Dias mod 30);

  except
    ShowMessage('Digite uma data válida no formato DD/MM/YYYY!');
  end;
end;

end.
