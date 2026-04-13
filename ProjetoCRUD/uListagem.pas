unit uListagem;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Data.DB, Vcl.Grids, UFormulario,
  Vcl.DBGrids;

type
  TFRMListagem = class(TForm)
    Label1: TLabel;
    Button1: TButton;
    Button2: TButton;
    DBGrid1: TDBGrid;
    Button3: TButton;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    procedure Back(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure FindAllClients(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure AtalhosTeclado(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

  var
  FRMListagem: TFRMListagem;

implementation

{$R *.dfm}

uses
  uHome, UClientService;

procedure TFRMListagem.Back(Sender: TObject);
begin
  Self.Close;
end;

procedure TFRMListagem.Button1Click(Sender: TObject);
var
  FormCadastro: TFRMFormulario;
begin
  FormCadastro := TFRMFormulario.Create(nil);
  try

    FormCadastro.ShowModal;

    FindAllClients(nil);

  finally
    FormCadastro.Free;
  end;
end;

procedure TFRMListagem.Button3Click(Sender: TObject);
var
  Codigo: Integer;
  FormCadastro: TFRMFormulario;
begin
  if not Assigned(DBGrid1.DataSource) or
     DBGrid1.DataSource.DataSet.IsEmpty then
  begin
    ShowMessage('Selecione um cliente!');
    Exit;
  end;

  Codigo := DBGrid1.DataSource.DataSet.FieldByName('codigo').AsInteger;

  FormCadastro := TFRMFormulario.Create(nil);
  try
    FormCadastro.CodigoCliente := Codigo;
    FormCadastro.ShowModal;
    FindAllClients(nil);
  finally
    FormCadastro.Free;
  end;

end;

procedure TFRMListagem.FindAllClients(Sender: TObject);
var
  Service: TClienteService;
begin
  Service := TClienteService.Create;
  try
    Service.ListarTodos;
  finally
    Service.Free;
  end;
end;

procedure TFRMListagem.AtalhosTeclado(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  case Key of
    VK_F2:
      begin
        Key := 0;
        Button1Click(Sender);
      end;

    VK_F3:
      begin
        Key := 0;
        Button3Click(Sender);
      end;

    VK_F4:
      begin
        Key := 0;
        Back(Sender);
      end;
  end;
end;

end.
