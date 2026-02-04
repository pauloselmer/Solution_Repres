unit DataModule;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, DB, ZConnection, ZDataset, ZAbstractRODataset;

type

  { TdtmSolution }

  TdtmSolution = class(TDataModule)
    dtsCli_Representada: TDataSource;
    dtsObjetivos: TDataSource;
    dtsUsuario: TDataSource;
    dtsSystem: TDataSource;
    dtsPedidoItens: TDataSource;
    dtsPedidoCorpo: TDataSource;
    dtsCliente: TDataSource;
    dtsPedidoCorpoProcura: TDataSource;
    dtsProduto: TDataSource;
    dtsRepresentada: TDataSource;
    dtsRegiao: TDataSource;
    dtsGrupo: TDataSource;
    dtsAtividade: TDataSource;
    dtsTipoCliente: TDataSource;
    dtsVendedor: TDataSource;
    dbSolution: TZConnection;
    dtsTransportador: TDataSource;
    qryCli_RepresentadaCODCLIENTE: TZRawStringField;
    qryCli_RepresentadaCODCLI_REPRESENTADA: TZRawStringField;
    qryCli_RepresentadaCODREPRESENTADA: TZRawStringField;
    qryCli_RepresentadaCODVENDEDOR: TZRawStringField;
    qryCli_RepresentadaDESCONTO1: TZDoubleField;
    qryCli_RepresentadaDESCONTO2: TZDoubleField;
    qryCli_RepresentadaDESCONTO3: TZDoubleField;
    qryCli_RepresentadaDESCONTO4: TZDoubleField;
    qryCli_RepresentadaDESCONTO5: TZDoubleField;
    qryCli_RepresentadaOBJETIVO: TZDoubleField;
    qryCli_RepresentadaOBJETIVOPECAS: TZDoubleField;
    qryPedidoItensCODPRODUTO: TZRawStringField;
    qryPedidoItensCODPRODUTO1: TZRawStringField;
    qryPedidoItensCOMISSAOREPRESENTACAO: TZDoubleField;
    qryPedidoItensCOMISSAOTECNICO: TZDoubleField;
    qryPedidoItensCOMISSAOTELEVENDAS: TZDoubleField;
    qryPedidoItensCOMISSAOVENDEDOR: TZDoubleField;
    qryPedidoItensDESCONTO: TStringField;
    qryPedidoItensDESCONTO1: TZDoubleField;
    qryPedidoItensDESCONTO2: TZDoubleField;
    qryPedidoItensDESCONTO3: TZDoubleField;
    qryPedidoItensDESCONTO4: TZDoubleField;
    qryPedidoItensDESCONTO5: TZDoubleField;
    qryPedidoItensDESCONTO6: TZDoubleField;
    qryPedidoItensDESCONTO7: TZDoubleField;
    qryPedidoItensIPI: TZDoubleField;
    qryPedidoItensITEM: TZRawStringField;
    qryPedidoItensNUMEROPEDIDO: TZRawStringField;
    qryPedidoItensQUANTIDADE: TZDoubleField;
    qryPedidoItensTOTAL: TCurrencyField;
    qryPedidoItensVALOR: TZDoubleField;
    qryPedidoItensVALORTABELA: TZDoubleField;
    qryPedidoItensVAL_UNIT: TCurrencyField;
    qryVendedor: TZQuery;
    qryTransportador: TZQuery;
    qryVendedorBAIRRO: TZRawStringField;
    qryVendedorCELULAR: TZRawStringField;
    qryVendedorCEP: TZRawStringField;
    qryVendedorCIDADE: TZRawStringField;
    qryVendedorCODVENDEDOR: TZRawStringField;
    qryVendedorCPF: TZRawStringField;
    qryVendedorDATANACIMENTO: TZDateTimeField;
    qryVendedorEMAIL: TZRawStringField;
    qryVendedorENDERECO: TZRawStringField;
    qryVendedorFAX: TZRawStringField;
    qryVendedorFONE: TZRawStringField;
    qryVendedorHISTORICO: TZBlobField;
    qryVendedorNOME: TZRawStringField;
    qryVendedorRG: TZRawStringField;
    qryVendedorTIPOCELULAR: TZRawStringField;
    qryVendedorUF: TZRawStringField;
    qryTipoCliente: TZQuery;
    qryAtividade: TZQuery;
    qryGrupo: TZQuery;
    qryRegiao: TZQuery;
    qryRepresentada: TZQuery;
    qryProduto: TZQuery;
    qryPedidoCorpoProcura: TZQuery;
    qryCliente: TZQuery;
    qryPedidoCorpo: TZQuery;
    qryPedidoItens: TZQuery;
    qryAuxiliar: TZQuery;
    qrySystem: TZQuery;
    qryUsuario: TZQuery;
    qryObjetivos: TZQuery;
    Query1: TZQuery;
    qryCli_Representada: TZQuery;
    procedure DataModuleCreate(Sender: TObject);
    procedure qryPedidoItensAfterInsert(DataSet: TDataSet);
    procedure qryPedidoItensCalcFields(DataSet: TDataSet);
  private

  public

  end;

var
  dtmSolution: TdtmSolution;

implementation

{$R *.lfm}

{ TdtmSolution }

procedure TdtmSolution.qryPedidoItensAfterInsert(DataSet: TDataSet);
begin
  qryPedidoItensCOMISSAOVENDEDOR.Value := 0;
  qryPedidoItensCOMISSAOREPRESENTACAO.Value := 0;
  qryPedidoItensCOMISSAOTECNICO.Value := 0;
  qryPedidoItensCOMISSAOTELEVENDAS.Value := 0;
  qryPedidoItensIPI.Value := 0;

end;

procedure TdtmSolution.DataModuleCreate(Sender: TObject);
  var
  warq : TextFile;
  wPath : String;
  wLibrary : String;
  begin
     //Application.OnMessage :=ProcessaMsg;
     dbSolution.Connected:= False;
     AssignFile(warq,'config.cfg');
     Reset(warq);
     ReadLn(warq,wpath);
     ReadLn(warq,wLibrary);

     CloseFile(warq);
     dbSolution.Database := wpath;
     dbSolution.LibraryLocation := wLibrary;
     dbSolution.User:= 'SYSDBA';
     dbSolution.Password:= 'masterkey';
     dbSolution.Connected := True;

end;

procedure TdtmSolution.qryPedidoItensCalcFields(DataSet: TDataSet);
var
wvalor : Real;
wdesconto : String;
begin
  inherited;
  wvalor := qryPedidoItensValor.Value;
  wvalor := wvalor - ((wvalor * qryPedidoItensDesconto1.Value)/100);
  wvalor := wvalor - ((wvalor * qryPedidoItensDesconto2.Value)/100);
  wvalor := wvalor - ((wvalor * qryPedidoItensDesconto3.Value)/100);
  wvalor := wvalor - ((wvalor * qryPedidoItensDesconto4.Value)/100);
  wvalor := wvalor - ((wvalor * qryPedidoItensDesconto5.Value)/100);
  wvalor := wvalor - ((wvalor * qryPedidoItensDesconto6.Value)/100);
  wvalor := wvalor - ((wvalor * qryPedidoItensDesconto7.Value)/100);
  qryPedidoItensVal_Unit.Value := wvalor ;
  qryPedidoItensTotal.Value := wvalor * qryPedidoItensQuantidade.Value;


  wdesconto := '';
  if qryPedidoItensDESCONTO1.AsFloat <> 0 then begin
     wdesconto := wdesconto + FloatToStr(qryPedidoItensDesconto1.AsFloat);
  end;
  if qryPedidoItensDESCONTO2.AsFloat <> 0 then begin
     wdesconto := wdesconto +'+'+ FloatToStr(qryPedidoItensDesconto2.AsFloat);
  end;
  if qryPedidoItensDESCONTO3.AsFloat <> 0 then begin
     wdesconto := wdesconto +'+'+ FloatToStr(qryPedidoItensDesconto3.AsFloat);
  end;
  if qryPedidoItensDESCONTO4.AsFloat <> 0 then begin
     wdesconto := wdesconto +'+'+ FloatToStr(qryPedidoItensDesconto4.AsFloat);
  end;
  if qryPedidoItensDESCONTO5.AsFloat <> 0 then begin
     wdesconto := wdesconto +'+'+ FloatToStr(qryPedidoItensDesconto5.AsFloat);
  end;
  if qryPedidoItensDESCONTO6.AsFloat <> 0 then begin
     wdesconto := wdesconto +'+'+ FloatToStr(qryPedidoItensDesconto6.AsFloat);
  end;
  if qryPedidoItensDESCONTO7.AsFloat <> 0 then begin
     wdesconto := wdesconto +'+'+ FloatToStr(qryPedidoItensDesconto7.AsFloat);
  end;
  qryPedidoItensDESCONTO.Value := wdesconto;

end;

end.

