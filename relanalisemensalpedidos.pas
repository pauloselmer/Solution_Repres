unit RelAnaliseMensalPedidos;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, StdCtrls, MaskEdit,
  ExtCtrls, DBGrids, ComCtrls, EditBtn, ZDataset, help_regiao, help_vendedor,
  help_tipocliente, help_atividade, Help_Cidade, JvXPButtons,
  JvStringListToHtml, rxtooledit, ShellAPI;

type

  { TfrmRelAnaliseMensalPedidos }

  TfrmRelAnaliseMensalPedidos = class(TForm)
    btGerarRelatorio: TJvXPButton;
    btGerarExcel: TJvXPButton;
    btSair: TJvXPButton;
    cbxTotais: TComboBox;
    DBGrid1: TDBGrid;
    deLocalRelatorio: TDirectoryEdit;
    edDDD: TEdit;
    frmHelpAtividade1: TfrmHelpAtividade;
    frmHelpCidade1: TfrmHelpCidade;
    frmHelpRegiao1: TfrmHelpRegiao;
    frmHelpTipoCliente1: TfrmHelpTipoCliente;
    frmHelpTipoCliente2: TfrmHelpTipoCliente;
    frmHelpVendedor1: TfrmHelpVendedor;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    lbNomeGrupo: TLabel;
    lbxQuebra1: TListBox;
    lbxQuebra2: TListBox;
    medDataInicio: TMaskEdit;
    medDataFim: TMaskEdit;
    Panel1: TPanel;
    Panel2: TPanel;
    Panel3: TPanel;
    procedure btGerarExcelClick(Sender: TObject);
    procedure btGerarRelatorioClick(Sender: TObject);
    procedure btSairClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var CloseAction: TCloseAction);
    procedure FormShow(Sender: TObject);
  private
    function GeraRelatorio(aDestino : String): Boolean;

  public

  end;

var
  frmRelAnaliseMensalPedidos: TfrmRelAnaliseMensalPedidos;

implementation

uses
  Principal,DataModule;

{$R *.lfm}

{ TfrmRelAnaliseMensalPedidos }

procedure TfrmRelAnaliseMensalPedidos.btGerarRelatorioClick(Sender: TObject);
begin
  frmRelAnaliseMensalPedidos.GeraRelatorio('HTML');
end;

procedure TfrmRelAnaliseMensalPedidos.btGerarExcelClick(Sender: TObject);
begin
  //pbRelatorio.Visible := True;
  frmRelAnaliseMensalPedidos.GeraRelatorio('CSV');
end;


function TfrmRelAnaliseMensalPedidos.GeraRelatorio(aDestino : String): Boolean;
Var
wArquivo : TStringList;
wordem    : String;
wquebra1  : String;
wquebra1A : String;
wquebra2  : String;
wquebra2A : String;
wTot0Pedido     : Real;
wTot0Pecas      : Real;
wTot0Mercadoria : Real;
wTot0Objetivo   : Real;
wTot0CliAtendidos : Real;
wTot0CliTotal   : integer;
wTot1Pedido     : Real;
wTot1Pecas      : Real;
wTot1Mercadoria : Real;
wTot1Objetivo   : Real;
wTot1CliAtendidos : Real;
wTot1CliTotal   : integer;
wTot2Pedido     : Real;
wTot2Pecas      : Real;
wTot2Mercadoria : Real;
wTot2Objetivo   : Real;
wTot2CliAtendidos : Real;
wTot2CliTotal   : integer;
wTot3Pedido     : Real;
wTot3Pecas      : Real;
wTot3Mercadoria : Real;
wTot3Objetivo   : Real;
wTot3CliAtendidos : Real;
wTot3CliTotal   : integer;
wmes_maisdeum   : integer;
wconta          : Real;
wmes,wano,wdia,wmes1,wano1,wdia1,wTotalPedidos: Word;
wpagina         : integer;
wnovo           : Integer;
wAnoBase        : String;
LFilePath       : String;
wFoiQuebra2     : integer;
wQuebra1Codigo  : String;    // Campos para montar a planilha Excel
wQuebra1Nome    : String;
wQuebra2Codigo  : String;
wQuebra2Nome    : String;
wProporcaoAtendidos : Real;
wProporcaoMeta  : Real;
wLinha          : String;
begin


    if aDestino = 'HTML' then
    begin
         wArquivo := TStringList.Create;
         wArquivo.Add('<html>');
         wArquivo.Add('<head>');
         wArquivo.Add('<meta charset="UTF-8">');
         wArquivo.Add('<title>Relatório de Análise Mensal de Pedidos </Title>');
         wArquivo.Add('    <style>');
         wArquivo.Add('        body { font-family: Arial, sans-serif; margin: 20px; }');
         wArquivo.Add('        table { width: 100%;  border-collapse: collapse; }' );
         wArquivo.Add('        th, td { border: 1px solid #ddd; padding: 8px; text-align: left; font-size: 10px; }');
         wArquivo.Add('        th { background-color: #f4f4f4; }');
         wArquivo.Add('        tr:nth-child(even) { background-color: #f9f9f9;} ');
         wArquivo.Add('        tr:hover { background-color: #f1f1f1; }');
         wArquivo.Add('        .nova-pagina {  page-break-before: always; }');
         wArquivo.Add('    </style>');
         wArquivo.Add('</head>');
         wArquivo.Add('<body>');

         wArquivo.Add('<h5>Representação Comercial Pavani  - '+formatDateTime('dd-mm-yyyy HH:MM:SS', now)+'</h5');
         wArquivo.Add('<h2>Relatório de Análise Mensal de Pedidos</h2>');
         wArquivo.Add('<br>');
         wArquivo.Add('Periodo :');
         wArquivo.Add(copy(medDataInicio.Text,1,2)+'-'+copy(medDataInicio.Text,3,2)+'-'+copy(medDataInicio.Text,5,4)+' a  '+
                    copy(medDataFim.Text,1,2)+'-'+copy(medDataFim.Text,3,2)+'-'+copy(medDataFim.Text,5,4));

         wArquivo.Add('<br>');
         if frmHelpRegiao1.edRegiao.Text <> '' then
         begin
              wArquivo.Add(' Região : '+ frmHelpRegiao1.edRegiao.Text+ '  '+ frmHelpRegiao1.lbNomeRegiao.Caption);
              wArquivo.Add('<br>');
         end;
         if frmHelpAtividade1.edCodAtividade.Text <> '' then
         begin
              wArquivo.Add(' Atividade : '+ frmHelpAtividade1.edCodAtividade.Text+ '  '+ frmHelpAtividade1.lbNomeAtividade.Caption );
              wArquivo.Add('<br>');
         end;
         if edDDD.Text <> '' then
         begin
              wArquivo.Add(' DDD       : '+ edDDD.Text);
              wArquivo.Add('<br>');
         end;
         if frmHelpTipoCliente1.edTipoCliente.Text <> '' then
         begin
              wArquivo.Add(' Tipo Cliente : '+ frmHelpTipoCliente1.edTipoCliente.Text+ '  '+ frmHelpTipoCliente1.lbNomeTipoCliente.Caption);
              wArquivo.Add('<br>');
         end;
         //if edTipoCliente2.Text <> '' then
         //begin
         //   wArquivo.Add(' Tipo Cliente : '+ edTipoCliente2.Text+ '  '+ lbTipoCliente2.Caption );
         //end;



         wArquivo.Add('<table>');
         wArquivo.Add('<thead>');
         wArquivo.Add('<tr>');
         wArquivo.Add('<th> Cliente </th>');
         wArquivo.Add('<th> Mes/Ano </th>');
         wArquivo.Add('<th> Pedidos </th>');
         wArquivo.Add('<th> Peças </th>');
         wArquivo.Add('<th> Total </th>');
         wArquivo.Add('<th> Realiz </th>');
         wArquivo.Add('<th> % </th>');
         wArquivo.Add('<th> Objetivo </th>');
         wArquivo.Add('<th> Realizado </th>');
         wArquivo.Add('<th> % </th>');
         wArquivo.Add('</tr>');
         wArquivo.Add('</thead>');

    end else if aDestino = 'CSV' then
    begin
       wArquivo := TStringList.Create;
       wLinha := 'CodQuebra1;';
       wLinha := wLinha + 'NomeQuebra1;';
       wLinha := wLinha + 'CodQuebra2;';
       wLinha := wLinha + 'NomeQuebra2;';
       wlinha := wLinha + 'MesAno;';
       wLinha := wLinha + 'TotalPedidos;';
       wLinha := wLinha + 'TotaPecas;';
       wLinha := wLinha + 'TotalClientes;';
       wLinha := wLinha + 'ClientesAtendidos;';
       wLinha := wLinha + 'ProporcaoAtendidos;';
       wLinha := wLinha + 'Objetivo;';
       wLinha := wLinha + 'TotalVenda;';
       wArquivo.Add(wLinha);

    end;

    if lbxQuebra1.ItemIndex = 0 then
    begin
         wquebra1 := 'CODVENDEDOR';
    end else if lbxQuebra1.ItemIndex = 1 then
    begin
         wquebra1 := 'CODREPRESENTADA';
    end;

    if lbxQuebra2.ItemIndex = 0 then
    begin
         wquebra2 := 'CODVENDEDOR';
    end else if lbxQuebra2.ItemIndex = 1 then
    begin
         wquebra2 := 'CODREPRESENTADA';
    end;

    wQuebra1Codigo := '';
    wQuebra1Nome   := '';
    wQuebra2Codigo := '';
    wQuebra2Nome   := '';

    DecodeDate(StrToDateTime(copy(medDataInicio.Text,1,2)+'/'+copy(medDataInicio.Text,3,2)+'/'+copy(medDataInicio.Text,5,4)), wano, wmes, wdia);
    DecodeDate(StrToDateTime(copy(medDataFim.Text,1,2)+'/'+copy(medDataFim.Text,3,2)+'/'+copy(medDataFim.Text,5,4)), wano1, wmes1, wdia1);

    with DataMOdule.dtmSolution.qryObjetivos do
    begin
       Close;
       Sql.Clear;
       Sql.Add('select  mes_ano');
       if (lbxQuebra1.ItemIndex = 0) or (lbxQuebra2.ItemIndex = 0) then
       begin
          Sql.Add(',codvendedor');
       end;
       if (lbxQuebra1.ItemIndex = 1) or (lbxQuebra2.ItemIndex = 1) then
       begin
          Sql.Add(',codrepresentada');
       end;
       Sql.Add(',sum(objetivo)');
       Sql.Add('from objetivos where mes_ano >= '+ chr(39)+IntToStr(wano)+'-'+IntToStr(wmes)+'-01'+chr(39));
       Sql.Add(' and mes_ano <= '+ chr(39)+IntToStr(wano1)+'-'+IntToStr(wmes1)+'-01'+chr(39));
       if frmHelpVendedor1.edCodVendedor.Text <> '' then
       begin
          Sql.Add(' AND CODVENDEDOR = '+CHR(39)+frmhelpVendedor1.edCodVendedor.Text+CHR(39));
       end;
       //if edCodRepresentada.Text <> '' then begin
         // Sql.Add(' AND CODREPRESENTADA = '+chr(39)+edCodRepresentada.Text+chr(39));
       //end;

       DataMOdule.dtmSolution.qryRepresentada.First;
       wnovo := 0;
       while DataMOdule.dtmSolution.qryRepresentada.Eof = False do
       begin
          if DataMOdule.dtmSolution.qryRepresentada.FieldByName('chek').AsString = 'X' then
          begin
             if wnovo = 0 then
             begin
                Sql.Add('AND ( ');
                wnovo := 1;
             end else
             begin
                Sql.Add(' OR ');
             end;
             Sql.Add(' CODREPRESENTADA = '+chr(39)+DataMOdule.dtmSolution.qryRepresentada.FieldByName('CODREPRESENTADA').AsString+chr(39));
          end;
          DataMOdule.dtmSolution.qryRepresentada.Next;
       end;
       if wnovo = 1 then
       begin
          Sql.Add(' )');
       end;

       if (lbxQuebra1.ItemIndex = 0) and (lbxQuebra2.ItemIndex = 0) then
       begin
          Sql.Add('group by codvendedor,mes_ano');
       end else if (lbxQuebra1.ItemIndex = 0) and (lbxQuebra2.ItemIndex = 1) then
       begin
          Sql.Add('group by codvendedor,codrepresentada,mes_ano');
       end else if (lbxQuebra1.ItemIndex = 1) and (lbxQuebra2.ItemIndex = 0) then
       begin
          Sql.Add('group by codrepresentada,codvendedor,mes_ano');
       end else if (lbxQuebra1.ItemIndex = 1) and (lbxQuebra2.ItemIndex = 1) then
       begin
          Sql.Add('group by codrepresentada,mes_ano');
       end;
       Open;     //  abre consulta de objetivos
    end;


    DataMOdule.dtmSolution.qryObjetivos.First;
    wTot3Pedido     := 0;
    wTot3Pecas      := 0;
    wTot3Mercadoria := 0;
    wTot3Objetivo   := 0;
    wTot3CliAtendidos := 0;
    wtot3CliTotal  := 0;




    // controle geral
    while DataMOdule.dtmSolution.qryObjetivos.Eof = False do
    begin
       if lbxQuebra1.ItemIndex = 0 then
       begin
          with DataMOdule.dtmSolution.query1 do
          begin
             Close;
             Sql.Clear;
             Sql.Add('SELECT * FROM VENDEDOR WHERE CODVENDEDOR='+chr(39)+DataMOdule.dtmSolution.qryObjetivos.FieldByname('CODVENDEDOR').AsString+chr(39));
             Open;
          end;
          if aDestino = 'HTML' then
          begin
             wArquivo.Add('<tr>');
             wArquivo.Add('<td>'+DataMOdule.dtmSolution.query1.FieldByName('NOME').AsString + '</td>');
             if lbxQuebra2.ItemIndex <> lbxQuebra1.ItemIndex then
             begin
                wArquivo.Add('</tr>');
             end;
          end;
          wQuebra1Codigo := DataMOdule.dtmSolution.qryObjetivos.FieldByname('CODVENDEDOR').AsString;
          wQuebra1Nome   := DataMOdule.dtmSolution.query1.FieldByName('NOME').AsString;
          //rdPrint1.ImpF(wlinha,01,query1.FieldByName('NOME').AsString,[comp17]);
       end else if lbxQuebra1.ItemIndex = 1 then
       begin
          with DataMOdule.dtmSolution.query1 do
          begin
             Close;
             Sql.Clear;
             Sql.Add('SELECT * FROM REPRESENTADA WHERE CODREPRESENTADA='+chr(39)+DataMOdule.dtmSolution.qryObjetivos.FieldByname('CODREPRESENTADA').AsString+chr(39));
             Open;
          end;
          if aDestino = 'HTML' then
          begin
             wArquivo.Add('<tr>');
             wArquivo.Add('<td>'+DataMOdule.dtmSolution.query1.FieldByName('NOME').AsString + '</td>');
             if lbxQuebra2.ItemIndex <> lbxQuebra1.ItemIndex then
             begin
                wArquivo.Add('</tr>');
             end;
          end;
          wQuebra1Codigo := DataMOdule.dtmSolution.qryObjetivos.FieldByname('CODREPRESENTADA').AsString;
          wQuebra1Nome   := DataMOdule.dtmSolution.query1.FieldByName('NOME').AsString;
          //rdPrint1.ImpF(wlinha,01,query1.FieldByName('NOME').AsString,[comp17]);
       end;

       wquebra1A := DataMOdule.dtmSolution.qryObjetivos.FieldByName(wquebra1).AsString;
       wTot2Pedido     := 0;
       wTot2Pecas      := 0;
       wTot2Mercadoria := 0;
       wTot2Objetivo   := 0;
       wTot2CliAtendidos := 0;
       wTot2CliTotal    := 0;
       while (DataMOdule.dtmSolution.qryObjetivos.Eof = False) and (DataMOdule.dtmSolution.qryObjetivos.FieldByName(wquebra1).AsString = wquebra1A) do
       begin


          wquebra2A := DataMOdule.dtmSolution.qryObjetivos.FieldByName(wquebra2).AsString;
          with DataMOdule.dtmSolution.qryCliente do
          begin
             Close;
             Sql.Clear;
             wordem := 'SELECT A.CODCLIENTE,A.CODREPRESENTADA,A.CODVENDEDOR,B.CODCLIENTE,B.COD_CIDADE,B.TIPOCLIENTE,B.CODATIVIDADE,B.FONE,C.COD_CIDADE,C.REGIAO,D.REGIAO ';
             wordem := wordem + ' FROM CLI_REPRESENTADA A, CLIENTE B, CIDADE C, REGIAO D ';
             wordem := wordem + ' WHERE A.CODCLIENTE = B.CODCLIENTE AND B.COD_CIDADE=C.COD_CIDADE AND C.REGIAO=D.REGIAO ';
             wordem := wordem + ' AND A.'+wquebra1+' = '+chr(39)+wquebra1A+chr(39);
             wordem := wordem + ' AND A.'+wquebra2+' = '+chr(39)+wquebra2A+chr(39);
             if frmHelpRegiao1.edRegiao.Text <> '' then
             begin
                wordem := wordem + ' AND C.REGIAO = '+CHR(39)+frmHelpRegiao1.edRegiao.text+chr(39);
             end;
             if (frmHelpTipoCliente1.edTipoCliente.Text <> '') and (frmHelpTipoCliente2.edTipoCliente.Text = '') then
             begin
                wordem := wordem + ' AND B.TIPOCLIENTE = ' +chr(39)+frmHelpTipoCliente1.edTipoCliente.Text+chr(39);
             end else if (frmHelpTipoCliente1.edTipoCliente.Text <> '') and (frmHelptipoCliente2.edTipoCliente.Text <> '') then
             begin
                wordem := wordem + ' AND (B.TIPOCLIENTE = ' +chr(39)+frmHelpTipoCliente1.edTipoCliente.Text+chr(39)+
                     ' OR B.TIPOCLIENTE = ' +chr(39)+frmHelpTipoCliente2.edTipoCliente.Text+chr(39)+')';
             end;
             if frmHelpCidade1.edCodCidade.Text <> '' then
             begin
                wordem := wordem + ' AND B.COD_CIDADE = '+chr(39)+frmHelpCidade1.edCodCidade.Text+chr(39);
             end;
             if frmHelpAtividade1.edCodAtividade.Text <> '' then
             begin
                wordem := wordem + ' AND B.CODATIVIDADE = '+chr(39)+frmHelpAtividade1.edCodAtividade.Text+chr(39);
             end;
             if edDDD.Text <> '' then
             begin
                wordem := wordem + ' AND SUBSTRING(B.FONE FROM 1 FOR 2)= '+chr(39)+edDDD.Text+chr(39);
             end;

             Sql.Add(wordem);
             Open;   // abre consulta soma de clientes
             wTot0CliTotal := RecordCount;
             wTot1CliTotal := RecordCount;
             WTot2CliTotal := wTot2CliTotal + RecordCount;
             wTot3CliTotal := wTot3CliTotal + RecordCount;
             Close;
          end;
          wTot1Pedido     := 0;
          wTot1Pecas      := 0;
          wTot1Mercadoria := 0;
          wTot1Objetivo   := 0;
          wTot1CliAtendidos := 0;
          wFoiQuebra2 := 0;  // sinalizador para indicar se ja imprimiu a descricao da vendedor ou representada

          while (DataModule.dtmSolution.qryObjetivos.Eof = False) and
                (DataModule.dtmSolution.qryObjetivos.FieldByName(wquebra1).AsString = wquebra1A) and
                (DataModule.dtmSolution.qryObjetivos.FieldByName(wquebra2).AsString = wquebra2A) do
          begin

              DecodeDate(DataModule.dtmSolution.qryObjetivos.FieldByName('MES_ANO').AsDateTime, wano, wmes, wdia);
              DecodeDate(DataModule.dtmSolution.qryObjetivos.FieldByName('MES_ANO').AsDateTime, wano1, wmes1, wdia1);

              wTot0Pedido     := 0;
              wTot0Pecas      := 0;
              wTot0Mercadoria := 0;
              wTot0Objetivo   := 0;
              wTot0CliAtendidos := 0;

              //  calcula o total de mercadoria e quantos pedidos foram  tirados
              with DataModule.dtmSolution.query1 do
              begin
                 Close;
                 Sql.Clear;
                 Sql.Add('SELECT COUNT(A.NUMEROPEDIDO),SUM(A.TOTALMERCADORIA) FROM PEDIDOCORPO A , CLIENTE B');
                 Sql.Add(' WHERE A.CODCLIENTE = B.CODCLIENTE');
                 Sql.Add(' AND DATAPEDIDO >= '+CHR(39)+IntToStr(wmes)+'-01-'+InttoStr(wano)+chr(39));
                 if (wmes=1) or (wmes=3) or (wmes=5) or (wmes=7) or (wmes=8) or (wmes=10) or (wmes=12) then
                 begin
                    Sql.Add(' AND DATAPEDIDO <= '+CHR(39)+IntToStr(wmes)+'-31-'+IntToStr(wano)+chr(39));
                 end else if (wmes=2) then
                 begin
                    if pos(InttoStr(wano),'2000;2004;2008;2012;2016;2020;2024;2028;2032') > 0 then
                    begin
                       Sql.Add(' AND DATAPEDIDO <= '+CHR(39)+IntToStr(wmes)+'-29-'+IntToStr(wano)+chr(39));
                    end else
                    begin
                       Sql.Add(' AND DATAPEDIDO <= '+CHR(39)+IntToStr(wmes)+'-28-'+IntToStr(wano)+chr(39));
                    end;
                 end else if (wmes=4) or (wmes=6) or (wmes=9) or (wmes=11) then
                 begin
                    Sql.Add(' AND DATAPEDIDO <= '+CHR(39)+IntToStr(wmes)+'-30-'+IntToStr(wano)+chr(39));
                 end;
                 if (frmHelpTipoCliente1.edTipoCliente.Text <> '') and (frmHelpTipoCliente2.edTipoCliente.Text = '') then
                 begin
                    Sql.Add(' AND B.TIPOCLIENTE = ' +chr(39)+frmHelpTipoCliente1.edTipoCliente.Text+chr(39));
                 end else if (frmHelpTipoCliente1.edTipoCliente.Text <> '') and (frmHelpTipocliente2.edTipoCliente.Text <> '') then
                 begin
                    Sql.Add(' AND (B.TIPOCLIENTE = ' +chr(39)+frmHelpTipoCliente1.edTipoCliente.Text+chr(39)+
                        ' OR B.TIPOCLIENTE = ' +chr(39)+frmHelpTipoCliente2.edTipoCliente.Text+chr(39)+')');
                 end;
                 if frmHelpCidade1.edCodCidade.Text <> '' then
                 begin
                    Sql.Add( ' AND B.COD_CIDADE = '+chr(39)+frmHelpCidade1.edCodCidade.Text+chr(39));
                 end;
                 if frmHelpAtividade1.edCodAtividade.Text <> '' then
                 begin
                    Sql.Add(  ' AND B.CODATIVIDADE = '+chr(39)+frmHelpAtividade1.edCodAtividade.Text+chr(39));
                 end;
                 if edDDD.Text <> '' then
                 begin
                    Sql.Add(  ' AND SUBSTRING(B.FONE FROM 1 FOR 2)= '+chr(39)+edDDD.Text+chr(39));
                 end;
                 Sql.Add(' AND A.STATUS_PEDIDO = '+chr(39)+'Pedido'+CHR(39));
                 Sql.Add(' AND A.'+wquebra1+' = '+chr(39)+wquebra1A+chr(39));
                 Sql.Add(' AND A.'+wquebra2+' = '+chr(39)+wquebra2A+chr(39));
                 Open;   // abre consulta total dos pedidos
              end;
              wTot3Mercadoria := wTot3Mercadoria + DataModule.dtmSolution.query1.FieldByName('SUM').AsFloat;
              wTot2Mercadoria := wTot2Mercadoria + DataModule.dtmSolution.query1.FieldByName('SUM').AsFloat;
              wTot1Mercadoria := wTot1Mercadoria + DataModule.dtmSolution.query1.FieldByName('SUM').AsFloat;
              wTot0Mercadoria := wTot0Mercadoria + DataModule.dtmSolution.query1.FieldByName('SUM').AsFloat;
              wTot3Pedido     := wTot3Pedido + DataModule.dtmSolution.query1.FieldByName('COUNT').AsFloat;
              wTot2Pedido     := wTot2Pedido + DataModule.dtmSolution.query1.FieldByName('COUNT').AsFloat;
              wTot1Pedido     := wTot1Pedido + DataModule.dtmSolution.query1.FieldByName('COUNT').AsFloat;
              wTot0Pedido     := wTot0Pedido + DataModule.dtmSolution.query1.FieldByName('COUNT').AsFloat;

              // calcula quantas pecas foram vendidas
              with DataModule.dtmSolution.query1 do
              begin
                 Close;
                 Sql.Clear;
                 Sql.Add('SELECT SUM(A.QUANTIDADE) FROM PEDIDOITENS A');
                 Sql.Add(' INNER JOIN PEDIDOCORPO B ON A.NUMEROPEDIDO=B.NUMEROPEDIDO');
                 Sql.Add(' INNER JOIN CLIENTE C ON C.CODCLIENTE = B.CODCLIENTE');
                 Sql.Add(' WHERE B.DATAPEDIDO >= '+CHR(39)+IntToStr(wmes)+'-01-'+IntToStr(wano)+chr(39));
                 if (wmes=1) or (wmes=3) or (wmes=5) or (wmes=7) or (wmes=8) or (wmes=10) or (wmes=12) then
                 begin
                    Sql.Add(' AND B.DATAPEDIDO <= '+CHR(39)+IntToStr(wmes)+'-31-'+IntToStr(wano)+chr(39));
                 end else if (wmes=2) then begin
                    if pos(InttoStr(wano),'2000;2004;2008;2012;2016;2020;2024;2028;2032') > 0 then
                    begin
                       Sql.Add(' AND DATAPEDIDO <= '+CHR(39)+IntToStr(wmes)+'-29-'+IntToStr(wano)+chr(39));
                    end else
                    begin
                       Sql.Add(' AND DATAPEDIDO <= '+CHR(39)+IntToStr(wmes)+'-28-'+IntToStr(wano)+chr(39));
                    end;
                 end else if (wmes=4) or (wmes=6) or (wmes=9) or (wmes=11) then
                 begin
                    Sql.Add(' AND B.DATAPEDIDO <= '+CHR(39)+IntToStr(wmes)+'-30-'+IntToStr(wano)+chr(39));
                 end;
                 if (frmHelpTipoCliente1.edTipoCliente.Text <> '') and (frmHelpTipoCliente2.edTipoCliente.Text = '') then
                 begin
                    Sql.Add(' AND C.TIPOCLIENTE = ' +chr(39)+frmHelpTipoCliente1.edTipoCliente.Text+chr(39));
                 end else if (frmHelpTipoCliente1.edTipoCliente.Text <> '') and (frmHelpTipoCliente2.edTipoCliente.Text <> '') then
                 begin
                    Sql.Add(' AND (C.TIPOCLIENTE = ' +chr(39)+frmHelpTipoCliente1.edTipoCliente.Text+chr(39)+
                        ' OR C.TIPOCLIENTE = ' +chr(39)+frmHelpTipoCliente2.edTipoCliente.Text+chr(39)+')');
                 end;
                 if frmHelpCidade1.edCodCidade.Text <> '' then
                 begin
                    Sql.Add( ' AND C.COD_CIDADE = '+chr(39)+frmHelpCidade1.edCodCidade.Text+chr(39));
                 end;

                 Sql.Add(' AND B.STATUS_PEDIDO = '+chr(39)+'Pedido'+CHR(39));
                 Sql.Add(' AND B.'+wquebra1+' = '+chr(39)+wquebra1A+chr(39));
                 Sql.Add(' AND B.'+wquebra2+' = '+chr(39)+wquebra2A+chr(39));
                 Open;   // consulta total de produtos
              end;
              wTot0Pecas := wTot0Pecas + DataModule.dtmSolution.query1.FieldByName('SUM').AsFloat;
              wTot1Pecas := wTot1Pecas + DataModule.dtmSolution.query1.FieldByName('SUM').AsFloat;
              wTot2Pecas := wTot2Pecas + DataModule.dtmSolution.query1.FieldByName('SUM').AsFloat;
              wTot3Pecas := wTot3Pecas + DataModule.dtmSolution.query1.FieldByName('SUM').AsFloat;


              // calcula quantos clientes foram atendidos
              with DataModule.dtmSolution.query1 do begin
                 Close;
                 Sql.Clear;
                 Sql.Add('SELECT A.CODCLIENTE FROM PEDIDOCORPO A, CLIENTE B');
                 Sql.Add(' WHERE A.CODCLIENTE = B.CODCLIENTE');
                 Sql.Add(' AND DATAPEDIDO >= '+CHR(39)+IntToStr(wmes)+'-01-'+IntToStr(wano)+chr(39));
                 if (wmes=1) or (wmes=3) or (wmes=5) or (wmes=7) or (wmes=8) or (wmes=10) or (wmes=12) then
                 begin
                    Sql.Add(' AND DATAPEDIDO <= '+CHR(39)+IntToStr(wmes)+'-31-'+IntToStr(wano)+chr(39));
                 end else if (wmes=2) then
                 begin
                    if pos(InttoStr(wano),'2000;2004;2008;2012;2016;2020;2024;2028;2032') > 0 then
                    begin
                       Sql.Add(' AND DATAPEDIDO <= '+CHR(39)+IntToStr(wmes)+'-29-'+IntToStr(wano)+chr(39));
                    end else
                    begin
                       Sql.Add(' AND DATAPEDIDO <= '+CHR(39)+IntToStr(wmes)+'-28-'+IntToStr(wano)+chr(39));
                    end;
                 end else if (wmes=4) or (wmes=6) or (wmes=9) or (wmes=11) then
                 begin
                    Sql.Add(' AND DATAPEDIDO <= '+CHR(39)+IntToStr(wmes)+'-30-'+IntToStr(wano)+chr(39));
                 end;
                 if (frmHelpTipoCliente1.edTipoCliente.Text <> '') and (frmHelpTipoCliente2.edTipoCliente.Text = '') then
                 begin
                    Sql.Add(' AND B.TIPOCLIENTE = ' +chr(39)+frmHelpTipoCliente1.edTipoCliente.Text+chr(39));
                 end else if (frmHelpTipoCliente1.edTipoCliente.Text <> '') and (frmHelptipoCliente2.edTipoCliente.Text <> '') then
                 begin
                    Sql.Add(' AND (B.TIPOCLIENTE = ' +chr(39)+frmHelpTipoCliente1.edTipoCliente.Text+chr(39)+
                        ' OR B.TIPOCLIENTE = ' +chr(39)+frmHelpTipocliente2.edTipoCliente.Text+chr(39)+')');
                 end;
                 if frmHelpcidade1.edCodCidade.Text <> '' then
                 begin
                    Sql.Add(' AND B.COD_CIDADE = '+chr(39)+frmHelpCidade1.edCodCidade.Text+chr(39));
                 end;

                 Sql.Add(' AND '+wquebra1+' = '+chr(39)+wquebra1A+chr(39));
                 Sql.Add(' AND '+wquebra2+' = '+chr(39)+wquebra2A+chr(39));
                 Sql.Add(' GROUP BY A.CODCLIENTE');
                 Open;
              end;
              wTot0CliAtendidos := DataMOdule.dtmSolution.query1.RecordCount;

              wTot0Objetivo := wTot0Objetivo + DataModule.dtmSolution.qryObjetivos.FieldByName('SUM').AsFloat;
              wTot1Objetivo := wTot1Objetivo + DataModule.dtmSolution.qryObjetivos.FieldByName('SUM').AsFloat;
              wTot2Objetivo := wTot2Objetivo + DataModule.dtmSolution.qryObjetivos.FieldByName('SUM').AsFloat;
              wTot3Objetivo := wTot3Objetivo + DataModule.dtmSolution.qryObjetivos.FieldByName('SUM').AsFloat;

              //if wlinha > 55 then begin
              //  rdPrint1.NovaPagina;
              //end;

               //  ********  verificar   *****
               if cbxTotais.ItemIndex = 0 then
               begin
                 if wFoiQuebra2 = 0 then
                 begin
                   if lbxQuebra2.ItemIndex <> lbxQuebra1.ItemIndex then
                   begin
                      if lbxQuebra2.ItemIndex = 0 then
                      begin
                         with DataMOdule.dtmSolution.query1 do
                         begin
                            Close;
                            Sql.Clear;
                            Sql.Add('SELECT * FROM VENDEDOR WHERE CODVENDEDOR='+chr(39)+DataMOdule.dtmSolution.qryObjetivos.FieldByname('CODVENDEDOR').AsString+chr(39));
                            Open;
                         end;
                         if aDestino = 'HTML' then
                         begin
                            wArquivo.Add('<tr>');
                            wArquivo.Add('<td>'+DataMOdule.dtmSolution.query1.FieldByName('NOME').AsString + '</td>');
                         end;
                         wQuebra2Codigo := DataMOdule.dtmSolution.qryObjetivos.FieldByname('CODVENDEDOR').AsString;
                         wQuebra2Nome   := DataMOdule.dtmSolution.query1.FieldByName('NOME').AsString;
                         //rdPrint1.ImpF(wlinha,05,query1.FieldByName('NOME').AsString,[comp17]);
                      end else if lbxQuebra2.ItemIndex = 1 then
                      begin
                         with DataMOdule.dtmSolution.query1 do
                         begin
                            Close;
                            Sql.Clear;
                            Sql.Add('SELECT * FROM REPRESENTADA WHERE CODREPRESENTADA='+chr(39)+DataMOdule.dtmSolution.qryObjetivos.FieldByname('CODREPRESENTADA').AsString+chr(39));
                            Open;
                         end;
                         if aDestino = 'HTML' then
                         begin
                            wArquivo.Add('<tr>');
                            wArquivo.Add('<td>'+DataMOdule.dtmSolution.query1.FieldByName('NOME').AsString + '</td>');
                         end;
                         //rdPrint1.ImpF(wlinha,05,query1.FieldByName('NOME').AsString,[comp17]);
                         wQuebra2Codigo := DataMOdule.dtmSolution.qryObjetivos.FieldByname('CODREPRESENTADA').AsString;
                         wQuebra2Nome   := DataMOdule.dtmSolution.query1.FieldByName('NOME').AsString;
                      end;
                   end;
                   wFoiQuebra2 := 1;  // indica que ja imprimiu
                 end else
                 begin
                    if aDestino = 'HTML' then
                    begin
                       wArquivo.Add('<tr>');
                       wArquivo.Add('<td>  </td>');
                    end;
                 end;
                 if wTot0CliTotal = 0 then begin
                    wProporcaoAtendidos := 0;
                 end else begin
                    wProporcaoAtendidos := (wTot0CliAtendidos/ wTot0CliTotal) * 100;
                 end;
                 if aDestino = 'HTML' then
                 begin
                    wArquivo.Add('<td>'+ intToStr(wmes)+'/'+IntToStr(wano) +'</td>');
                    wArquivo.Add('<td>'+ FormatFloat('###,##0',wTot0Pedido) +'</td>');
                    wArquivo.Add('<td>'+ FormatFloat('###,###,##0',wTot0Pecas) +'</td>');
                    wArquivo.Add('<td>'+ FormatFloat('###,##0',wTot0CliTotal) +'</td>');
                    wArquivo.Add('<td>'+ FormatFloat('###,##0',wTot0CliAtendidos) +'</td>');
                    wArquivo.Add('<td>'+ FormatFloat('###0.00',wProporcaoAtendidos) +'</td>');
                    wArquivo.Add('<td>'+ FormatFloat('###,###,##0.00',wTot0Objetivo) +'</td>');
                    wArquivo.Add('<td>'+ FormatFloat('###,###,##0.00',wTot0Mercadoria) +'</td>');
                    if wTot0Objetivo = 0 then begin
                       wProporcaoMeta := 0;
                    end else begin
                       wProporcaoMeta := (wTot0Mercadoria/ wTot0Objetivo) * 100;
                    end;
                    wArquivo.Add('<td>'+ FormatFloat('###0.00',wProporcaoMeta) +'</td>');
                    wArquivo.Add('</tr>');
                 end else if aDestino = 'CSV' then
                 begin
                   wLinha := wQuebra1Codigo+';';
                   wLinha := Wlinha + wQuebra1Nome+';';
                   wLinha := Wlinha + wQuebra2Codigo+';';
                   wLinha := wLinha + wQuebra2Nome+';';
                   wlinha := wLinha + intToStr(wmes)+'/'+IntToStr(wano)+';';
                   wLinha := wLinha + FormatFloat('###,##0',wTot0Pedido)+';';
                   wLinha := wLinha + FormatFloat('###,###,##0',wTot0Pecas)+';';
                   wLinha := wLinha + FormatFloat('###,##0',wTot0CliTotal)+';';
                   wLinha := wLinha + FormatFloat('###,##0',wTot0CliAtendidos)+';';
                   wLinha := wLinha + FormatFloat('###0.00',wProporcaoAtendidos)+';';
                   wLinha := wLinha + FormatFloat('###,###,##0.00',wTot0Objetivo)+';';
                   wLinha := wLInha + FormatFloat('###,###,##0.00',wTot0Mercadoria)+';';
                   wArquivo.Add(wLinha);
                 end;

              end;
              DataModule.dtmSolution.qryObjetivos.Next;
          end;
          if copy(medDataInicio.Text,3,6) <> copy(medDataFim.Text,3,6) then begin
             // calcula quantos clientes foram atendidos - em todos os meses
             with DataModule.dtmSolution.query1 do begin
                Close;
                Sql.Clear;
                Sql.Add('SELECT A.CODCLIENTE FROM PEDIDOCORPO A, CLIENTE B');
                Sql.Add(' WHERE A.CODCLIENTE = B.CODCLIENTE ');
                Sql.Add(' AND DATAPEDIDO >= '+ chr(39)+copy(medDataInicio.Text,3,2)+'-'+copy(medDataInicio.Text,1,2)+'-'+copy(medDataInicio.Text,5,4)+chr(39));
                Sql.Add(' AND DATAPEDIDO <= '+ chr(39)+copy(medDataFim.Text,3,2)+'-'+copy(medDataFim.Text,1,2)+'-'+copy(medDataFim.Text,5,4)+chr(39));
                Sql.Add(' AND '+wquebra1+' = '+chr(39)+wquebra1A+chr(39));
                Sql.Add(' AND '+wquebra2+' = '+chr(39)+wquebra2A+chr(39));
                if (frmHelpTipoCliente1.edTipoCliente.Text <> '') and (frmHelpTipoCliente2.edTipoCliente.Text = '') then
                begin
                   Sql.Add(' AND B.TIPOCLIENTE = ' +chr(39)+frmHelpTipoCliente1.edTipoCliente.Text+chr(39));
                end else if (frmHelpTipoCliente1.edTipoCliente.Text <> '') and (frmHelptipoCliente2.edTipoCliente.Text <> '') then
                begin
                   Sql.Add(' AND (B.TIPOCLIENTE = ' +chr(39)+frmHelpTipoCliente1.edTipoCliente.Text+chr(39)+
                       ' OR B.TIPOCLIENTE = ' +chr(39)+frmHelpTipoCliente2.edTipoCliente.Text+chr(39)+')');
                end;
                Sql.Add(' GROUP BY A.CODCLIENTE');
                Open;
             end;
             wTot1CliAtendidos := wTot1CliAtendidos + DataModule.dtmSolution.query1.RecordCount;
             wtot2CliAtendidos := wtot2CliAtendidos + DataModule.dtmSolution.query1.RecordCount;
             wtot3CliAtendidos := wtot3CliAtendidos + DataModule.dtmSolution.query1.RecordCount;

             if aDestino = 'HTML' then
             begin
                wArquivo.Add('<tr>');
                wArquivo.Add('<td> Total periodo </td>');
                wArquivo.Add('<td>  </td>');
                wArquivo.Add('<td>'+ FormatFloat('###,##0',wTot1Pedido) +'</td>');
                wArquivo.Add('<td>'+ FormatFloat('###,###,##0',wTot1Pecas) +'</td>');
                wArquivo.Add('<td>'+ FormatFloat('###,##0',wTot1CliTotal) +'</td>');
                wArquivo.Add('<td>'+ FormatFloat('###,##0',wTot1CliAtendidos) +'</td>');

                //rdPrint1.ImpF(wlinha,041,'      Total',[comp17]);
                //rdPrint1.ImpF(wlinha,061 - length(FormatFloat('###,##0',wTot1Pedido))        ,FormatFloat('###,##0',wTot1Pedido),[comp17]);
                //rdPrint1.ImpF(wlinha,073 - length(FormatFloat('###,###,##0',wTot1Pecas))     ,FormatFloat('###,###,##0',wTot1Pecas),[comp17]);
                //rdPrint1.ImpF(wlinha,082 - length(FormatFloat('###,##0',wTot1CliTotal))       ,FormatFloat('###,##0',wTot1CliTotal),[comp17]);
                //rdPrint1.ImpF(wlinha,091 - length(FormatFloat('###,##0',wTot1CliAtendidos))   ,FormatFloat('###,##0',wTot1CliAtendidos),[comp17]);
                if wTot1CliTotal = 0 then
                begin
                   wconta := 0;
                end else
                begin
                   wconta := (wTot1CliAtendidos/ wTot1CliTotal) * 100;
                end;
                wArquivo.Add('<td>'+ FormatFloat('###0.00',wconta) +'</td>');
                wArquivo.Add('<td>'+ FormatFloat('###,###,##0.00',wTot1Objetivo) +'</td>');
                wArquivo.Add('<td>'+ FormatFloat('###,###,##0.00',wTot1Mercadoria) +'</td>');
                //rdprint1.ImpF(wlinha,098 - length(FormatFloat('###0.00',wconta)) ,FormatFloat('###0.00',wconta),[comp17]);
                //rdprint1.ImpF(wlinha,113 - length(FormatFloat('###,###,##0.00',wTot1Objetivo))    ,FormatFloat('###,###,##0.00',wTot1Objetivo),[comp17]);
                //rdprint1.ImpF(wlinha,128 - length(FormatFloat('###,###,##0.00',wTot1Mercadoria))  ,FormatFloat('###,###,##0.00',wTot1Mercadoria),[comp17]);
                if wTot1Objetivo = 0 then
                begin
                   wconta := 0;
                end else
                begin
                   wconta := (wTot1Mercadoria/ wTot1Objetivo) * 100;
                end;
                wArquivo.Add('<td>'+ FormatFloat('###0.00',wconta) +'</td>');
                wArquivo.Add('</tr>');
                //rdprint1.ImpF(wlinha,135 - length(FormatFloat('###0.00',wconta)) ,FormatFloat('###0.00',wconta),[comp17]);
                //wlinha:= wlinha+ 2;
             end;
          end;

       end;

       if wTot2Objetivo = 0 then
       begin
          wconta := 0;
       end else
       begin
          wconta := (wTot2Mercadoria/ wTot2Objetivo) * 100;
       end;
       if (lbxQuebra2.ItemIndex <>  lbxQuebra1.ItemIndex) and (aDestino = 'HTML') then begin
          wArquivo.Add('<tr>');
          wArquivo.Add('<td> Total '+wquebra1+'  </td>');
          wArquivo.Add('<td> </td>');
          wArquivo.Add('<td>'+FormatFloat('###,##0',wTot2Pedido) +'</td>');
          wArquivo.Add('<td>'+FormatFloat('###,###,##0',wTot2Pecas) +'</td>');
          wArquivo.Add('<td>'+FormatFloat('###,##0',wTot2CliTotal) +'</td>');
          wArquivo.Add('<td>'+FormatFloat('###,##0',wTot2CliAtendidos) +'</td>');

          //rdPrint1.ImpF(wlinha,005,'Total',[comp17]);
          //rdPrint1.ImpF(wlinha,061 - length(FormatFloat('###,##0',wTot2Pedido))        ,FormatFloat('###,##0',wTot2Pedido),[comp17]);
          //rdPrint1.ImpF(wlinha,073 - length(FormatFloat('###,###,##0',wTot2Pecas))     ,FormatFloat('###,###,##0',wTot2Pecas),[comp17]);
          //rdPrint1.ImpF(wlinha,082 - length(FormatFloat('###,##0',wTot2CliTotal))       ,FormatFloat('###,##0',wTot2CliTotal),[comp17]);
          //rdPrint1.ImpF(wlinha,091 - length(FormatFloat('###,##0',wTot2CliAtendidos))   ,FormatFloat('###,##0',wTot2CliAtendidos),[comp17]);
          if wTot2CliTotal = 0 then
          begin
             wconta := 0;
          end else
          begin
             wconta := (wTot2CliAtendidos/ wTot2CliTotal) * 100;
          end;
          wArquivo.Add('<td>'+ FormatFloat('###0.00',wconta) +'</td>');
          wArquivo.Add('<td>'+ FormatFloat('###,###,##0.00',wTot2Objetivo)+'</td>');
          wArquivo.Add('<td>'+ FormatFloat('###,###,##0.00',wTot2Mercadoria)+'</td>');
          //rdprint1.ImpF(wlinha,098 - length(FormatFloat('###0.00',wconta)) ,FormatFloat('###0.00',wconta),[comp17]);
          //rdprint1.ImpF(wlinha,113 - length(FormatFloat('###,###,##0.00',wTot2Objetivo))    ,FormatFloat('###,###,##0.00',wTot2Objetivo),[comp17]);
          //rdprint1.ImpF(wlinha,128 - length(FormatFloat('###,###,##0.00',wTot2Mercadoria))  ,FormatFloat('###,###,##0.00',wTot2Mercadoria),[comp17]);
          if wTot2Objetivo = 0 then
          begin
             wconta := 0;
          end else
          begin
             wconta := (wTot2Mercadoria/ wTot2Objetivo) * 100;
          end;
          wArquivo.Add('<td>'+FormatFloat('###0.00',wconta) +'</td>');
          //rdprint1.ImpF(wlinha,135 - length(FormatFloat('###0.00',wconta)) ,FormatFloat('###0.00',wconta),[comp17]);
          wArquivo.Add('</tr>');
       end;
       if (lbxQuebra2.ItemIndex <>  lbxQuebra1.ItemIndex) and (aDestino = 'HTML') then
       begin
          wArquivo.Add('<tr class="nova-pagina"> </tr>');
       end;

    end;

    if wTot3Objetivo = 0 then begin
       wconta := 0;
    end else begin
       wconta := (wTot3Mercadoria/ wTot3Objetivo) * 100;
    end;
    if aDestino = 'HTML' then
    begin
       wArquivo.Add('<tr>');
       wArquivo.Add('<td> Total Geral </td>');
       wArquivo.Add('<td> </td>');
       wArquivo.Add('<td>'+FormatFloat('###,##0',wTot3Pedido)+'</td>');
       wArquivo.Add('<td>'+FormatFloat('###,###,##0',wTot3Pecas) +'</td>');
       wArquivo.Add('<td>'+FormatFloat('###,##0',wTot3CliTotal) +'</td>');
       wArquivo.Add('<td>'+FormatFloat('###,##0',wTot3CliAtendidos) +'</td>');
       if wTot3CliTotal = 0 then
       begin
          wconta := 0;
       end else
       begin
          wconta := (wTot3CliAtendidos/ wTot3CliTotal) * 100;
       end;
       wArquivo.Add('<td>'+FormatFloat('###0.00',wconta) +'</td>');
       wArquivo.Add('<td>'+FormatFloat('###,###,##0.00',wTot3Objetivo) +'</td>');
       wArquivo.Add('<td>'+FormatFloat('###,###,##0.00',wTot3Mercadoria) +'</td>');
       if wTot3Objetivo = 0 then
       begin
          wconta := 0;
       end else
       begin
          wconta := (wTot3Mercadoria/ wTot3Objetivo) * 100;
       end;
       wArquivo.Add('<td>'+FormatFloat('###0.00',wconta) +'</td>');
       wArquivo.Add('</tr>');
       wArquivo.Add('</table>');
       wArquivo.Add('</body>');
       wArquivo.Add('</html>');
    end;

    //rdprint1.ImpF(wlinha,135 - length(FormatFloat('###0.00',wconta)) ,FormatFloat('###0.00',wconta),[comp17]);
    //rdPrint1.Fechar;

    DataMOdule.dtmSolution.qryObjetivos.Close;


    if aDestino = 'HTML' then
    begin
       LFilePath := deLocalRelatorio.Text+'\AnaliseMensalPedidos-'+FormatDateTime('dd-mm-yyyy HH-MM-SS', now)+'.html'  ;
       //LFilePath := GetEnvironmentVariable('USERPROFILE') + '\Downloads\AnaliseMensalPedidos-'+FormatDateTime('dd-mm-yyyy HH-MM-SS', now)+'.html'  ;
    end else
    begin
       LFilePath := deLocalRelatorio.Text+'\AnaliseMensalPedidos-'+FormatDateTime('dd-mm-yyyy HH-MM-SS', now)+'.cvs'  ;
       //LFilePath := GetEnvironmentVariable('USERPROFILE') + '\Downloads\AnaliseMensalPedidos-'+FormatDateTime('dd-mm-yyyy HH-MM-SS', now)+'.cvs'  ;
    end;


    wArquivo.SaveToFile(LFilePath, TEncoding.UTF8);

    wArquivo.Free;

    ShellExecute(handle,nil,pchar(LFilePath),'','',1);
    //pbRelatorio.Visible := False;
end;

procedure TfrmRelAnaliseMensalPedidos.btSairClick(Sender: TObject);
begin
  Close;
end;

procedure TfrmRelAnaliseMensalPedidos.FormClose(Sender: TObject;
  var CloseAction: TCloseAction);
begin
  DataModule.dtmSolution.qryRepresentada.CancelUpdates;
end;

procedure TfrmRelAnaliseMensalPedidos.FormShow(Sender: TObject);
begin
  DataModule.dtmSolution.qryRepresentada.CachedUpdates:= True;
  DataModule.dtmSolution.qryRepresentada.Open;
  DataModule.dtmSolution.qryRegiao.Open;
  cbxTotais.ItemIndex:=0;
end;

end.

