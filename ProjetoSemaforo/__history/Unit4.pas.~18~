unit Unit4;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, System.IniFiles;

type
  TForm4 = class(TForm)
    Shape1: TShape;
    vermelho: TShape;
    amarelo: TShape;
    verde: TShape;
    Button1: TButton;
    Timer1: TTimer;
    Button2: TButton;
    procedure IniciarTimer(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure TimerSemaforo(Sender: TObject);
    procedure StopTimer(Sender: TObject);
    procedure CarregarConfiguracoes;
  private
    { Private declarations }
    var
      TempoVermelho: Integer;
      TempoVerde: Integer;
      TempoAmarelo: Integer;
  public
    { Public declarations }
  end;

var
  Form4: TForm4;
  estaLigado: boolean;
  corAtiva: integer;

implementation

{$R *.dfm}

procedure TForm4.FormCreate(Sender: TObject);
begin
    estaLigado := false;
    corAtiva := 1;

    CarregarConfiguracoes;
end;

procedure TForm4.iniciarTimer(Sender: TObject);
begin
      vermelho.Brush.Color := clblack;
      verde.Brush.Color := clblack;
      amarelo.Brush.Color := clblack;

      estaLigado:= not estaLigado;
      Timer1.Enabled := estaLIgado;
      Timer1.Interval := 100;
end;

procedure TForm4.TimerSemaforo(Sender: TObject);
begin
      vermelho.Brush.Color := clblack;
      verde.Brush.Color := clblack;
      amarelo.Brush.Color := clblack;

     if corAtiva = 4 then
      begin
        corAtiva := 1;
      end ;

      case corAtiva of
      1: begin
          vermelho.Brush.Color := clred;
          Timer1.Interval := TempoVermelho;
         end;
      2: begin
          verde.Brush.Color := clGreen;
          Timer1.Interval := TempoVerde;
         end;
      3: begin
          amarelo.Brush.Color := clYellow;
          Timer1.Interval := TempoAmarelo;
         end;
      end;

      corAtiva := corAtiva + 1;
end;

procedure TForm4.StopTimer(Sender: TObject);
begin
    vermelho.Brush.Color := clblack;
    verde.Brush.Color := clblack;
    amarelo.Brush.Color := clblack;

    estaLigado := false;
    corAtiva := 1;
    Timer1.Interval := 0;

end;

procedure TForm4.CarregarConfiguracoes;
var
  Ini: TIniFile;
begin
  Ini := TIniFile.Create(ExtractFilePath(Application.ExeName) + 'Config.ini');
  try
    TempoVermelho := Ini.ReadInteger('Semaforo', 'Vermelho', 3000);
    TempoVerde    := Ini.ReadInteger('Semaforo', 'Verde', 3000);
    TempoAmarelo  := Ini.ReadInteger('Semaforo', 'Amarelo', 1000);
  finally
    Ini.Free;
  end;
end;

end.
