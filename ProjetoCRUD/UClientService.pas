unit UClientService;

interface

uses
  SysUtils, UClient, UClientRepository;

type
  TClienteService = class
  private
    FRepository: TClienteRepository;
  public
    constructor Create;
    destructor Destroy; override;

    procedure Salvar(Cliente: TCliente);
    procedure Validar(Cliente: TCliente);
    procedure ListarTodos();
    function BuscarPorId(Codigo: Integer): TCliente;

  end;

implementation

uses
  uDM;

{ TClienteService }

constructor TClienteService.Create;
begin
  FRepository := TClienteRepository.Create;
end;

destructor TClienteService.Destroy;
begin
  FRepository.Free;
  inherited;
end;

procedure TClienteService.Validar(Cliente: TCliente);
begin
  if Trim(Cliente.Nome) = '' then
    raise Exception.Create('Nome é obrigatório!');

  if Length(Cliente.Cpf) <> 11 then
    raise Exception.Create('CPF deve conter 11 dígitos!');

  if Cliente.DataNascimento > Date then
    raise Exception.Create('Data de nascimento não pode ser futura!');
end;

procedure TClienteService.Salvar(Cliente: TCliente);
begin
  Validar(Cliente);
  FRepository.Salvar(Cliente);
end;

function TClienteService.BuscarPorId(Codigo: Integer): TCliente;
begin
  Result := FRepository.BuscarPorId(Codigo);
end;

procedure TClienteService.ListarTodos;
begin
  FRepository.ListarTodos;
end;

end.
