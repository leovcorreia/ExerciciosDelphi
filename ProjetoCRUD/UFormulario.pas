unit UFormulario;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.ComCtrls,
  Data.DB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  Vcl.Mask;

type
  TFRMFormulario = class(TForm)
    Shape1: TShape;
    Shape2: TShape;
    Label1: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Button1: TButton;
    EditName: TEdit;
    DateTimePicker1: TDateTimePicker;
    MaskEdit1: TMaskEdit;
    Button2: TButton;
    Label2: TLabel;
    procedure Back(Sender: TObject);
    procedure SaveClient(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure CarregarCliente();
    procedure MaskEdit1Click(Sender: TObject);
    procedure ProximoCampo(Sender: TObject; var Key: Char);
    procedure NovoCliente();
    procedure TeclaESC(Sender: TObject; var Key: Word; Shift: TShiftState);
    function ApenasNumeros(const Texto: string): string;
  private
    { Private declarations }
  public
    { Public declarations }
    CodigoCliente: Integer;
  end;

  var
  FRMFormulario: TFRMFormulario;

implementation

{$R *.dfm}

uses
  uListagem, uHome, UClient, UClientService;

procedure TFRMFormulario.Back(Sender: TObject);
begin
  Self.Close;
end;

procedure TFRMFormulario.SaveClient(Sender: TObject);
var
  Cliente: TCliente;
  Service: TClienteService;
begin
  Cliente := TCliente.Create;
  Service := TClienteService.Create;

  try
    Cliente.Codigo := CodigoCliente;
    Cliente.Nome := EditName.Text;
    Cliente.Cpf := ApenasNumeros(MaskEdit1.Text);
    Cliente.DataNascimento := DateTimePicker1.Date;

    Service.Salvar(Cliente);

    ShowMessage('Cliente salvo com sucesso!');
    Close;

  except
    on E: Exception do
      ShowMessage(E.Message);
  end;

  Cliente.Free;
  Service.Free;
end;

function TFRMFormulario.ApenasNumeros(const Texto: string): string;
var
  i: Integer;
begin
  Result := '';
  for i := 1 to Length(Texto) do
    if Texto[i] in ['0'..'9'] then
      Result := Result + Texto[i];
end;

procedure TFRMFormulario.CarregarCliente;
var
  Service: TClienteService;
  Cliente: TCliente;
begin
  Service := TClienteService.Create;
  try
    Cliente := Service.BuscarPorId(CodigoCliente);

    if Assigned(Cliente) then
    begin
      EditName.Text := Cliente.Nome;
      MaskEdit1.Text := Cliente.Cpf;
      DateTimePicker1.Date := Cliente.DataNascimento;
    end;

    EditName.SetFocus;
    EditName.SelStart := Length(EditName.Text);

  finally
    Service.Free;
    Cliente.Free;
  end;
end;

procedure TFRMFormulario.FormShow(Sender: TObject);
begin
  if CodigoCliente > 0 then
    CarregarCliente
  else
    NovoCliente;
end;

procedure TFRMFormulario.NovoCliente;
begin
  EditName.Clear;
  MaskEdit1.Clear;
  DateTimePicker1.Date := Date;
  EditName.SetFocus;
end;

procedure TFRMFormulario.MaskEdit1Click(Sender: TObject);
begin
  if CodigoCliente = 0 then
    MaskEdit1.SelStart := 0
  else
    MaskEdit1.SelStart := Length(MaskEdit1.Text) + 3;
end;

procedure TFRMFormulario.ProximoCampo(Sender: TObject; var Key: Char);
begin
  if Key = #13 then // Enter
  begin
    Key := #0;
    Perform(WM_NEXTDLGCTL, 0, 0); // vai próximo campo
  end;
end;

procedure TFRMFormulario.TeclaESC(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if Key = VK_ESCAPE then
  begin
    Key := 0;
    Back(Sender);
  end;
end;

end.
