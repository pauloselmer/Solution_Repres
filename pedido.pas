unit pedido;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, DBCtrls, StdCtrls,
  DBExtCtrls, ComCtrls, ExtCtrls, DBGrids, Buttons, cadastropadrao,
  JvValidateEdit, JvXPButtons, rxspin, rxdbdateedit, rxdbcurredit, rxlookup,
  RxDBColorBox, rxdbcomb, help_cliente, help_vendedor, help_Representada,
  help_Transportador, help_Produtos, ZDataset, DB;

type

  { TfrmPedido }

  TfrmPedido = class(TfrmCadastroPadrao)
    btAlterarProduto: TJvXPButton;
    btCancelarProduto: TJvXPButton;
    btExcluirProduto: TJvXPButton;
    btIncluirProduto: TJvXPButton;
    btImprimir: TJvXPButton;
    btSalvarProduto: TJvXPButton;
    dbedDataPedido: TDBDateEdit;
    DBEdit11: TDBEdit;
    DBEdit22: TDBEdit;
    DBEdit23: TDBEdit;
    dbedNumeroPedido: TDBEdit;
    DBEdit10: TDBEdit;
    DBEdit12: TDBEdit;
    DBEdit13: TDBEdit;
    DBEdit14: TDBEdit;
    DBEdit15: TDBEdit;
    DBEdit16: TDBEdit;
    DBEdit17: TDBEdit;
    DBEdit18: TDBEdit;
    DBEdit19: TDBEdit;
    DBEdit2: TDBEdit;
    DBEdit20: TDBEdit;
    DBEdit21: TDBEdit;
    DBEdit3: TDBEdit;
    DBEdit4: TDBEdit;
    DBEdit5: TDBEdit;
    DBEdit6: TDBEdit;
    DBEdit7: TDBEdit;
    DBEdit8: TDBEdit;
    DBEdit9: TDBEdit;
    DBGrid2: TDBGrid;
    DBMemo1: TDBMemo;
    edCodProduto: TEdit;
    frmHelpCliente1: TfrmHelpCliente;
    frmHelpProdutos1: TfrmHelpProdutos;
    frmHelpRepresentada1: TfrmHelpRepresentada;
    frmHelpTransportador1: TfrmHelpTransportador;
    frmHelpVendedor1: TfrmHelpVendedor;
    frmHelpTelevendas: TfrmHelpVendedor;
    frmHelpTecnico: TfrmHelpVendedor;
    Label1: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label2: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    Label24: TLabel;
    Label25: TLabel;
    Label26: TLabel;
    Label27: TLabel;
    Label28: TLabel;
    Label29: TLabel;
    Label3: TLabel;
    Label30: TLabel;
    Label31: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    lbNomeProduto: TLabel;
    lbNomeVendedor: TLabel;
    PageControl1: TPageControl;
    pnTotalizacaoProduto: TPanel;
    pnConsultaProduto: TPanel;
    pnCamposProduto: TPanel;
    Panel2: TPanel;
    pnControleProduto: TPanel;
    RxDBCalcEdit1: TRxDBCalcEdit;
    RxDBComboBox1: TRxDBComboBox;
    RxDBCurrEdit1: TRxDBCurrEdit;
    RxDBCurrEdit2: TRxDBCurrEdit;
    RxDBCurrEdit3: TRxDBCurrEdit;
    RxDBCurrEdit4: TRxDBCurrEdit;
    sbHelpProduto: TSpeedButton;
    TabSheet1: TTabSheet;
    TabSheet2: TTabSheet;
    TabSheet3: TTabSheet;
    procedure btAlterarClick(Sender: TObject);
    procedure btAlterarProdutoClick(Sender: TObject);
    procedure btCancelarClick(Sender: TObject);
    procedure btCancelarProdutoClick(Sender: TObject);
    procedure btExcluirProdutoClick(Sender: TObject);
    procedure btImprimirClick(Sender: TObject);
    procedure btIncluirClick(Sender: TObject);
    procedure btIncluirProdutoClick(Sender: TObject);
    procedure btPesquisaClick(Sender: TObject);
    procedure btSalvarClick(Sender: TObject);
    procedure btSalvarProdutoClick(Sender: TObject);
    procedure dbedNumeroPedidoExit(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure frmHelpCliente1Exit(Sender: TObject);
    procedure frmHelpProdutos1Enter(Sender: TObject);
    procedure frmHelpProdutos1Exit(Sender: TObject);
    procedure frmHelpRepresentada1Exit(Sender: TObject);
    procedure frmHelpTecnicoExit(Sender: TObject);
    procedure frmHelpTelevendasExit(Sender: TObject);
    procedure frmHelpVendedor1Exit(Sender: TObject);
    procedure BotaoConsultaProduto();
    procedure BotaoCamposProduto();
    procedure CalculaTotaisPedido();
  private
    wCodProdutoControle : String;

  public

  end;

var
  frmPedido: TfrmPedido;

implementation
uses
  Principal,DataModule,ImpressaoPedido;

{$R *.lfm}

{ TfrmPedido }

procedure TfrmPedido.btPesquisaClick(Sender: TObject);
var
wProcura : String;
i : Integer;
begin
   wProcura := '%';
   for i := 1 to length(edPesquisa.Text) do begin
        if copy(edPesquisa.Text,i,1) <> ' ' then begin
           wProcura := wProcura + copy(edPesquisa.Text,i,1);
        end else begin
           wProcura := wProcura + '%%';
        end;
   end;
   wProcura := wProcura + '%';


   with wQuery do
   begin
       Close;
       Sql.Clear;

       Sql.Add('SELECT A.* , B.NOMEFANTASIA,B.RAZAOSOCIAL, C.NOME NOMEVEDEDOR FROM PEDIDOCORPO  A');
       Sql.Add('INNER JOIN CLIENTE B ON (A.CODCLIENTE=B.CODCLIENTE)');
       Sql.Add('INNER JOIN VENDEDOR C ON (A.CODVENDEDOR=C.CODVENDEDOR)');
       Sql.Add(' WHERE NUMEROPEDIDO  LIKE '+CHR(39)+wProcura+chr(39));
       Sql.Add(' OR RAZAOSOCIAL  LIKE '+CHR(39)+wProcura+chr(39));
       Sql.Add(' OR NOMEFANTASIA LIKE '+CHR(39)+wProcura+chr(39));
       Sql.Add(' OR CODCLIENTE LIKE '+CHR(39)+wProcura+chr(39));
       Open;
   end;

end;

procedure TfrmPedido.btSalvarClick(Sender: TObject);
begin
  //inherited;
  DataModule.dtmSolution.qryPedidoCorpo.FieldbyName('CODCLIENTE').AsString := frmHelpCliente1.edCodCliente.Text;
  DataModule.dtmSolution.qryPedidoCorpo.FieldbyName('CODREPRESENTADA').AsString := frmHelpRepresentada1.edCodRepresentada.Text;
  DataModule.dtmSolution.qryPedidoCorpo.FieldbyName('CODVENDEDOR').AsString := frmHelpVendedor1.edCodVendedor.Text;
  DataModule.dtmSolution.qryPedidoCorpo.FieldbyName('CODTELEVENDAS').AsString := frmHelpTelevendas.edCodVendedor.Text;
  DataModule.dtmSolution.qryPedidoCorpo.FieldbyName('CODTECNICO').AsString := frmHelpTecnico.edCodVendedor.Text;



  DataModule.dtmSolution.dbSolution.StartTransaction;
  try
    wQuery.Cancel;
    DataModule.dtmSolution.qryPedidoCorpo.Post;
    DataModule.dtmSolution.qryPedidoCorpo.ApplyUpdates;
    DataModule.dtmSolution.qryPedidoItens.ApplyUpdates;


    DataModule.dtmSolution.dbSolution.Commit;
    DataModule.dtmSolution.qryPedidoCorpo.Refresh;
    DataModule.dtmSolution.qryPedidoCorpoProcura.Refresh;

    except
    on E:Exception do begin
       showmessage('Erro na Gravação dos Dados : Falha na Atualização');
       DataModule.dtmSolution.dbSolution.Rollback;
       Abort;
    end;
  end;
  btImprimir.Visible:=False;

  btSalvar.Visible := False;
  btCancelar.Visible:=False;
  btIncluir.Visible:=True;
  btAlterar.Visible:=True;
  btExcluir.Visible:=True;
  btSair.Visible := True;
  pnCampos.Visible:= False;
  pnConsulta.Visible:= True;
  edPesquisa.SetFocus;

end;

procedure TfrmPedido.btSalvarProdutoClick(Sender: TObject);
begin
  // grava o numero do pedido
  DataModule.dtmSolution.qryPedidoItens.FieldByName('NUMEROPEDIDO').AsString :=
            DataModule.dtmSolution.qryPedidoCorpo.FieldByName('NUMEROPEDIDO').AsString ;
  DataModule.dtmSolution.qryPedidoItens.Post;

  CalculaTotaisPedido();
  btSalvar.Visible:= True;
  btCancelar.Visible:= True;
  btImprimir.Visible:= True;

  BotaoConsultaProduto();
end;

procedure TfrmPedido.dbedNumeroPedidoExit(Sender: TObject);
var
mrResposta :TModalResult;
begin
  if dbedNumeroPedido.Text = '' then
  begin
     mrResposta:=frmPrincipal.MessageDlg2(
          'Numero do Pedido em Branco',
          'é Obrigatório informar o Numero do Pedido',
          'Deseja voltar e Informar o Número',
          'Sim',
          'Não');

     if mrResposta = mrYes then
     begin
        dbedNumeroPedido.SetFocus;
        exit;
     end else
     begin
        frmPedido.btCancelarClick(Sender);
     end;
  end;
end;

procedure TfrmPedido.btAlterarClick(Sender: TObject);
begin
   // carrega a guery simples para edição
  with DataModule.dtmSolution.qryPedidoCorpo do
  begin
      Sql.Clear;
      Sql.Add('SELECT * FROM PEDIDOCORPO WHERE NUMEROPEDIDO = '+chr(39)+wQuery.FieldByName('NUMEROPEDIDO').AsString+chr(39));
      Open;
      if RecordCount <> 1 then
      begin
         showmessage('Falha na base de Dados. Pedido com Linhas Inconsitentes');
         Abort;
      end;
      Edit;
  end;
  {carrega tablea de itens}
  with DataModule.dtmSolution.qryPedidoitens do
  begin
      Sql.Clear;
      Sql.Add('SELECT * FROM PEDIDOITENS WHERE NUMEROPEDIDO = '+chr(39)+wQuery.FieldByName('NUMEROPEDIDO').AsString+chr(39));
      Open;
  end;

  inherited;
  btImprimir.Visible:= True;
  BotaoConsultaProduto();
  PageControl1.ActivePage:= TabSheet1;

  frmHelpCliente1.edCodCliente.Text:=DataModule.dtmSolution.qryPedidoCorpo.FieldbyName('CODCLIENTE').AsString;
  frmHelpCliente1.edCodClienteExit(Sender);
  frmHelpRepresentada1.edCodRepresentada.Text:=DataModule.dtmSolution.qryPedidoCorpo.FieldbyName('CODREPRESENTADA').AsString;
  frmHelpRepresentada1.edCodRepresentadaExit(Sender);
  frmHelpVendedor1.edCodVendedor.Text:=DataModule.dtmSolution.qryPedidoCorpo.FieldbyName('CODVENDEDOR').AsString;
  frmHelpVendedor1.edCodVendedorExit(Sender);
  frmHelpTelevendas.edCodVendedor.Text:=DataModule.dtmSolution.qryPedidoCorpo.FieldbyName('CODTELEVENDAS').AsString;
  frmHelpTelevendas.edCodVendedorExit(Sender);
  frmHelpTecnico.edCodVendedor.Text:=DataModule.dtmSolution.qryPedidoCorpo.FieldbyName('CODTECNICO').AsString;
  frmHelpTecnico.edCodVendedorExit(Sender);
  frmHelpTransportador1.edCodTransportador.Text := DataModule.dtmSolution.qryPedidoCorpo.FieldbyName('CODTRANSPORTADOR').AsString;
  frmHelpTransportador1.edCodTransportadorExit(Sender);


end;

procedure TfrmPedido.btAlterarProdutoClick(Sender: TObject);
begin
  if (DataModule.dtmSolution.qryPedidoItens.RecordCount < 1 ) then
  begin
    showmessage('Não há resgistro para ser Alterado');
    exit;
  end;
  BotaoCamposProduto();
  btSalvar.Visible:= False;
  btCancelar.Visible:= False;
  btImprimir.Visible:= False;

  DataModule.dtmSolution.qryPedidoItens.Edit;
  frmHelpProdutos1.edCodProduto.Text := DataModule.dtmSolution.qryPedidoItens.FieldByName('CODPRODUTO').AsString;
end;

procedure TfrmPedido.btCancelarClick(Sender: TObject);
begin
  inherited;
  btImprimir.Visible:= False;

end;

procedure TfrmPedido.btCancelarProdutoClick(Sender: TObject);
begin
  DataModule.dtmSolution.qryPedidoItens.Cancel;
  btSalvar.Visible:= True;
  btCancelar.Visible:= True;
  btImprimir.Visible:= True;
  BotaoConsultaProduto();
end;

procedure TfrmPedido.btExcluirProdutoClick(Sender: TObject);
var
    mrResposta :TModalResult;
begin
    if (DataModule.dtmSolution.qryPedidoItens.RecordCount < 1 ) then
    begin
      showmessage('Não há resgistro para ser Apagado');
      exit;
    end;
    mrResposta:=frmPrincipal.MessageDlg2(
         'Apagar item do Pedido',
         'Tem certeza que deseja excluir o registro ?',
         '',
         'Sim',
         'Não');

    if mrResposta = mrYes then
    begin
         DataModule.dtmSolution.qryPedidoItens.Delete;
    end;

    CalculaTotaisPedido();

end;

procedure TfrmPedido.btImprimirClick(Sender: TObject);
begin

  frmPedido.btSalvarClick(Sender);
  frmImpressaoPedido := TfrmImpressaoPedido.Create(Self);
  frmImpressaoPedido.wNumeroPedido:= DataModule.dtmSolution.qryPedidoCorpo.FieldByName('NUMEROPEDIDO').AsString;
  frmImpressaoPedido.rlImpressaoPedido.Preview();
  frmImpressaoPedido.free;
end;

procedure TfrmPedido.btIncluirClick(Sender: TObject);
var
    mrResposta :TModalResult;
    wNumeroPedido : String;
begin
  mrResposta:=frmPrincipal.MessageDlg2(
       'Numero do Pedido',
       'O Numero do Pedido é Obrigatório ...',
       '',
       'Gerar Numero Sequencial',
       'Digitarei o Número');

  inherited;
  DataModule.dtmSolution.qryPedidoCorpo.Open;
  DataModule.dtmSolution.qryPedidoCorpo.Insert;

  btImprimir.Visible:= True;
  BotaoConsultaProduto();
  PageControl1.ActivePage:= TabSheet1;

    if mrResposta = mrYes then
    begin
       with DataModule.dtmSolution.qryAuxiliar do
       begin
          Close;
          SQL.Clear;
          SQL.Add('SELECT GEN_ID(SEQ_PEDIDO,1) SEQUENCIA FROM RDB$DATABASE');
          Open;
          wNumeroPedido := IntToStr(FieldByName('SEQUENCIA').AsInteger);
          DataModule.dtmSolution.qryPedidoCorpo.FieldByName('NUMEROPEDIDO').AsString := wNumeroPedido ;
          Close;
       end;
       dbedNumeroPedido.ReadOnly:= True;
       dbedDataPedido.SetFocus;

    end else
    begin
       dbedNumeroPedido.ReadOnly:= False;
       dbedNumeroPedido.SetFocus;
    end;


    with DataModule.dtmSolution.qryPedidoitens do
    begin
        Sql.Clear;
        Sql.Add('SELECT * FROM PEDIDOITENS WHERE NUMEROPEDIDO = '+chr(39)+wNumeroPedido+chr(39));
        Open;
    end;



end;

procedure TfrmPedido.btIncluirProdutoClick(Sender: TObject);
begin
  BotaoCamposProduto();
  if DataModule.dtmSolution.qryPedidoItens.Active = False then
  begin
    DataModule.dtmSolution.qryPedidoItens.Active:= true;
  end;
  DataModule.dtmSolution.qryPedidoItens.Insert;
  btSalvar.Visible:= False;
  btCancelar.Visible:= False;
  btImprimir.Visible:= False;
  frmHelpProdutos1.edCodProduto.SetFocus;
end;

procedure TfrmPedido.FormShow(Sender: TObject);
begin
     wQuery := DataModule.dtmSolution.qryPedidoCorpoProcura;
   inherited;
end;

procedure TfrmPedido.frmHelpCliente1Exit(Sender: TObject);
begin
    DataModule.dtmSolution.qryPedidoCorpo.FieldByName('CODCLIENTE').AsString := frmHelpCliente1.edCodCliente.Text;
end;

//  guardo o conteudo do campo produto pra saber se ele foi alterado na saida
procedure TfrmPedido.frmHelpProdutos1Enter(Sender: TObject);
begin
  wCodProdutoControle := frmHelpProdutos1.edCodProduto.Text;
end;

procedure TfrmPedido.frmHelpProdutos1Exit(Sender: TObject);
var
wqry : TZquery;
begin
  if (wCodProdutoControle <> frmHelpProdutos1.edCodProduto.Text) AND (frmHelpProdutos1.edCodProduto.Text <> '') then
  begin
     wqry := TZQuery.Create(Nil);
     wqry.Connection := DataModule.dtmSolution.dbSolution;
     wqry.Sql.Clear;
     wqry.Sql.Add('SELECT * FROM PRODUTO WHERE CODPRODUTO = '+chr(39)+frmHelpProdutos1.edCodProduto.Text+chr(39));
     wqry.Open;
     DataModule.dtmSolution.qrypedidoItens.FieldByName('CODPRODUTO').AsString := wqry.FieldByName('CODPRODUTO').AsString ;
     DataModule.dtmSolution.qryPedidoItens.FieldByName('ITEM').AsString := wqry.FieldByName('DESCRICAO').AsString ;
     DataModule.dtmSolution.qryPedidoItens.FieldByName('VALOR').AsFloat := wqry.FieldByName('PRECO').AsFloat;
     DataModule.dtmSolution.qryPedidoItens.FieldByName('IPI').AsFloat := wqry.FieldByName('IPI').AsFloat;

     wqry.Free;
  end;

end;

procedure TfrmPedido.frmHelpRepresentada1Exit(Sender: TObject);
begin
   DataModule.dtmSolution.qryPedidoCorpo.FieldByName('CODREPRESENTADA').AsString := frmHelpRepresentada1.edCodRepresentada.Text;
end;

procedure TfrmPedido.frmHelpTecnicoExit(Sender: TObject);
begin
   DataModule.dtmSolution.qryPedidoCorpo.FieldByName('CODTECNICO').AsString := frmHelpTecnico.edCodVendedor.Text;
end;

procedure TfrmPedido.frmHelpTelevendasExit(Sender: TObject);
begin
   DataModule.dtmSolution.qryPedidoCorpo.FieldByName('CODTELEVENDAS').AsString := frmHelpTelevendas.edCodVendedor.Text;
end;

procedure TfrmPedido.frmHelpVendedor1Exit(Sender: TObject);
begin
    DataModule.dtmSolution.qryPedidoCorpo.FieldByName('CODVENDEDOR').AsString := frmHelpVendedor1.edCodVendedor.Text;
end;

// procedure que coloca os botões na condição de consulta
Procedure TfrmPedido.BotaoConsultaProduto();
begin
  btSalvarProduto.Visible := False;
  btCancelarProduto.Visible:=False;
  btIncluirProduto.Visible:=True;
  btAlterarProduto.Visible:=True;
  btExcluirProduto.Visible:=True;
  pnCamposProduto.Visible:= False;
  pnConsultaProduto.Visible:= True;
end;

Procedure TfrmPedido.BotaoCamposProduto();
begin
  btSalvarProduto.Visible := True;
  btCancelarProduto.Visible:=True;
  btIncluirProduto.Visible:=False;
  btAlterarProduto.Visible:=False;
  btExcluirProduto.Visible:=False;
  pnCamposProduto.Visible:= True;
  pnConsultaProduto.Visible:= False;
end;


{*
  Rotina para calcular os totais dos itens e atualizar a tabela corpo
  deve ser executada no sabe produto e delete produto
*}

Procedure TfrmPedido.CalculaTotaisPedido();
var
wValorComissaoRepresentacao : Real;
wValorComissaoVendedor      : Real;
wValorComissaoTeleVendas    : Real;
wValorComissaoTecnico       : Real;
wValorMercadoria            : Real;
wValorIPI                   : Real;
wValorTotal                 : Real;
begin
  // se não tiver produtos na tabela não precisa calcular nada
  if DataModule.dtmSolution.qryPedidoItens.RecordCount = 0 then begin
     Exit;
  end;

  with DataModule.dtmSolution.qryPedidoItens do begin
     First;
     while not eof do begin
        if (FieldByName('QUANTIDADE').AsFloat = 0) or (FieldByName('ITEM').AsString = '')  then begin
           delete;
           continue;
        end;
        next;
     end;
     // zera os contadores
     First;
     wValorComissaoRepresentacao := 0;
     wValorComissaoVendedor := 0;
     wValorComissaoTeleVendas    := 0;
     wValorComissaoTecnico       := 0;
     wValorMercadoria:= 0;
     wValorIPI := 0;
     wVAlorTotal:= 0;
     //qryPedidoCorpo1TOTALPEDIDO.Value := 0;
     //qryPedidoCorpo1TOTALIPI.Value := 0;
     //qryPedidoCorpo1TOTALMERCADORIA.Value := 0;
     while not eof do begin
        wValorMercadoria := wValorMercadoria + FieldByName('TOTAL').AsFloat;
        wValorIPI        := wValorIPI        + ((FieldByName('TOTAL').AsFloat * FieldByName('IPI').AsFloat)/100);
        wValorComissaoRepresentacao := WvalorComissaoRepresentacao + ((FieldByName('TOTAL').AsFloat * FieldByName('COMISSAOREPRESENTACAO').AsFloat) / 100);
        wValorComissaoVendedor      := WvalorComissaoVendedor   + ((FieldByName('TOTAL').AsFloat * FieldByName('COMISSAOVENDEDOR').AsFloat) / 100);
        wValorComissaoTelevendas    := WvalorComissaoTelevendas + ((FieldByName('TOTAL').AsFloat * FieldByName('COMISSAOTELEVENDAS').AsFloat) / 100);
        wValorComissaoTecnico       := WvalorComissaoTecnico    + ((FieldByName('TOTAL').AsFloat * FieldByName('COMISSAOTECNICO').AsFloat) / 100);
        Next;
     end;
     DataModule.dtmSolution.qryPedidoCorpo.FieldByName('TOTALMERCADORIA').Value := wValorMercadoria;
     DataModule.dtmSolution.qryPedidoCorpo.FieldByName('TOTALIPI').Value        := wValorIPI;

     DataModule.dtmSolution.qryPedidoCorpo.FieldByName('TOTALPEDIDO').AsFloat     := wValorMercadoria + wValorIPI ;
     DataModule.dtmSolution.qryPedidoCorpo.FieldByName('COMISSAOREPRESENTACAO').AsFloat := ((wValorComissaoRepresentacao / wValorMercadoria) * 100);
     DataModule.dtmSolution.qryPedidoCorpo.FieldByName('COMISSAOVENDEDOR').AsFloat      := ((wValorComissaoVendedor      / wValorMercadoria) * 100);
     DataModule.dtmSolution.qryPedidoCorpo.FieldByName('COMISSAOTELEVENDAS').AsFloat    := ((wValorComissaoTelevendas    / wValorMercadoria) * 100);
     DataModule.dtmSolution.qryPedidoCorpo.FieldByName('COMISSAOTECNICO').AsFloat       := ((wValorComissaoTecnico       / wValorMercadoria) * 100);
  end;

end;


end.

