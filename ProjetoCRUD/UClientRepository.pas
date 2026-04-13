unit UClientRepository;

interface

uses
  UClient;

type
  TClienteRepository = class
  public
    procedure ListarTodos;
    function BuscarPorId(Codigo: Integer): TCliente;
    procedure Salvar(Cliente: TCliente);
  end;

implementation

uses
  uDM, System.SysUtils;

{ TClienteRepository }

procedure TClienteRepository.ListarTodos;
begin
  DataModule1.FDQuerySelectAllClients.Close;

  DataModule1.FDQuerySelectAllClients.SQL.Text :=
    'SELECT * FROM cliente ORDER BY nome ASC';

  DataModule1.FDQuerySelectAllClients.Open;
end;

function TClienteRepository.BuscarPorId(Codigo: Integer): TCliente;
var
  Cliente: TCliente;
begin
  Cliente := nil;

  DataModule1.FDQuerySelectClientById.Close;

  DataModule1.FDQuerySelectClientById.SQL.Text :=
    'SELECT codigo, nome, cpf, data_nascimento FROM cliente WHERE codigo = :codigo';

  DataModule1.FDQuerySelectClientById.ParamByName('codigo').AsInteger := Codigo;

  DataModule1.FDQuerySelectClientById.Open;

  if not DataModule1.FDQuerySelectClientById.IsEmpty then
  begin
    Cliente := TCliente.Create;
    Cliente.Codigo := DataModule1.FDQuerySelectClientById.FieldByName('codigo').AsInteger;
    Cliente.Nome := DataModule1.FDQuerySelectClientById.FieldByName('nome').AsString;
    Cliente.Cpf := DataModule1.FDQuerySelectClientById.FieldByName('cpf').AsString;
    Cliente.DataNascimento := DataModule1.FDQuerySelectClientById.FieldByName('data_nascimento').AsDateTime;
  end;

  Result := Cliente;
end;

procedure TClienteRepository.Salvar(Cliente: TCliente);
begin
  DataModule1.FDQueryDmlClient.Close;

  if Cliente.Codigo = 0 then
  begin
    DataModule1.FDQueryDmlClient.SQL.Text :=
      'INSERT INTO cliente (nome, cpf, data_nascimento) VALUES (:nome, :cpf, :data)';
  end
  else
  begin
    DataModule1.FDQueryDmlClient.SQL.Text :=
      'UPDATE cliente SET nome = :nome, cpf = :cpf, data_nascimento = :data WHERE codigo = :codigo';

    DataModule1.FDQueryDmlClient.ParamByName('codigo').AsInteger := Cliente.Codigo;
  end;

  DataModule1.FDQueryDmlClient.ParamByName('nome').AsString := Cliente.Nome;
  DataModule1.FDQueryDmlClient.ParamByName('cpf').AsString := Cliente.Cpf;
  DataModule1.FDQueryDmlClient.ParamByName('data').AsDate := Cliente.DataNascimento;

  DataModule1.FDQueryDmlClient.ExecSQL;
end;

end.
