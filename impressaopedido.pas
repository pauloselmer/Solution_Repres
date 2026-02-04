unit ImpressaoPedido;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, DB, Forms, Controls, Graphics, Dialogs, ZDataset, RLReport,
  RLPDFFilter;

type

  { TfrmImpressaoPedido }

  TfrmImpressaoPedido = class(TForm)
    RLBand1: TRLBand;
    RLBand2: TRLBand;
    RLBand3: TRLBand;
    RLBand4: TRLBand;
    RLDBText1: TRLDBText;
    RLDBText10: TRLDBText;
    RLDBText11: TRLDBText;
    RLDBText12: TRLDBText;
    RLDBText13: TRLDBText;
    RLDBText14: TRLDBText;
    RLDBText15: TRLDBText;
    RLDBText16: TRLDBText;
    RLDBText17: TRLDBText;
    RLDBText18: TRLDBText;
    RLDBText19: TRLDBText;
    RLDBText2: TRLDBText;
    RLDBText20: TRLDBText;
    RLDBText21: TRLDBText;
    RLDBText22: TRLDBText;
    RLDBText23: TRLDBText;
    RLDBText24: TRLDBText;
    RLDBText25: TRLDBText;
    RLDBText26: TRLDBText;
    RLDBText27: TRLDBText;
    RLDBText28: TRLDBText;
    RLDBText29: TRLDBText;
    RLDBText3: TRLDBText;
    RLDBText30: TRLDBText;
    RLDBText31: TRLDBText;
    RLDBText32: TRLDBText;
    RLDBText33: TRLDBText;
    RLDBText34: TRLDBText;
    RLDBText35: TRLDBText;
    RLDBText36: TRLDBText;
    RLDBText37: TRLDBText;
    RLDBText38: TRLDBText;
    RLDBText39: TRLDBText;
    RLDBText4: TRLDBText;
    RLDBText40: TRLDBText;
    RLDBText41: TRLDBText;
    RLDBText42: TRLDBText;
    RLDBText43: TRLDBText;
    RLDBText5: TRLDBText;
    RLDBText6: TRLDBText;
    RLDBText7: TRLDBText;
    RLDBText8: TRLDBText;
    RLDBText9: TRLDBText;
    rlImpressaoPedido: TRLReport;
    RLLabel1: TRLLabel;
    RLLabel10: TRLLabel;
    RLLabel11: TRLLabel;
    RLLabel12: TRLLabel;
    RLLabel13: TRLLabel;
    RLLabel14: TRLLabel;
    RLLabel15: TRLLabel;
    RLLabel16: TRLLabel;
    RLLabel17: TRLLabel;
    RLLabel18: TRLLabel;
    RLLabel19: TRLLabel;
    RLLabel2: TRLLabel;
    RLLabel20: TRLLabel;
    RLLabel21: TRLLabel;
    RLLabel22: TRLLabel;
    RLLabel23: TRLLabel;
    RLLabel24: TRLLabel;
    RLLabel25: TRLLabel;
    RLLabel26: TRLLabel;
    RLLabel27: TRLLabel;
    RLLabel28: TRLLabel;
    RLLabel29: TRLLabel;
    RLLabel3: TRLLabel;
    RLLabel30: TRLLabel;
    RLLabel31: TRLLabel;
    RLLabel32: TRLLabel;
    RLLabel33: TRLLabel;
    RLLabel34: TRLLabel;
    RLLabel35: TRLLabel;
    RLLabel36: TRLLabel;
    RLLabel37: TRLLabel;
    RLLabel38: TRLLabel;
    RLLabel39: TRLLabel;
    RLLabel4: TRLLabel;
    RLLabel5: TRLLabel;
    RLLabel6: TRLLabel;
    RLLabel7: TRLLabel;
    RLLabel8: TRLLabel;
    RLLabel9: TRLLabel;
    RLPDFFilter1: TRLPDFFilter;
    rlpTitulo: TRLPanel;
    rlpRepresentada: TRLPanel;
    rlpEndereco: TRLPanel;
    rlpTransportador: TRLPanel;
    rlpPagamento: TRLPanel;
    procedure FormCreate(Sender: TObject);
  private

  public
    wNumeroPedido : String;

  end;

var
  frmImpressaoPedido: TfrmImpressaoPedido;

implementation
Uses
  DataModule,Principal;

{$R *.lfm}

{ TfrmImpressaoPedido }

procedure TfrmImpressaoPedido.FormCreate(Sender: TObject);
begin


  with DataModule.dtmSolution.qryCliente do
  begin
      Close;
      Sql.Clear;
      Sql.Add('SELECT * FROM CLIENTE WHERE CODCLIENTE = '+
                      chr(39)+DataModule.dtmSolution.qryPedidoCorpo.FieldByName('CODCLIENTE').AsString+CHR(39));
      Open;
  end;
  with DataModule.dtmSolution.qryRepresentada do
  begin
      Close;
      Sql.Clear;
      Sql.Add('SELECT * FROM REPRESENTADA WHERE CODREPRESENTADA = '+
                      chr(39)+DataModule.dtmSolution.qryPedidoCorpo.FieldByName('CODREPRESENTADA').AsString+CHR(39));
      Open;
  end;
  with DataModule.dtmSolution.qryVendedor do
  begin
      Close;
      Sql.Clear;
      Sql.Add('SELECT * FROM VENDEDOR WHERE CODVENDEDOR = '+
                      chr(39)+DataModule.dtmSolution.qryPedidoCorpo.FieldByName('CODVENDEDOR').AsString+CHR(39));
      Open;
  end;

  with DataModule.dtmSolution.qryTransportador do
  begin
      Close;
      Sql.Clear;
      Sql.Add('SELECT * FROM TRANSPORTADOR WHERE CODTRANSPORTADOR = '+
                      chr(39)+DataModule.dtmSolution.qryPedidoCorpo.FieldByName('CODTRANSPORTADOR').AsString+CHR(39));
      Open;
  end;

end;

end.

