unit uHome;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Error, FireDAC.UI.Intf,
  FireDAC.Phys.Intf, FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Stan.Async,
  FireDAC.Phys, FireDAC.Phys.PG, FireDAC.Phys.PGDef, FireDAC.VCLUI.Wait,
  FireDAC.Comp.UI, Data.DB, FireDAC.Comp.Client, uListagem, FireDAC.Stan.Param,
  FireDAC.DatS, FireDAC.DApt.Intf, FireDAC.DApt, FireDAC.Comp.DataSet;

type
  TFRMHome = class(TForm)
    Button1: TButton;
    Panel1: TPanel;
    Shape1: TShape;
    Label1: TLabel;
    Button2: TButton;
    procedure BtnCadastrosClick(Sender: TObject);
    procedure OpenListPage(Sender: TObject);
    procedure Button2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

  var
  FRMHome: TFRMHome;

implementation

{$R *.dfm}

procedure TFRMHome.BtnCadastrosClick(Sender: TObject);
begin
  Panel1.Visible := not Panel1.Visible;
  Shape1.Visible := not Shape1.Visible;
end;

procedure TFRMHome.Button2Click(Sender: TObject);
begin
  Application.Terminate;
end;

procedure TFRMHome.OpenListPage(Sender: TObject);
var
  ListagemForm : TFRMListagem;
begin
  ListagemForm := TFRMListagem.Create(nil);
  ListagemForm.ShowModal;
end;

end.
