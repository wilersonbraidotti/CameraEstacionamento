program CameraEstacionamento;

uses
  Vcl.Forms,
  uprincipal in 'uprincipal.pas' {frmProcessamento},
  uDM in 'uDM.pas' {DM: TDataModule};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TDM, DM);
  Application.CreateForm(TfrmProcessamento, frmProcessamento);
  Application.Run;
end.
