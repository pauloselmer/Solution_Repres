unit relacaopedidos;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, ExtCtrls, StdCtrls,
  CheckLst, MaskEdit, DBGrids, Buttons, JvXPButtons, help_vendedor, Help_Cidade,
  help_regiao, help_atividade, help_tipocliente, help_cliente, RLReport,
  RLRichText, fppdf, fpttf,ShellAPI;

type

  { TfrmRelacaoPedidos }

  TfrmRelacaoPedidos = class(TForm)
    btGerarExcel: TJvXPButton;
    btGerarRelatorio: TJvXPButton;
    btSair: TJvXPButton;
    cbxStatusPedido: TComboBox;
    DBGrid1: TDBGrid;
    edCodAtividade: TEdit;
    edCodCidade: TEdit;
    edCodCliente: TEdit;
    edCodVendedor: TEdit;
    edCodVendedor1: TEdit;
    edDDD: TEdit;
    edRegiao: TEdit;
    edTipoCliente: TEdit;
    frmHelpAtividade1: TfrmHelpAtividade;
    frmHelpCidade1: TfrmHelpCidade;
    frmHelpCliente1: TfrmHelpCliente;
    frmHelpRegiao1: TfrmHelpRegiao;
    frmHelpTipoCliente1: TfrmHelpTipoCliente;
    frmHelpVendedor1: TfrmHelpVendedor;
    frmHelpVendedor2: TfrmHelpVendedor;
    Label1: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    lbNomeAtividade: TLabel;
    lbNomeCidade: TLabel;
    lbNomeCliente: TLabel;
    lbNomeRegiao: TLabel;
    lbNomeTipoCliente: TLabel;
    lbNomeVendedor: TLabel;
    lbNomeVendedor1: TLabel;
    lbxQuebra1: TListBox;
    lbxQuebra2: TListBox;
    medDataFim: TMaskEdit;
    medDataInicio: TMaskEdit;
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    sbHelpAtividade: TSpeedButton;
    sbHelpCidade: TSpeedButton;
    sbHelpCliente: TSpeedButton;
    sbHelpRegiao: TSpeedButton;
    sbHelpTipoCliente: TSpeedButton;
    sbHelpVendedor: TSpeedButton;
    sbHelpVendedor1: TSpeedButton;
    procedure btGerarExcelClick(Sender: TObject);
    procedure btGerarRelatorioClick(Sender: TObject);
    procedure btSairClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var CloseAction: TCloseAction);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    function GeraRelatorio(aDestino : String): Boolean;

  public

  end;

var
  frmRelacaoPedidos: TfrmRelacaoPedidos;

implementation
uses
  DataModule,ComObj;

{$R *.lfm}

{ TfrmRelacaoPedidos }
function TfrmRelacaoPedidos.GeraRelatorio(aDestino : String): Boolean;
var
wquebra1  : String;
wquebra1A : String;
wquebra1B : String;
wquebra2  : String;
wquebra2A : String;
wquebra2B : String;
wTot1Mercadoria : Real;
wTot1IPI        : Real;
wTot1Pedido     : Real;
wTot2Mercadoria : Real;
wTot2IPI        : Real;
wTot2Pedido     : Real;
wTot3Mercadoria : Real;
wTot3IPI        : Real;
wTot3Pedido     : Real;
wnovo           : Integer;
FontID, FontBoldID: Integer;
Document: TPDFDocument;
Section: TPDFSection;
Page: TPDFPage;
wlinha : Integer;
wcoluna : integer;
planilha : variant;
valorcampo : string;

begin
   if lbxQuebra1.ItemIndex = 0 then
   begin
      wquebra1 := 'B.CIDADE';
      wquebra1B := 'CIDADE';
   end else if lbxQuebra1.ItemIndex = 1 then
   begin
      wquebra1 := 'A.CODVENDEDOR';
      wquebra1B := 'CODVENDEDOR';
   end else if lbxQuebra1.ItemIndex = 2 then
   begin
      wquebra1 := 'A.CODREPRESENTADA';
      wquebra1B := 'CODREPRESENTADA';
   end else if lbxQuebra1.ItemIndex = 3 then
   begin
      wquebra1 := 'C.REGIAO';
      wquebra1B := 'REGIAO';
   end;

   if lbxQuebra2.ItemIndex = 0 then
   begin
      wquebra2 := 'B.CIDADE';
      wquebra2B := 'CIDADE';
   end else if lbxQuebra2.ItemIndex = 1 then
   begin
      wquebra2 := 'A.CODVENDEDOR';
      wquebra2B := 'CODVENDEDOR';
   end else if lbxQuebra2.ItemIndex = 2 then
   begin
      wquebra2 := 'A.CODREPRESENTADA';
      wquebra2B := 'CODREPRESENTADA';
   end else if lbxQuebra2.ItemIndex = 3 then
   begin
      wquebra2 := 'C.REGIAO';
      wquebra2B:= 'REGIAO';
   end;

   with DataModule.dtmSolution.qryPedidoCorpo do
   begin
      Close;
      Sql.Clear;
      Sql.Add('SELECT A.*,B.CODCLIENTE,B.RAZAOSOCIAL,B.NOMEFANTASIA,B.COD_CIDADE,B.CIDADE,C.COD_CIDADE,C.DESCRICAO,C.REGIAO,D.CODVENDEDOR,D.NOME,E.CODREPRESENTADA,E.NOME,F.REGIAO,F.DESCRICAO');
      Sql.Add('FROM PEDIDOCORPO A');
      Sql.Add('INNER JOIN CLIENTE B                 ON A.CODCLIENTE=B.CODCLIENTE');
      Sql.Add('INNER JOIN CIDADE C                  ON B.COD_CIDADE=C.COD_CIDADE');
      Sql.Add('INNER JOIN VENDEDOR D                ON A.CODVENDEDOR = D.CODVENDEDOR');
      Sql.Add('INNER JOIN REPRESENTADA E            ON A.CODREPRESENTADA=E.CODREPRESENTADA');
      Sql.Add('INNER JOIN REGIAO F                  ON C.REGIAO=F.REGIAO');
      Sql.Add(' WHERE A.DATAPEDIDO >='+ chr(39)+copy(medDataInicio.Text,3,2)+'-'+copy(medDataInicio.Text,1,2)+'-'+copy(medDataInicio.Text,5,4)+chr(39)+
              ' AND A.DATAPEDIDO <=' + chr(39)+copy(medDataFim.Text,3,2)+'-'+copy(medDataFim.Text,1,2)+'-'+copy(medDataFim.Text,5,4)+chr(39));
      if cbxStatusPedido.ItemIndex = 0 then
      begin
         Sql.Add(' AND A.STATUS_PEDIDO = '+chr(39)+'Pedido'+CHR(39));
      end else if cbxStatusPedido.ItemIndex = 1 then
      begin
         Sql.Add(' AND A.STATUS_PEDIDO = '+chr(39)+'Orcamento'+CHR(39));
      end else if cbxStatusPedido.ItemIndex = 2 then
      begin
         Sql.Add(' AND A.STATUS_PEDIDO = '+chr(39)+'Pedido Perdido'+CHR(39));
      end;

      if frmHelpVendedor1.edCodVendedor.Text <> '' then
      begin
         Sql.Add(' AND A.CODVENDEDOR = '+chr(39)+frmHelpVendedor1.edCodVendedor.Text+CHR(39));
      end;

      if frmHelpTipoCliente1.edTipoCliente.Text <> '' then
      begin
         Sql.Add(' AND B.TIPOCLIENTE = '+chr(39)+frmHelpTipoCliente1.edTipoCliente.Text+CHR(39));
      end;

      if edDDD.Text <> '' then
      begin
         Sql.Add(' AND SUBSTRING(B.FONE FROM 1 FOR 2) ='+chr(39)+edDDD.Text+CHR(39));
      end;

      if frmHelpAtividade1.edCodAtividade.Text <> '' then
      begin
         Sql.Add(' AND B.CODATIVIDADE = '+chr(39)+frmHelpAtividade1.edCodAtividade.Text+CHR(39));
      end;

      if frmHelpVendedor2.edCodVendedor.Text <> '' then
      begin
         Sql.Add(' AND A.CODTELEVENDAS = '+chr(39)+frmHelpVendedor2.edCodVendedor.Text+CHR(39));
      end;

      DataModule.dtmSolution.qryRepresentada.First;
      wnovo := 0;
      while DataModule.dtmSolution.qryRepresentada.Eof = False do
      begin
         if DataModule.dtmSolution.qryRepresentada.FieldByName('chek').AsString = 'X' then
         begin
            if wnovo = 0 then
            begin
               Sql.Add('AND ( ');
               wnovo := 1;
            end else
            begin
               Sql.Add(' OR ');
            end;
            Sql.Add(' A.CODREPRESENTADA = '+chr(39)+DataModule.dtmSolution.qryRepresentada.FieldByName('CODREPRESENTADA').AsString+chr(39));
         end;
         DataModule.dtmSolution.qryRepresentada.Next;
      end;
      if wnovo = 1 then
      begin
         Sql.Add(' )');
      end;

      if frmHelpCidade1.edCodCidade.Text <> '' then
      begin
         Sql.Add(' AND COD_CIDADE = '+chr(39)+frmHelpCidade1.edCodCidade.Text+chr(39));
      end;
      if frmHelpRegiao1.edRegiao.Text <> '' then
      begin
         Sql.Add(' AND C.REGIAO = '+chr(39)+frmHelpRegiao1.edRegiao.Text+chr(39));
      end;
      Sql.Add('ORDER BY '+wquebra1+','+wquebra2+',B.RAZAOSOCIAL');
      Open;
   end;

   if aDestino = 'XLS' then
   begin
      // rotina para gerar o excel
      //
      planilha:= CreateoleObject('Excel.Application');
      planilha.WorkBooks.add(1);
      planilha.caption := 'Exportando dados do dbGrid, dataset ou query para o Excel';
      planilha.visible := true;

      DataModule.dtmSolution.qryPedidoCorpo.First;
      for wlinha := 0 to DataModule.dtmSolution.qryPedidoCorpo.RecordCount - 1 do
      begin
         for wcoluna := 1 to DataModule.dtmSolution.qryPedidoCorpo.FieldCount do
         begin
            valorcampo := DataModule.dtmSolution.qryPedidoCorpo.Fields[wcoluna - 1].AsString;
            planilha.cells[wlinha + 2,wcoluna] := valorCampo;
         end;
         DataModule.dtmSolution.qryPedidoCorpo.Next;
      end;
      for wcoluna := 1 to DataModule.dtmSolution.qryPedidoCorpo.FieldCount do
      begin
         valorcampo := DataModule.dtmSolution.qryPedidoCorpo.Fields[wcoluna - 1].DisplayLabel;
         planilha.cells[1,wcoluna] := valorcampo;
      end;
      planilha.columns.Autofit;
      exit;    // interrompe a execução e retona
   end;





   Document := TPDFDocument.Create(nil);
   Document.FontDirectory := 'C:\Windows\Fonts';
   Document.Options := Document.Options + [poPageOriginAtTop, poNoEmbeddedFonts];
   Document.StartDocument;
   FontID := Document.AddFont('cour.ttf', 'Courier New');
   FontBoldID := Document.AddFont('cour.ttf', 'Courier New Bold');
     //FontBoldID := Document.AddFont('arialbd.ttf', 'Arial Bold');

   Section := Document.Sections.AddSection;

   Page := Document.Pages.AddPage;
   Section.AddPage(Page);
   //rdPrint1.OnNewPage := Cabec501;
   //wpag := 0;
   wlinha := 15;
   Page.SetFont(FontBoldID, 07);
   Page.WriteText(05, wlinha, Format('%-122s',
       ['Relatório de Listagem de Pedidos'] ));
   wlinha := wlinha + 5;

   Page.SetFont(FontID, 07);
   Page.WriteText(05, wlinha, Format('%-13s %-10s %-50s %-10s %13s %13s %13s', [
                 'Pedido',
                 'P.Vendedor',
                 'Razão Social',
                 'Data',
                 'Tot.Merc.',
                 'Tot.IPI',
                 'Tot.Pedido' ] ));
   wlinha := wlinha + 5;
   Page.WriteText(05, wlinha, Format('%-122s',
                         ['--------------------------------------------------------------------------------------------------------------------------'] ));
   wlinha := wlinha + 5;


      //rdPrint1.abrir;
      //rdPrint1.setup;

   DataModule.dtmSolution.qryPedidoCorpo.First;
   wTot3Mercadoria := 0;
   wTot3IPI        := 0;
   wTot3Pedido     := 0;
   while DataModule.dtmSolution.qryPedidoCorpo.Eof = False do
   begin
      //if wlinha > 60 then
      //begin
         //rdPrint1.NovaPagina;
      //end;
      if lbxQuebra1.ItemIndex = 0 then
      begin
         Page.SetFont(FontBoldID, 09);
         Page.WriteText(05, wlinha, DataModule.dtmSolution.qryPedidoCorpo.FieldByName('DESCRICAO').AsString);
           //rdPrint1.ImpF(wlinha,01,qryPedidoCorpoDESCRICAO.AsString,[negrito]);
      end else if lbxQuebra1.ItemIndex = 1 then
      begin
          with DataModule.dtmSolution.qryObjetivos do
          begin
              Close;
              Sql.Clear;
              Sql.Add('SELECT SUM(OBJETIVO) FROM OBJETIVOS');
              Sql.Add('WHERE CODVENDEDOR = '+CHR(39)+DataModule.dtmSolution.qryPedidoCorpo.FieldByName('CODVENDEDOR').AsString+CHR(39));
              Sql.Add(' AND MES_ANO >= '+chr(39)+copy(medDataInicio.Text,3,2)+'-01-'+copy(medDataInicio.Text,5,4)+chr(39));
              Sql.Add(' AND MES_ANO <= '+chr(39)+copy(medDataFim.Text,3,2)+'-01-'+copy(medDataFim.Text,5,4)+chr(39));
              Open;
          end;

          Page.SetFont(FontBoldID, 09);
          Page.WriteText(05, wlinha, Format('%-60s %-8s %10f',
                            [DataModule.dtmSolution.qryPedidoCorpo.FieldByName('NOME').AsString,'Objet.:',
                             DataModule.dtmSolution.qryObjetivos.FieldByName('SUM').AsFloat]));


              //rdPrint1.ImpF(wlinha,01,qryPedidoCorpoNOME.AsString,[negrito]);
              //rdPrint1.Impf(wlinha,60,'Objet.:',[negrito]);
              //rdPrint1.ImpF(wlinha,80 - length(FormatFloat('###,##0.00',qryObjetivo.FieldByName('SUM').AsFloat)),FormatFloat('###,##0.00',qryObjetivo.FieldByName('SUM').AsFloat),[negrito]);
      end else if lbxQuebra1.ItemIndex = 2 then
      begin
              with DataModule.dtmSolution.qryObjetivos do
              begin
                   Close;
                   Sql.Clear;
                   Sql.Add('SELECT SUM(OBJETIVO) FROM OBJETIVOS');
                   Sql.Add('WHERE CODREPRESENTADA = '+CHR(39)+DataModule.dtmSolution.qryPedidoCorpo.FieldByName('CODREPRESENTADA').AsString+CHR(39));
                   Sql.Add(' AND MES_ANO >= '+chr(39)+copy(medDataInicio.Text,3,2)+'-01-'+copy(medDataInicio.Text,5,4)+chr(39));
                   Sql.Add(' AND MES_ANO <= '+chr(39)+copy(medDataFim.Text,3,2)+'-01-'+copy(medDataFim.Text,5,4)+chr(39));
                   Open;
              end;

              Page.SetFont(FontBoldID, 09);
              Page.WriteText(05, wlinha, Format('%-60s %-8s %10f',
                  [DataModule.dtmSolution.qryPedidoCorpo.FieldByName('NOME_1').AsString,'Objet.:',
                    DataModule.dtmSolution.qryObjetivos.FieldByName('SUM').AsFloat]));

              //rdPrint1.ImpF(wlinha,01,qryPedidoCorpoNOME_1.AsString,[negrito]);
              //rdPrint1.Impf(wlinha,60,'Objet.:',[negrito]);
              //rdPrint1.ImpF(wlinha,80 - length(FormatFloat('###,##0.00',qryObjetivo.FieldByName('SUM').AsFloat)),FormatFloat('###,##0.00',qryObjetivo.FieldByName('SUM').AsFloat),[negrito]);
      end else if lbxQuebra1.ItemIndex = 3 then
      begin
              Page.SetFont(FontBoldID, 09);
              Page.WriteText(05, wlinha, DataModule.dtmSolution.qryPedidoCorpo.FieldByName('DESCRICAO_1').AsString);

              //rdPrint1.ImpF(wlinha,01,qryPedidoCorpoDESCRICAO_1.AsString,[negrito]);
      end;
      wlinha:= wlinha + 5;
      wquebra1A := DataModule.dtmSolution.qryPedidoCorpo.FieldByName(wquebra1B).AsString;
      wTot2Mercadoria := 0;
      wTot2IPI        := 0;
      wTot2Pedido     := 0;
      while (DataModule.dtmSolution.qryPedidoCorpo.Eof = False) and
            (DataModule.dtmSolution.qryPedidoCorpo.FieldByName(wquebra1B).AsString = wquebra1A) do
      begin
         //if wlinha > 60 then
         //begin
         //   //rdPrint1.NovaPagina;
         //end;
         if lbxQuebra2.ItemIndex = 0 then
         begin
             Page.SetFont(FontBoldID, 09);
             Page.WriteText(05, wlinha, DataModule.dtmSolution.qryPedidoCorpo.FieldByName('DESCRICAO').AsString);
                   //rdPrint1.ImpF(wlinha,05,qryPedidoCorpoDESCRICAO.AsString,[negrito]);
         end else if lbxQuebra2.ItemIndex = 1 then
         begin
             with DataModule.dtmSolution.qryObjetivos do
             begin
                 Close;
                 Sql.Clear;
                 Sql.Add('SELECT SUM(OBJETIVO) FROM OBJETIVOS');
                 Sql.Add('WHERE CODVENDEDOR = '+CHR(39)+DataModule.dtmSolution.qryPedidoCorpo.FieldByName('CODVENDEDOR').AsString +CHR(39));
                 if lbxQuebra1.ItemIndex = 2 then
                    Sql.Add(' AND CODREPRESENTADA = '+CHR(39)+DataModule.dtmSolution.qryPedidoCorpo.FieldByName('CODREPRESENTADA').AsString+CHR(39));
                 Sql.Add(' AND MES_ANO >= '+chr(39)+copy(medDataInicio.Text,3,2)+'-01-'+copy(medDataInicio.Text,5,4)+chr(39));
                 Sql.Add(' AND MES_ANO <= '+chr(39)+copy(medDataFim.Text,3,2)+'-01-'+copy(medDataFim.Text,5,4)+chr(39));
                 Open;
             end;
             Page.SetFont(FontBoldID, 09);
             Page.WriteText(05, wlinha, Format('%-60s %-8s %10f',
                                   [DataModule.dtmSolution.qryPedidoCorpo.FieldByName('NOME').AsString,'Objet.:',
                                    DataModule.dtmSolution.qryObjetivos.FieldByName('SUM').AsFloat]));

                   //rdPrint1.ImpF(wlinha,05,qryPedidoCorpoNOME.AsString,[negrito]);
                   //rdPrint1.Impf(wlinha,60,'Objet.:',[negrito]);
                   //rdPrint1.ImpF(wlinha,80 - length(FormatFloat('###,##0.00',qryObjetivo.FieldByName('SUM').AsFloat)),FormatFloat('###,##0.00',qryObjetivo.FieldByName('SUM').AsFloat),[negrito]);
         end else if lbxQuebra2.ItemIndex = 2 then
         begin
             with DataModule.dtmSolution.qryObjetivos do
             begin
                  Close;
                  Sql.Clear;
                  Sql.Add('SELECT SUM(OBJETIVO) FROM OBJETIVOS');
                  Sql.Add('WHERE CODREPRESENTADA = '+CHR(39)+DataModule.dtmSolution.qryPedidoCorpo.FieldByName('CODREPRESENTADA').AsString+CHR(39));
                  if lbxQuebra1.ItemIndex = 1 then
                     Sql.Add(' AND CODVENDEDOR = '+CHR(39)+DataModule.dtmSolution.qryPedidoCorpo.FieldByName('CODVENDEDOR').AsString +CHR(39));
                  Sql.Add(' AND MES_ANO >= '+chr(39)+copy(medDataInicio.Text,3,2)+'-01-'+copy(medDataInicio.Text,5,4)+chr(39));
                  Sql.Add(' AND MES_ANO <= '+chr(39)+copy(medDataFim.Text,3,2)+'-01-'+copy(medDataFim.Text,5,4)+chr(39));
                  Open;
             end;
             Page.SetFont(FontBoldID, 09);
             Page.WriteText(05, wlinha, Format('%-60s %-8s %10f',
                                [DataModule.dtmSolution.qryPedidoCorpo.FieldByName('NOME_1').AsString,'Objet.:',
                                 DataModule.dtmSolution.qryObjetivos.FieldByName('SUM').AsFloat]));

                   //rdPrint1.ImpF(wlinha,05,qryPedidoCorpoNOME_1.AsString,[negrito]);
                   //rdPrint1.Impf(wlinha,60,'Objet.:',[negrito]);
                   //rdPrint1.ImpF(wlinha,80 - length(FormatFloat('###,##0.00',qryObjetivo.FieldByName('SUM').AsFloat)),FormatFloat('###,##0.00',qryObjetivo.FieldByName('SUM').AsFloat),[negrito]);
         end else if lbxQuebra2.ItemIndex = 3 then
         begin
                   Page.SetFont(FontBoldID, 09);
                   Page.WriteText(05, wlinha, DataModule.dtmSolution.qryPedidoCorpo.FieldByName('DESCRICAO_1').AsString);
                   //rdPrint1.ImpF(wlinha,05,qryPedidoCorpoDESCRICAO_1.AsString,[negrito]);
         end;
         wlinha:= wlinha + 5;
         wquebra2A := DataModule.dtmSolution.qryPedidoCorpo.FieldByName(wquebra2B).AsString;
         wTot1Mercadoria := 0;
         wTot1IPI        := 0;
         wTot1Pedido     := 0;
         while (DataModule.dtmSolution.qryPedidoCorpo.Eof = False) and
            (DataModule.dtmSolution.qryPedidoCorpo.FieldByName(wquebra1B).AsString = wquebra1A) and
            (DataModule.dtmSolution.qryPedidoCorpo.FieldByName(wquebra2B).AsString = wquebra2A) do
         begin
            //if wlinha > 60 then
            //begin
            //   //rdPrint1.NovaPagina;
            //end;
            if wlinha > 270 then
            begin
                Page := Document.Pages.AddPage;
                Section.AddPage(Page);
                wlinha := 15;
            end;
            Page.SetFont(FontID, 07);
            Page.WriteText(05, wlinha, Format('%-13s %-10s %-50s %-10s %13s %13s %13s',
                       [ DataModule.dtmSolution.qryPedidoCorpo.FieldByName('NUMEROPEDIDO').AsString,
                           DataModule.dtmSolution.qryPedidoCorpo.FieldByName('PEDIDOVENDEDOR').AsString,
                           DataModule.dtmSolution.qrypedidoCorpo.FieldByName('RAZAOSOCIAL').AsString,
                           DateToStr(DataModule.dtmSolution.qryPedidoCorpo.FieldByName('DATAPEDIDO').AsDateTime),
                           FormatFloat('###,##0.00',DataModule.dtmSolution.qryPedidoCorpo.FieldByName('TOTALMERCADORIA').AsFloat),
                           FormatFloat('###,##0.00',DataModule.dtmSolution.qryPedidoCorpo.FieldByName('TOTALIPI').AsFloat),
                           FormatFloat('###,##0.00',DataModule.dtmSolution.qryPedidoCorpo.FieldByName('TOTALPEDIDO').AsFloat)] ));

                           //rdPrint1.Imp(wlinha,001,qryPedidoCorpoNUMEROPEDIDO.AsString);
                           //rdPrint1.Imp(wlinha,014,qryPedidoCorpoPEDIDOVENDEDOR.AsString);
                           //rdPrint1.Imp(wlinha,024,qrypedidoCorpoRAZAOSOCIAL.AsString);
                           //rdPrint1.Imp(wlinha,065,DateToStr(qryPedidoCorpoDATAPEDIDO.AsDateTime));
                           //rdprint1.Imp(wlinha,086 - length(FormatFloat('###,##0.00',qryPedidoCorpoTOTALMERCADORIA.AsFloat)),FormatFloat('###,##0.00',qryPedidoCorpoTOTALMERCADORIA.AsFloat));
            //rdprint1.Imp(wlinha,098 - length(FormatFloat('###,##0.00',qryPedidoCorpoTOTALIPI.AsFloat)),FormatFloat('###,##0.00',qryPedidoCorpoTOTALIPI.AsFloat));
            //rdprint1.Imp(wlinha,113 - length(FormatFloat('###,##0.00',qryPedidoCorpoTOTALPEDIDO.AsFloat)),FormatFloat('###,##0.00',qryPedidoCorpoTOTALPEDIDO.AsFloat));
            wlinha:= wlinha + 5;
            wTot3Mercadoria := wTot3Mercadoria + DataModule.dtmSolution.qryPedidoCorpo.FieldByName('TOTALMERCADORIA').AsFloat;
            wTot3IPI        := wTot3IPI + DataModule.dtmSolution.qryPedidoCorpo.FieldByName('TOTALIPI').AsFloat;
            wTot3Pedido     := wTot3Pedido + DataModule.dtmSolution.qryPedidoCorpo.FieldByName('TOTALPEDIDO').AsFloat;
            wTot2Mercadoria := wTot2Mercadoria + DataModule.dtmSolution.qryPedidoCorpo.FieldByName('TOTALMERCADORIA').AsFloat;
            wTot2IPI        := wTot2IPI + DataModule.dtmSolution.qryPedidoCorpo.FieldByName('TOTALIPI').AsFloat;
            wTot2Pedido     := wTot2Pedido + DataModule.dtmSolution.qryPedidoCorpo.FieldByName('TOTALPEDIDO').AsFloat;
            wTot1Mercadoria := wTot1Mercadoria + DataModule.dtmSolution.qryPedidoCorpo.FieldByName('TOTALMERCADORIA').AsFloat;
            wTot1IPI        := wTot1IPI + DataModule.dtmSolution.qryPedidoCorpo.FieldByName('TOTALIPI').AsFloat;
            wTot1Pedido     := wTot1Pedido + DataModule.dtmSolution.qryPedidoCorpo.FieldByName('TOTALPEDIDO').AsFloat;
            DataModule.dtmSolution.qryPedidoCorpo.Next;
         end;
         Page.SetFont(FontID, 07);
         Page.WriteText(05, wlinha, Format('%-13s %-10s %-50s %-10s %13s %13s %13s',['','',
                           'Total '+lbxQuebra2.Items[lbxQuebra2.ItemIndex],
                           '',
                           FormatFloat('#,###,##0.00',wTot1Mercadoria),
                           FormatFloat('#,###,##0.00',wTot1IPI),
                           FormatFloat('#,###,##0.00',wTot1Pedido)] ));



         //rdPrint1.Imp(wlinha,030,'Total '+lbxQuebra2.Items[lbxQuebra2.ItemIndex]);
         //rdprint1.Imp(wlinha,086 - length(FormatFloat('#,###,##0.00',wTot1Mercadoria)),FormatFloat('#,###,##0.00',wTot1Mercadoria));
         //rdprint1.Imp(wlinha,098 - length(FormatFloat('#,###,##0.00',wTot1IPI))       ,FormatFloat('#,###,##0.00',wTot1IPI));
         //rdprint1.Imp(wlinha,113 - length(FormatFloat('#,###,##0.00',wTot1Pedido))    ,FormatFloat('#,###,##0.00',wTot1Pedido));
         wlinha:= wlinha+ 5;
      end;
      Page.SetFont(FontID, 07);
      Page.WriteText(05, wlinha, Format('%-13s %-10s %-50s %-10s %13s %13s %13s',['','',
                         'Total '+lbxQuebra1.Items[lbxQuebra1.ItemIndex],
                         '',
                         FormatFloat('#,###,##0.00',wTot2Mercadoria),
                         FormatFloat('#,###,##0.00',wTot2IPI),
                         FormatFloat('#,###,##0.00',wTot2Pedido)] ));
      wlinha := wlinha + 5;

      //rdPrint1.Imp(wlinha,030,'Total '+lbxQuebra1.Items[lbxQuebra1.ItemIndex]);
      //rdprint1.Imp(wlinha,086 - length(FormatFloat('#,###,##0.00',wTot2Mercadoria)),FormatFloat('#,###,##0.00',wTot2Mercadoria));
      //rdprint1.Imp(wlinha,098 - length(FormatFloat('#,###,##0.00',wTot2IPI))       ,FormatFloat('#,###,##0.00',wTot2IPI));
      //rdprint1.Imp(wlinha,113 - length(FormatFloat('#,###,##0.00',wTot2Pedido))    ,FormatFloat('#,###,##0.00',wTot2Pedido));
      //wlinha:= 64;
   end;
   Page.SetFont(FontID, 07);
   Page.WriteText(05, wlinha, Format('%-13s %-10s %-50s %-10s %13s %13s %13s',['','',
                      'Total Geral',
                      '',
                      FormatFloat('#,###,##0.00',wTot3Mercadoria),
                      FormatFloat('#,###,##0.00',wTot3IPI),
                      FormatFloat('#,###,##0.00',wTot3Pedido)] ));
   wlinha := wlinha + 5;
   //rdPrint1.Imp(wlinha,030,'Total Geral');
   //rdprint1.Imp(wlinha,086 - length(FormatFloat('#,###,##0.00',wTot3Mercadoria)),FormatFloat('#,###,##0.00',wTot3Mercadoria));
   //rdprint1.Imp(wlinha,098 - length(FormatFloat('#,###,##0.00',wTot3IPI))       ,FormatFloat('#,###,##0.00',wTot3IPI));
   //rdprint1.Imp(wlinha,113 - length(FormatFloat('#,###,##0.00',wTot3Pedido))    ,FormatFloat('#,###,##0.00',wTot3Pedido));
   //rdPrint1.Fechar;
   DataModule.dtmSolution.qryPedidoCorpo.Close;


   Document.SaveToFile('C:\FONTES\teste\output.pdf');
   ShellExecute(handle,nil,pchar('C:\FONTES\teste\output.pdf'),'','',1);



end;





procedure TfrmRelacaoPedidos.btGerarRelatorioClick(Sender: TObject);
begin
  frmRelacaoPedidos.GeraRelatorio('PDF');
end;

procedure TfrmRelacaoPedidos.btGerarExcelClick(Sender: TObject);
begin
  frmRelacaoPedidos.GeraRelatorio('XLS');
end;

procedure TfrmRelacaoPedidos.btSairClick(Sender: TObject);
begin
  Close;
end;

procedure TfrmRelacaoPedidos.FormClose(Sender: TObject;
  var CloseAction: TCloseAction);
begin
  CloseAction:= CaFree;
end;

procedure TfrmRelacaoPedidos.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
  CanClose := True;
end;

procedure TfrmRelacaoPedidos.FormCreate(Sender: TObject);
begin
  frmHelpVendedor2.Label1.Caption:='Televendas';
end;

procedure TfrmRelacaoPedidos.FormShow(Sender: TObject);
begin
  DataModule.dtmSolution.qryRepresentada.Open;
end;

end.

