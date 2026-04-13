unit UClient;

interface


type
  TCliente = class
  private
    FCodigo: Integer;
    FNome: string;
    FCpf: string;
    FDataNascimento: TDate;
  public
    property Codigo: Integer read FCodigo write FCodigo;
    property Nome: string read FNome write FNome;
    property Cpf: string read FCpf write FCpf;
    property DataNascimento: TDate read FDataNascimento write FDataNascimento;
  end;

implementation

end.
