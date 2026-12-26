unit uprincipal;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async,
  FireDAC.DApt, Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, dxSkinsCore, dxSkinOffice2010Blue, dxSkinscxPCPainter, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, cxDBData, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinDevExpressDarkStyle,
  dxSkinDevExpressStyle, dxSkinFoggy, dxSkinGlassOceans, dxSkinHighContrast,
  dxSkiniMaginary, dxSkinLilian, dxSkinLondonLiquidSky, dxSkinMcSkin,
  dxSkinMetropolis, dxSkinMetropolisDark, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinOffice2010Black, dxSkinOffice2010Silver,
  dxSkinOffice2013DarkGray, dxSkinOffice2013LightGray, dxSkinOffice2013White,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSharpPlus, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinTheAsphaltWorld,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinVS2010, dxSkinWhiteprint,
  dxSkinXmas2008Blue, cxCurrencyEdit, cxContainer, cxTextEdit, Vcl.Menus, cxButtons, cxMaskEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxDBEdit, Vcl.ComCtrls, cxCalc;

type
  TfrmProcessamento = class(TForm)
    Panel1: TPanel;
    RadioGroup1: TRadioGroup;
    DSEmpresa: TDataSource;
    Empresa: TFDQuery;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    DSColeta: TDataSource;
    Coleta: TFDQuery;
    Coletaidcoleta: TFDAutoIncField;
    Coletadatahora: TDateTimeField;
    Coletacordaplaca: TStringField;
    Coletaplaca: TStringField;
    Coletatipoveiculo: TStringField;
    Coletamodelo: TIntegerField;
    Coletacor: TStringField;
    Coletamarca: TIntegerField;
    Coletastatus: TStringField;
    cxGrid1DBTableView1datahora: TcxGridDBColumn;
    cxGrid1DBTableView1cordaplaca: TcxGridDBColumn;
    cxGrid1DBTableView1placa: TcxGridDBColumn;
    cxGrid1DBTableView1tipoveiculo: TcxGridDBColumn;
    cxGrid1DBTableView1modelo: TcxGridDBColumn;
    cxGrid1DBTableView1cor: TcxGridDBColumn;
    cxGrid1DBTableView1marca: TcxGridDBColumn;
    cxGrid1DBTableView1status: TcxGridDBColumn;
    Label1: TLabel;
    Timer1: TTimer;
    EmitirRecibo: TcxButton;
    cxButton1: TcxButton;
    Label2: TLabel;
    DSColetaP: TDataSource;
    ColetaP: TFDQuery;
    ColetaPidcoleta: TFDAutoIncField;
    ColetaPdatahora: TDateTimeField;
    ColetaPcordaplaca: TStringField;
    ColetaPplaca: TStringField;
    ColetaPtipoveiculo: TStringField;
    ColetaPmodelo: TIntegerField;
    ColetaPcor: TStringField;
    ColetaPmarca: TIntegerField;
    ColetaPstatus: TStringField;
    Label3: TLabel;
    Label4: TLabel;
    DSTipoVeiculo: TDataSource;
    TipoVeiculo: TFDQuery;
    DSPlacas: TDataSource;
    Placas: TFDQuery;
    TipoVeiculoidtipoveiculo: TFDAutoIncField;
    TipoVeiculotipoveiculo: TStringField;
    TipoVeiculodescricao: TStringField;
    PanelPlaca: TPanel;
    cxButton12: TcxButton;
    cxButton2: TcxButton;
    Label5: TLabel;
    cxDBTextEdit3: TcxDBTextEdit;
    Label6: TLabel;
    cxDBTextEdit5: TcxDBTextEdit;
    Label7: TLabel;
    cxDBLookupComboBox1: TcxDBLookupComboBox;
    DSMovimento: TDataSource;
    Movimento: TFDQuery;
    Movimentoidmovimento: TFDAutoIncField;
    Movimentoidplaca: TIntegerField;
    Movimentoplaca: TStringField;
    Movimentoentrada: TDateTimeField;
    Movimentosaida: TDateTimeField;
    Movimentomarcamodelo: TStringField;
    Movimentocor: TStringField;
    Movimentoidtipoveiculo: TIntegerField;
    Movimentotipocobranca: TStringField;
    Movimentoidtipopagto: TIntegerField;
    Movimentovalorcobrado: TBCDField;
    Movimentopermanencia: TStringField;
    Movimentotolerancia: TIntegerField;
    Movimentoidmensalistas: TIntegerField;
    Movimentotipoentrada: TStringField;
    Label8: TLabel;
    Processando: TLabel;
    ProgressBar1: TProgressBar;
    Label9: TLabel;
    tolerancia: TcxCalcEdit;
    BuscaMovimento: TFDQuery;
    BuscaUltimaSaida: TFDQuery;
    Empresaidempresa: TFDAutoIncField;
    Empresarazaosocial: TStringField;
    Empresafantasia: TStringField;
    Empresatolerancia: TIntegerField;
    Empresacnpj: TStringField;
    Empresaendereco: TStringField;
    Empresamensagemreciboent: TStringField;
    Empresatelefone: TStringField;
    Empresaemitenaimpressora: TStringField;
    Empresatoleranciaf: TIntegerField;
    Empresainiciorecibo: TStringField;
    AtualizaStatusColeta: TFDQuery;
    DSCameraMarca: TDataSource;
    CameraMarca: TFDQuery;
    CameraModelo: TFDQuery;
    DSCameraModelo: TDataSource;
    DSConverteCor: TDataSource;
    ConverteCor: TFDQuery;
    ConverteCorcorcamera: TStringField;
    ConverteCornovacor: TStringField;
    CameraMarcaidcameramarca: TIntegerField;
    CameraMarcamarca: TStringField;
    CameraModeloidcameramodelo: TIntegerField;
    CameraModelomodelo: TStringField;
    Placasidplaca: TFDAutoIncField;
    Placasplaca: TStringField;
    Placastipocobranca: TStringField;
    Placasmarcamodelo: TStringField;
    Placascor: TStringField;
    Placasidmensalistas: TIntegerField;
    Placasidtipoveiculo: TIntegerField;
    BuscaTipoVeiculo: TFDQuery;
    BuscaTipoVeiculoidtipoveiculo: TFDAutoIncField;
    BuscaTipoVeiculotipoveiculo: TStringField;
    BuscaTipoVeiculodescricao: TStringField;
    CheckBox1: TCheckBox;
    BuscaMovId: TFDQuery;
    AtualizaColetaID: TFDQuery;
    ColetaPidmovimento: TIntegerField;
    Coletaidmovimento: TIntegerField;
    cxButton3: TcxButton;
    ApagaPlaca: TFDQuery;
    Placasnaocobra: TStringField;
    Memo1: TMemo;
    CheckBox2: TCheckBox;
    procedure FormCreate(Sender: TObject);
    procedure cxButton1Click(Sender: TObject);
    procedure cxButton12Click(Sender: TObject);
    procedure cxButton2Click(Sender: TObject);
    procedure DSColetaPDataChange(Sender: TObject; Field: TField);
    procedure EmitirReciboClick(Sender: TObject);
    procedure IrparaL(n: Integer; Texto: String);
    procedure Imprime(Texto: String);
    procedure Timer1Timer(Sender: TObject);
    procedure ProcessaPlacas(Sender: TObject);
    procedure CheckBox1Click(Sender: TObject);
    procedure cxButton3Click(Sender: TObject);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmProcessamento: TfrmProcessamento;
  Arquivo : TextFile;
  Linha: Integer;
  nProcessatimer: Integer;

implementation

{$R *.dfm}

uses uDM;

function Replicate( RepChar: Char; iTimes: LongInt ): String;
begin
  Result := StringOfChar( RepChar, iTimes + 1 );
  SetLength(Result, iTimes);
end;

function Space( iSize: LongInt ) : String;
begin
  Result := Replicate(#32, iSize);
end;

function Substr( sStr: String; iStart, iCount: LongInt) : String;
begin
  Result := '';
  {  Is the starting position past the end of the string?  If so,
     handle the same way as Clipper - return a null string  }
  if (iStart > Length(sStr)) then
    exit;

  { If zero iCount passed, they want the rest of string from iStart.  If
    a negative number is passed, we'll default to zero. }
  if (iCount < 1) then
    iCount := Length(sStr);

  Result := Copy( sStr, iStart, iCount );
end;

function PadR(sString: String; iWidth: LongInt; sChar: String): String;
var
  sReturn : String;
begin
  { Default to space char to fill with }
  if (sChar = '') or (sChar = #0) then
    sChar := #32;

  if iWidth < 1 then
    iWidth := 80;            { Same default as Clipper }

  if (iWidth <= Length(sString)) then
  begin
    Result := SubStr(sString, 1, iWidth);
    exit;
  end;

  sReturn := sString;
  while Length(sReturn) < iWidth do
    Insert( sChar, sReturn, Length(sReturn) + 1);
  Result := sReturn;
end;

function PadL( sString: String; iWidth: LongInt; sChar : String): String;
var
  sReturn : String;          { scratch variable to build return string }
begin
  { minimal error handling here }
  if (sChar = '') or (sChar = #0) then
    sChar := #32;

  if (iWidth < 1) then
    iWidth := 80;         { same default as Clipper }

  if (iWidth <= Length(sString)) then   { Truncate - like Clipper }
  begin
    Result := SubStr(sString, 1, iWidth);
    exit;
  end;

  sReturn := sString;
  while Length(sReturn) < iWidth do
    sReturn := sChar + sReturn;
  Result := sReturn;
end;

procedure TfrmProcessamento.CheckBox1Click(Sender: TObject);
begin
   Timer1.Enabled := (not Checkbox1.Checked);
end;

procedure TfrmProcessamento.cxButton12Click(Sender: TObject);
begin
   if (Placas.State = dsEdit) then Placas.Cancel;
   PanelPlaca.Visible := False;
   Timer1.Enabled := True;
end;

procedure TfrmProcessamento.cxButton1Click(Sender: TObject);
begin
   Placas.ParamByName('placa').Value := Copy( ColetaP.FieldByName('placa').AsString, 1, 3 ) + '-' + Copy( ColetaP.FieldByName('placa').AsString, 4, 4 );
   Placas.Refresh;
   if Placas.RecordCount > 0 then begin
      PanelPlaca.Visible := True;
      Placas.Edit;
      cxDBTextEdit3.SetFocus;
   end;
end;

procedure TfrmProcessamento.cxButton2Click(Sender: TObject);
begin
   if Placas.State = dsEdit then Placas.Post;
   PanelPlaca.Visible := False;
   Timer1.Enabled := True;
end;

procedure TfrmProcessamento.cxButton3Click(Sender: TObject);
begin
  Timer1.Enabled := False;
  if (ColetaP.RecordCount > 0) then begin
     if MessageDlg( 'Deseja realmente excluir este registro de captura da Camera !', mtInformation, [mbYes,mbNo], 0 ) = mrYes then begin
        ColetaP.Delete;
     end;
  end;
  Timer1.Enabled := True;
end;

procedure TfrmProcessamento.DSColetaPDataChange(Sender: TObject; Field: TField);
begin
   cxButton1.Enabled := True;
   //cxButton3.Enabled := (ColetaP.RecordCount > 0);
   cxButton3.Enabled := False;
   EmitirRecibo.Enabled := True;
   if (RadioGroup1.ItemIndex = 0) then begin
      cxButton1.Enabled := (ColetaP.FieldByName('status').Value = 'C');
      EmitirRecibo.Enabled := (ColetaP.FieldByName('status').Value = 'C');
   end;
end;

procedure TfrmProcessamento.EmitirReciboClick(Sender: TObject);
Var nEspacoEsquerda, x, i: Integer;
    cMensagem,cPorta: String;
    cEsp, cMarca, cCor: String;
    cPlacaCamera: String;
begin

   cPlacaCamera := Copy( ColetaP.FieldByName('placa').AsString, 1, 3 ) + '-' + Copy( ColetaP.FieldByName('placa').AsString, 4, 4 );
   Placas.ParamByName('placa').Value := cPlacaCamera;
   Placas.Refresh;
   cMarca := ColetaP.FieldByName('marca').AsString;
   cCor := ColetaP.FieldByName('cor').AsString;
   if Placas.RecordCount > 0 then begin
      cMarca := Placas.FieldByName('marcamodelo').AsString;
      cCor := Placas.FieldByName('cor').AsString;
   end;

   nEspacoEsquerda := 1;

   try

   if CheckBox2.Checked then
      AssignFile( Arquivo, 'LPT1' )
   else
      AssignFile( Arquivo, 'C:\Temp\T.TXT' );

   Rewrite(Arquivo);

   //cesp := #27#15;
   cesp := ' '; //#27;

   Memo1.Lines.Add( 'Placa: ' + cPlacaCamera + ' - Emissão da Entrada da Placa -  Data: ' + ColetaP.FieldByName('datahora').AsString );

       Linha := 0;

       IrparaL(1, cesp );
       IrparaL(1, Space(nEspacoEsquerda) + 'ESTACIONAMENTO' );
       IrparaL(2, Space(nEspacoEsquerda) + Empresa.FieldByName('fantasia').AsString );
       IrparaL(3, Space(nEspacoEsquerda) + 'CNPJ.......: ' + Empresa.FieldByName('cnpj').AsString );
       IrparaL(4, Space(nEspacoEsquerda) + 'Endereco...: ' + Empresa.FieldByName('endereco').AsString );
       IrparaL(5, Space(nEspacoEsquerda) + 'Mensagem...: ' + Empresa.FieldByName('mensagemreciboent').AsString );
       IrparaL(6, Space(nEspacoEsquerda) + 'Telefone...: ' + Empresa.FieldByName('telefone').AsString );
       IrparaL(7, Space(nEspacoEsquerda) + 'Data.......: ' + Copy( ColetaP.FieldByName('datahora').AsString, 1, 10 ));
       IrparaL(8, Space(nEspacoEsquerda) + 'Hora.......: ' + Copy( ColetaP.FieldByName('datahora').AsString, 12, 10 ));
       IrparaL(9, Space(nEspacoEsquerda) + 'Marca......: ' + cMarca );
      IrparaL(10, Space(nEspacoEsquerda) + 'Cor........: ' + cCor );
      IrparaL(11, Space(nEspacoEsquerda) + 'Placa......: ' + cPlacaCamera );
      IrparaL(12, '' );
      IrparaL(13, '' );
      IrparaL(14, '' );
      IrparaL(15, '' );
      IrparaL(16, #27#18 );
      IrparaL(17, #27#105 );
      if (ColetaP.FieldByName('STATUS').AsString = 'C') then begin
         Movimento.Locate( 'idmovimento', ColetaP.FieldByName('idmovimento').AsInteger, [loPartialKey]);
         Movimento.Edit;
         Movimento.FieldByName('tipoentrada').Value := 'A';
         Movimento.Post;
         ColetaP.Edit;
         ColetaP.FieldByName('STATUS').Value := 'X';
         ColetaP.Post;
         ColetaP.Refresh;
      end;
   except
      Timer1.Enabled := True;
      Messagedlg('Erro! Impressora não configurada na porta LPT1 !', MtError, [mbOk],0);
   end;
   CloseFile( Arquivo );
end;

procedure TfrmProcessamento.FormCreate(Sender: TObject);
begin

  DM.FDCon.ConnectionDefName := 'ESTACIONAMENTO';

  if not DM.FDCon.Connected then
      DM.FDCon.Connected := True;

  Empresa.Open;
  Coleta.Open;
  ColetaP.Open;

  TipoVeiculo.Open;
  Placas.Open;
  BuscaMovimento.Open;
  BuscaUltimaSaida.Open;
  Movimento.Open;

  CameraMarca.Open;
  CameraModelo.Open;
  ConverteCor.Open;
  BuscaTipoVeiculo.Open;

  BuscaMovId.Open;

  ApagaPlaca.ExecSQL;

  Coleta.Refresh;
  ColetaP.Refresh;

  Label2.Caption := IntToStr(Coleta.RecordCount);
  Label4.Caption := IntToStr(ColetaP.RecordCount);

  Memo1.Clear;
  nProcessatimer := 0;

end;

procedure TfrmProcessamento.FormKeyPress(Sender: TObject; var Key: Char);
begin
 case Key of
    #13 : begin
            if not ((ActiveControl is TCustomListBox)) then begin
               Key := #0;
               Perform(WM_NEXTDLGCTL, 0, 0);
             end;
          end;
  end;
end;

procedure TfrmProcessamento.Timer1Timer(Sender: TObject);
begin
   // Processamento das Placas Pendentes

   Timer1.Enabled := False;

   // Limpar Memo depois de 500 processamentos
   nProcessatimer := nProcessatimer + 1;
   if (nProcessatimer = 500) then begin
      nProcessatimer := 0;
      Memo1.Clear;
   end;

   ColetaP.DisableControls;
   Processando.Visible := True;
   cxButton1.Enabled := False;
   EmitirRecibo.Enabled := False;
   ProgressBar1.Visible := True;
   cxButton3.Enabled := False;

   ApagaPlaca.ExecSQL;

   ProgressBar1.Position := 0;
   ProgressBar1.Max := ColetaP.RecordCount;

   ColetaP.First;

   while not ColetaP.Eof do begin

      ProgressBar1.Position := ProgressBar1.Position + 1;
      ProgressBar1.Refresh;

      if (ColetaP.FieldByName('status').AsString = 'P') then
         ProcessaPlacas(Sender);

      Application.ProcessMessages;
      ColetaP.Next;
   end;

   Sleep(1500);

   ProgressBar1.Position := 0;

   ProgressBar1.Visible := False;
   Processando.Visible := False;
   cxButton1.Enabled := Enabled;
   EmitirRecibo.Enabled := Enabled;
   cxButton3.Enabled := True;

   ColetaP.EnableControls;
   ColetaP.Refresh;
   ColetaP.First;
   Label4.Caption := IntToStr(ColetaP.RecordCount);
   Label4.Refresh;

   Timer1.Enabled := (not CheckBox1.Checked);

end;

procedure TfrmProcessamento.IrparaL(n: Integer; Texto: String);
begin
   while( Linha < n-1 ) do begin
      WriteLn(Arquivo, '' );
      Linha := Linha + 1;
   end;
   WriteLn(Arquivo, Texto );
   Linha := Linha + 1;
end;

procedure TfrmProcessamento.Imprime( Texto: String);
begin
   WriteLn(Arquivo, Texto );
   Linha := Linha + 1;
end;

procedure TfrmProcessamento.ProcessaPlacas(Sender: TObject);
Var cPlacaExistente: String;
    cExisteEntrada: String;
    cEfetuaEntrada: String;
    cExisteSaida: String;
    cMensalista: String;
    cMarca: String;
    cModelo: String;
    cCor: String;
    cPlacaCamera: String;
    dDataEntrada, dDataSaida: TDateTime;
    dDataCapturaCamera: TDateTime;
    DiferencaMinutos: Double;
    nTipoVeiculo, nIdMov: Integer;
begin

  // Processamento das placas pendentes

  dDataCapturaCamera := ColetaP.FieldByName('datahora').Value;
  cEfetuaEntrada := 'S';
  cMensalista := 'N';
  cMarca := '.';
  cModelo := '.';
  cCor := 'BRANCA';
  nTipoVeiculo := 1;
  nIdMov := 0;

  cPlacaCamera := Copy( ColetaP.FieldByName('placa').AsString, 1, 3 ) + '-' + Copy( ColetaP.FieldByName('placa').AsString, 4, 4 );

  // Verificar placa existente
  Placas.ParamByName('placa').Value := cPlacaCamera;
  Placas.Refresh;
  if (Placas.RecordCount > 0) then
  begin
     cPlacaExistente := 'S';
     if (Placas.FieldByName('idmensalistas').Value > 0) then cMensalista := 'S'
     else cMensalista := 'N';
  end
  else cPlacaExistente := 'N';

  BuscaMovimento.ParamByName('placa').Value := cPlacaCamera;
  BuscaMovimento.Refresh;
  if (BuscaMovimento.RecordCount > 0) then
  begin
     cExisteEntrada := 'S';
     cEfetuaEntrada := 'N';
     dDataEntrada := BuscaMovimento.FieldByName('entrada').Value;
  end
  else cExisteEntrada := 'N';

  cExisteSaida := 'N';
  if (cExisteEntrada = 'N') then begin
     BuscaUltimaSaida.ParamByName('placa').Value := cPlacaCamera;
     BuscaUltimaSaida.Refresh;
     if (BuscaUltimaSaida.RecordCount > 0) then
     begin
        cExisteSaida := 'S';
        dDataSaida := BuscaUltimaSaida.FieldByName('saida').Value;
        DiferencaMinutos := Round((dDataCapturaCamera - dDataSaida) * 24 * 60);
        cEfetuaEntrada := 'S';
        if (DiferencaMinutos <= Tolerancia.Value) then cEfetuaEntrada := 'N';
     end;
  end;

  // Não efetua entrada para mensalistas
  if (cMensalista = 'S') then begin
     cEfetuaEntrada := 'N';
     AtualizaStatusColeta.ParamByName('idcoleta').Value := ColetaP.FieldByName('idcoleta').Value;
     AtualizaStatusColeta.ParamByName('status').Value := 'X';
     AtualizaStatusColeta.ExecSQL;
     Memo1.Lines.Add( 'Placa: ' + cPlacaCamera + ' - Atualizado Status da Coleta para X - Mensalista ' );
  end;
  if  ((cPlacaExistente = 'S') and (Placas.FieldByName('naocobra').AsString = 'S')) then begin
      cEfetuaEntrada := 'N';
      AtualizaStatusColeta.ParamByName('idcoleta').Value := ColetaP.FieldByName('idcoleta').Value;
      AtualizaStatusColeta.ParamByName('status').Value := 'X';
      AtualizaStatusColeta.ExecSQL;
      Memo1.Lines.Add( 'Placa: ' + cPlacaCamera + ' - Atualizado Status da Coleta para X - Não é para cobrar' );
  end;
  // codigo de placa existente entrada e impressao automatica
  if (cPlacaExistente = 'S') then begin
     if (cEfetuaEntrada = 'S') then begin
        // Inclui Movimento
        Movimento.Append;
        Movimento.FieldByName('idplaca').Value := Placas.FieldByName('idplaca').Value;
        Movimento.FieldByName('placa').Value := Placas.FieldByName('placa').Value;
        Movimento.FieldByName('entrada').Value := dDataCapturaCamera;
        Movimento.FieldByName('marcamodelo').Value := Placas.FieldByName('marcamodelo').Value;
        Movimento.FieldByName('cor').Value := Placas.FieldByName('cor').Value;
        Movimento.FieldByName('idtipoveiculo').Value := Placas.FieldByName('idtipoveiculo').Value;
        Movimento.FieldByName('idmensalistas').Value := Placas.FieldByName('idmensalistas').Value;
        Movimento.FieldByName('tipocobranca').Value := Placas.FieldByName('tipocobranca').Value;
        Movimento.FieldByName('idtipopagto').Value := '1';
        Movimento.FieldByName('valorcobrado').Value := 0;
        Movimento.FieldByName('permanencia').Value := '';
        Movimento.FieldByName('tipoentrada').Value := 'A';
        Movimento.FieldByName('tolerancia').Value := Empresatolerancia.Value;
        Movimento.Post;

        // Busca Id do movimento
        BuscaMovId.ParamByName('placa').AsString := Placas.FieldByName('placa').Value;
        BuscaMovId.ParamByName('entrada').Value := dDataCapturaCamera;
        BuscaMovId.Refresh;
        if BuscaMovId.RecordCount > 0 then nIdMov := BuscaMovId.FieldByName('idmovimento').AsInteger;

        // Muda status do processamento para ok - X
        AtualizaStatusColeta.ParamByName('idcoleta').Value := ColetaP.FieldByName('idcoleta').Value;
        AtualizaStatusColeta.ParamByName('status').Value := 'X';
        AtualizaStatusColeta.ExecSQL;

        // Atualiza o id do movimento na coleta
        AtualizaColetaID.ParamByName('idcoleta').Value := ColetaP.FieldByName('idcoleta').Value;
        AtualizaColetaID.ParamByName('id').Value := nIdMov;
        AtualizaColetaID.ExecSQL;

        Memo1.Lines.Add( 'Placa: ' + cPlacaCamera + ' - Gerada Entrada: ' + DateTimeToStr(dDataCapturaCamera) + ' - IdMov: ' + IntToStr( nIdMov ) + ' - Status Coleta: X' );

        // Realiza impressao do recibo
        EmitirReciboClick(Sender);
        end
     else begin
        AtualizaStatusColeta.ParamByName('idcoleta').Value := ColetaP.FieldByName('idcoleta').Value;
        AtualizaStatusColeta.ParamByName('status').Value := 'X';
        AtualizaStatusColeta.ExecSQL;
        Memo1.Lines.Add( 'Placa: ' + cPlacaCamera + ' - Atualizado Status da Coleta para X - Não gerada entrada' );
     end;
     end
  else begin
    // Placa não existente

    nIdMov := 0;

    CameraMarca.ParamByName('id').Value := ColetaP.FieldByName('marca').AsInteger;
    CameraMarca.Refresh;
    if CameraMarca.RecordCount > 0 then cMarca := CameraMarcamarca.AsString;

    CameraModelo.ParamByName('id').Value := ColetaP.FieldByName('modelo').AsInteger;
    CameraModelo.Refresh;
    if CameraModelo.RecordCount > 0 then cMarca := CameraModelomodelo.AsString;

    ConverteCor.ParamByName('cor').Value := ColetaP.FieldByName('cor').AsString;
    ConverteCor.Refresh;
    if ConverteCor.RecordCount > 0 then cCor := ConverteCornovacor.AsString;

    BuscaTipoVeiculo.ParamByName('tipoveiculo').Value := ColetaP.FieldByName('tipoveiculo').AsString;
    BuscaTipoVeiculo.Refresh;
    if BuscaTipoVeiculo.RecordCount > 0 then nTipoVeiculo := BuscaTipoVeiculoidtipoveiculo.AsInteger;

    Placas.Append;
    Placas.FieldByName('placa').AsString := cPlacaCamera;
    Placas.FieldByName('tipocobranca').AsString := 'R';
    if (cModelo <> '.') then
       Placas.FieldByName('marcamodelo').AsString := cMarca + ' / ' + cModelo
    else
       Placas.FieldByName('marcamodelo').AsString := cMarca;
    Placas.FieldByName('cor').AsString := cCor;
    Placas.FieldByName('idmensalistas').Value := 0;
    Placas.FieldByName('idtipoveiculo').AsInteger := nTipoVeiculo;
    Placas.FieldByName('naocobra').AsString := 'N';
    Placas.Post;
    Memo1.Lines.Add( 'Placa: ' + cPlacaCamera + ' - Placa nova Cadastrada!' );

    Placas.ParamByName('placa').Value := cPlacaCamera;
    Placas.Refresh;

    cEfetuaEntrada := 'S';
    BuscaMovimento.ParamByName('placa').Value := cPlacaCamera;
    BuscaMovimento.Refresh;
    if (BuscaMovimento.RecordCount > 0) then
    begin
       cExisteEntrada := 'S';
       cEfetuaEntrada := 'N';
       dDataEntrada := BuscaMovimento.FieldByName('entrada').Value;
    end
    else cExisteEntrada := 'N';

    // Inclui Movimento
    if (cEfetuaEntrada = 'S') then begin
       Movimento.Append;
       Movimento.FieldByName('idplaca').Value := Placas.FieldByName('idplaca').Value;
       Movimento.FieldByName('placa').Value := Placas.FieldByName('placa').Value;
       Movimento.FieldByName('entrada').Value := dDataCapturaCamera;
       Movimento.FieldByName('marcamodelo').Value := Placas.FieldByName('marcamodelo').Value;
       Movimento.FieldByName('cor').AsString := Placas.FieldByName('cor').AsString;
       Movimento.FieldByName('idtipoveiculo').Value := Placas.FieldByName('idtipoveiculo').Value;
       Movimento.FieldByName('idmensalistas').Value := Placas.FieldByName('idmensalistas').Value;
       Movimento.FieldByName('tipocobranca').Value := Placas.FieldByName('tipocobranca').Value;
       Movimento.FieldByName('idtipopagto').Value := '1';
       Movimento.FieldByName('valorcobrado').Value := 0;
       Movimento.FieldByName('permanencia').Value := '';
       if (RadioGroup1.ItemIndex = 1) then
          Movimento.FieldByName('tipoentrada').Value := 'A'
       else
          Movimento.FieldByName('tipoentrada').Value := 'C';
       Movimento.FieldByName('tolerancia').Value := Empresatolerancia.AsInteger;
       Movimento.Post;

       BuscaMovId.ParamByName('placa').AsString := Placas.FieldByName('placa').Value;
       BuscaMovId.ParamByName('entrada').Value := dDataCapturaCamera;
       BuscaMovId.Refresh;
       if BuscaMovId.RecordCount > 0 then nIdMov := BuscaMovId.FieldByName('idmovimento').AsInteger;

        // Atualiza o id do movimento na coleta
        AtualizaColetaID.ParamByName('idcoleta').Value := ColetaP.FieldByName('idcoleta').Value;
        AtualizaColetaID.ParamByName('id').Value := nIdMov;
        AtualizaColetaID.ExecSQL;

        Memo1.Lines.Add( 'Placa: ' + cPlacaCamera + ' - Gerada Entrada: ' + DateTimeToStr(dDataCapturaCamera) + ' - IdMov: ' + IntToStr( nIdMov ));

    end;

    // Muda status do processamento para ok - C ou X
    AtualizaStatusColeta.ParamByName('idcoleta').Value := ColetaP.FieldByName('idcoleta').Value;
    if (RadioGroup1.ItemIndex = 1) then begin
       AtualizaStatusColeta.ParamByName('status').Value := 'X';
       Memo1.Lines.Add( 'Placa: ' + cPlacaCamera + ' - Atualizado Status da Coleta para X' );
       EmitirReciboClick(Sender);
       end
    else begin
       AtualizaStatusColeta.ParamByName('status').Value := 'C';
       Memo1.Lines.Add( 'Placa: ' + cPlacaCamera + ' - Atualizado Status da Coleta para C - Placa Nova' );
    end;
    AtualizaStatusColeta.ExecSQL;

  end;

end;



end.
