unit principal;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, ActnList, Menus,
  ComCtrls, ExtCtrls, TDIClass, JvXPButtons, JvXPBar, JvOutlookBar,
  JvNavigationPane, ZDataset;

type

  { TfrmPrincipal }

  TfrmPrincipal = class(TForm)
    JvXPButton1: TJvXPButton;
    JvXPButton2: TJvXPButton;
    btSair: TJvXPButton;
    MainMenu1: TMainMenu;
    MenuItem1: TMenuItem;
    MenuItem2: TMenuItem;
    mmRelacaoPedidos: TMenuItem;
    mmAtividade: TMenuItem;
    MenuItem11: TMenuItem;
    mmAnallisePedidos: TMenuItem;
    MenuItem17: TMenuItem;
    mmPedido: TMenuItem;
    MenuItem13: TMenuItem;
    MenuItem14: TMenuItem;
    MenuItem15: TMenuItem;
    mmTipoCliente: TMenuItem;
    miCliente: TMenuItem;
    mmProdutos: TMenuItem;
    mmRepresentante: TMenuItem;
    mmVendedor: TMenuItem;
    mmGrupo: TMenuItem;
    mmRegiao: TMenuItem;
    mmCidade: TMenuItem;
    mmTransportador: TMenuItem;
    Panel1: TPanel;
    TDINoteBook1: TTDINoteBook;
    procedure FormShow(Sender: TObject);
    procedure JvXPButton2Click(Sender: TObject);
    procedure btSairClick(Sender: TObject);
    procedure MenuItem2Click(Sender: TObject);
    procedure miClienteClick(Sender: TObject);
    procedure mmAtividadeClick(Sender: TObject);
    procedure mmAnallisePedidosClick(Sender: TObject);
    procedure MenuItem17Click(Sender: TObject);
    procedure mmPedidoClick(Sender: TObject);
    procedure mmRelacaoPedidosClick(Sender: TObject);
    procedure mmTipoClienteClick(Sender: TObject);
    procedure mmProdutosClick(Sender: TObject);
    procedure mmRepresentanteClick(Sender: TObject);
    procedure mmVendedorClick(Sender: TObject);
    procedure mmGrupoClick(Sender: TObject);
    procedure mmRegiaoClick(Sender: TObject);
    procedure mmTransportadorClick(Sender: TObject);
  private

  public
    function MessageDlg2(
    ACaption:String;
    ATitle:String;
    AText:String;
    AButtonText1:String;
    AButtonText2:String):TModalResult;

    function BotaoPesquisa(
    AQuery:TZQuery;
    ATabela:String;
    ATextoPesquisa:String;
    ACampo1:String;
    ACampo2:String;
    ACampo3:String;
    ACampo4:String;
    ACampo5:String;
    ACampo6:String;
    ACampo7:String;
    ACampo8:String;
    ACampo9:String): Boolean;



  end;

var
  frmPrincipal: TfrmPrincipal;
  wSql_Help : String;
  WAcesso : Boolean;
  WCodUsuario : String;
  WNomeUsuario : String;
  WVendedoresFilter : String;


implementation

uses
  CadastroPadrao,CadastroVendedor,CadastroTransportador,CadastroTipoCliente,
  CadastroAtividade,CadastroGrupo,CadastroRegiao,CadastroRepresentada,
  CadastroProduto,Pedido,Senha,RelAnaliseMensalPedidos,exporta ,DataModule,
  RelacaoPedidos,CadastroCliente, CadastroCli_Representada;

{$R *.lfm}





//  funcoes

procedure TfrmPrincipal.mmVendedorClick(Sender: TObject);
var
i : integer;
begin
  i := TDINoteBook1.FindFormInPages(frmCadastroVendedor);
  if i < 0 then
     frmCadastroVendedor := TfrmCadastroVendedor.Create(Self);
  TDINoteBook1.ShowFormInPage(frmCadastroVendedor, 1);
end;

procedure TfrmPrincipal.mmGrupoClick(Sender: TObject);
var
i :integer;
begin
  i := TDINoteBook1.FindFormInPages(frmCadastroGrupo);
  if i < 0 then
     frmCadastroGrupo := TfrmCadastroGrupo.Create(Self);
  TDINoteBook1.ShowFormInPage(frmCadastroGrupo, 1);
end;

procedure TfrmPrincipal.mmRegiaoClick(Sender: TObject);
var
i: Integer;
begin
  i := TDINoteBook1.FindFormInPages(frmCadastroRegiao);
  if i < 0 then
     frmCadastroRegiao := TfrmCadastroRegiao.Create(Self);
  TDINoteBook1.ShowFormInPage(frmCadastroRegiao, 1);
end;

procedure TfrmPrincipal.mmTipoClienteClick(Sender: TObject);
var
i : Integer;
begin
  i := TDINoteBook1.FindFormInPages(frmCadastroTipoCliente);
  if i < 0 then
     frmCadastroTipoCliente := TfrmCadastroTipoCliente.Create(Self);
  TDINoteBook1.ShowFormInPage(frmCadastroTipoCliente, 1);
end;

procedure TfrmPrincipal.mmProdutosClick(Sender: TObject);
var
i : integer;
begin
  i := TDINoteBook1.FindFormInPages(frmCadastroProduto);
  if i < 0 then
     frmCadastroProduto := TfrmCadastroProduto.Create(Self);
  TDINoteBook1.ShowFormInPage(frmCadastroProduto, 1);
end;

procedure TfrmPrincipal.mmRepresentanteClick(Sender: TObject);
var
i : integer;
begin
  i := TDINoteBook1.FindFormInPages(frmCadastroRepresentada);
  if i < 0 then
     frmCadastroRepresentada := TfrmCadastroRepresentada.Create(Self);
  TDINoteBook1.ShowFormInPage(frmCadastroRepresentada, 1);
end;

procedure TfrmPrincipal.mmAtividadeClick(Sender: TObject);
var
i : integer;
begin
  i := TDINoteBook1.FindFormInPages(frmCadastroAtividade);
  if i < 0 then
     frmCadastroAtividade := TfrmCadastroAtividade.Create(Self);
  TDINoteBook1.ShowFormInPage(frmCadastroAtividade, 1);
end;

procedure TfrmPrincipal.mmAnallisePedidosClick(Sender: TObject);
var
i : integer;
begin
  i := TDINoteBook1.FindFormInPages(frmRelAnaliseMensalPedidos);
  if i < 0 then
     frmRelAnaliseMensalPedidos := TfrmRelAnaliseMensalPedidos.Create(Self);
  TDINoteBook1.ShowFormInPage(frmRelAnaliseMensalPedidos, 1);
end;

procedure TfrmPrincipal.MenuItem17Click(Sender: TObject);
var
i : integer;
begin
  i := TDINoteBook1.FindFormInPages(frmExporta);
  if i < 0 then
     frmExporta := TfrmExporta.Create(Self);
  TDINoteBook1.ShowFormInPage(frmExporta, 1);
end;

procedure TfrmPrincipal.JvXPButton2Click(Sender: TObject);
begin
  frmPrincipal.mmPedidoClick(Sender);
end;

procedure TfrmPrincipal.FormShow(Sender: TObject);
begin
  wAcesso := False;
  wCodUsuario := '';
  wNomeUsuario := '';
  frmSenha := TfrmSenha.Create(Self);
  frmSenha.ShowModal;
  if wAcesso = False then
  begin
     frmPrincipal.btSairClick(Sender);
  end;
end;

procedure TfrmPrincipal.btSairClick(Sender: TObject);
begin
  DataModule.dtmSolution.dbSolution.Disconnect;
  Close;
end;

procedure TfrmPrincipal.MenuItem2Click(Sender: TObject);
var
i : integer;
begin
  i := TDINoteBook1.FindFormInPages(frmPedido);
  if i < 0 then
     frmCadastroCli_Representada := TfrmCadastroCli_Representada.Create(Self);
  TDINoteBook1.ShowFormInPage(frmCadastroCli_Representada, 1);

end;

procedure TfrmPrincipal.miClienteClick(Sender: TObject);
var
i : integer;
begin
  i := TDINoteBook1.FindFormInPages(frmPedido);
  if i < 0 then
     frmCadastroCliente := TfrmCadastroCliente.Create(Self);
  TDINoteBook1.ShowFormInPage(frmCadastroCliente, 1);

end;

procedure TfrmPrincipal.mmPedidoClick(Sender: TObject);
var
i : integer;
begin
  i := TDINoteBook1.FindFormInPages(frmPedido);
  if i < 0 then
     frmPedido := TfrmPedido.Create(Self);
  TDINoteBook1.ShowFormInPage(frmPedido, 1);
end;

procedure TfrmPrincipal.mmRelacaoPedidosClick(Sender: TObject);
var
i : Integer;
begin
  i := TDINoteBook1.FindFormInPages(frmRelacaoPedidos);
  if i < 0 then
     frmRelacaoPedidos := TfrmRelacaoPedidos.Create(Self);
  TDINoteBook1.ShowFormInPage(frmRelacaoPedidos, 1);
end;

procedure TfrmPrincipal.mmTransportadorClick(Sender: TObject);
var
i : integer;
begin
  i := TDINoteBook1.FindFormInPages(frmCadastroTransportador);
  if i < 0 then
     frmCadastroTransportador := TfrmCadastroTransportador.Create(Self);
  TDINoteBook1.ShowFormInPage(frmCadastroTransportador, 1);
end;

function TfrmPrincipal.MessageDlg2(
    ACaption:String;
    ATitle:String;
    AText:String;
    AButtonText1:String;
    AButtonText2:String):TModalResult;
begin
  Result:=mrNone;
  if ACaption=emptyStr
    then ACaption:=ExtractFileName(Application.ExeName);
  if ATitle=emptyStr
    then ATitle:='Questão:';
  with TTaskDialog.Create(self) do
  try
    Caption := ACaption;
    Title := ATitle;
    Text := AText;
    // CommonButtons deve estar vazio porque irei constituir meus próprios botões
    CommonButtons := [];
    // Note que cada botão acrescentado, devo ter um ModalResult atribuído para ele
    with TTaskDialogButtonItem(Buttons.Add) do
    begin
      Caption := AButtonText1;
      ModalResult := mrYes;
    end;
    with TTaskDialogButtonItem(Buttons.Add) do
    begin
      Caption := AButtonText2;
      ModalResult := mrNo;
    end;
    MainIcon := tdiQuestion;
    if Execute then
    begin
      Result:=ModalResult;
    end;
  finally
    Free;
  end;
end;


// FUNÇÃO USADA NOS CADASTROS PARA PESQUISA

function TfrmPrincipal.BotaoPesquisa(
    AQuery:TZQuery;
    ATabela:String;
    ATextoPesquisa:String;
    ACampo1:String;
    ACampo2:String;
    ACampo3:String;
    ACampo4:String;
    ACampo5:String;
    ACampo6:String;
    ACampo7:String;
    ACampo8:String;
    ACampo9:String): Boolean;

var
wProcura : String;
i : Integer;
begin
  wProcura := '%';
  for i := 1 to length(ATextoPesquisa) do begin
     if copy(ATextoPesquisa,i,1) <> ' ' then begin
        wProcura := wProcura + copy(ATextoPesquisa,i,1);
     end else begin
        wProcura := wProcura + '%%';
     end;
  end;
  wProcura := wProcura + '%';


  with AQuery do
  begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * FROM '+ATabela);
    if ACampo1 <> '' then
       Sql.Add(' WHERE '+ACampo1 +' LIKE '+CHR(39)+wProcura+chr(39));
    if ACampo2 <> '' then
       Sql.Add(' OR '+ACampo2+ ' LIKE '+CHR(39)+wProcura+chr(39));
    if ACampo3 <> '' then
       Sql.Add(' OR '+ACampo3+ ' LIKE '+CHR(39)+wProcura+chr(39));
    if ACampo4 <> '' then
       Sql.Add(' OR '+ACampo4+ ' LIKE '+CHR(39)+wProcura+chr(39));
    if ACampo5 <> '' then
       Sql.Add(' OR '+ACampo5+ ' LIKE '+CHR(39)+wProcura+chr(39));
    if ACampo6 <> '' then
       Sql.Add(' OR '+ACampo6+ ' LIKE '+CHR(39)+wProcura+chr(39));
    if ACampo7 <> '' then
       Sql.Add(' OR '+ACampo7+ ' LIKE '+CHR(39)+wProcura+chr(39));
    if ACampo8 <> '' then
       Sql.Add(' OR '+ACampo8+ ' LIKE '+CHR(39)+wProcura+chr(39));
    if ACampo9 <> '' then
       Sql.Add(' OR '+ACampo9+ ' LIKE '+CHR(39)+wProcura+chr(39));
    Open;
  end;
end;

end.

