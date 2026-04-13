program Project4;

uses
  Vcl.Forms,
  uHome in 'uHome.pas' {FRMHome},
  uListagem in 'uListagem.pas' {FRMListagem},
  UFormulario in 'UFormulario.pas' {FRMFormulario},
  uDM in 'uDM.pas' {DataModule1: TDataModule},
  UClient in 'UClient.pas',
  UClientService in 'UClientService.pas',
  UClientRepository in 'UClientRepository.pas';

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TFRMHome, FRMHome);
  Application.CreateForm(TFRMListagem, FRMListagem);
  Application.CreateForm(TFRMFormulario, FRMFormulario);
  Application.CreateForm(TDataModule1, DataModule1);
  Application.Run;
end.
