unit cadastropadrao;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, ExtCtrls, StdCtrls,
  DBGrids,  ZDataset, JvXPButtons;

type

  { TfrmCadastroPadrao }

  TfrmCadastroPadrao = class(TForm)
    btPesquisa: TJvXPButton;
    btSalvar: TJvXPButton;
    DBGrid1: TDBGrid;
    btIncluir: TJvXPButton;
    btSair: TJvXPButton;
    btExcluir: TJvXPButton;
    btAlterar: TJvXPButton;
    btCancelar: TJvXPButton;
    edPesquisa: TEdit;
    pnCampos: TPanel;
    pnConsulta: TPanel;
    pnControle: TPanel;
    pnPesquisa: TPanel;
    ZQuery1: TZQuery;
    procedure btAlterarClick(Sender: TObject);
    procedure btCancelarClick(Sender: TObject);
    procedure btExcluirClick(Sender: TObject);
    procedure btIncluirClick(Sender: TObject);
    procedure btSairClick(Sender: TObject);
    procedure btSalvarClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var CloseAction: TCloseAction);
    procedure FormCloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure FormShow(Sender: TObject);
    procedure BotaoConsulta();
    procedure BotaoCampos();
  private


  public
    wquery : TZQuery;

  end;

var
  frmCadastroPadrao: TfrmCadastroPadrao;

implementation
   Uses
     DataModule,Principal;


{$R *.lfm}

{ TfrmCadastroPadrao }

procedure TfrmCadastroPadrao.FormShow(Sender: TObject);
begin
  BotaoConsulta();
  wquery.Active := True;

end;

procedure TfrmCadastroPadrao.btAlterarClick(Sender: TObject);
begin
  if (wQuery.RecordCount < 1 ) then
  begin
    showmessage('Não há resgistro para ser Alterado');
    exit;
  end;
  BotaoCampos();
  wquery.Edit;

end;

procedure TfrmCadastroPadrao.btCancelarClick(Sender: TObject);
begin
  wQuery.Cancel;
  BotaoConsulta();
end;

procedure TfrmCadastroPadrao.btExcluirClick(Sender: TObject);
var
  mrResposta :TModalResult;
begin
  if (wQuery.RecordCount < 1 ) then
  begin
    showmessage('Não há resgistro para ser Apagado');
    exit;
  end;
  mrResposta:=frmPrincipal.MessageDlg2(
       'Apagar Registro',
       'Tem certeza que deseja excluir o registro ?',
       '',
       'Sim',
       'Não');

  if mrResposta = mrYes then
  begin
     DataModule.dtmSolution.dbSolution.StartTransaction;
     try
       wQuery.Delete;
       DataModule.dtmSolution.dbSolution.Commit;
     except
        on E:Exception do
        begin
           showmessage('Erro na Exclusão dos Dados : Falha na Atualização');
           DataModule.dtmSolution.dbSolution.Rollback;
           Abort;
        end;
     end;
  end;

end;

procedure TfrmCadastroPadrao.btIncluirClick(Sender: TObject);
begin
  BotaoCampos();
  if wQuery.Active = False then
  begin
    wQuery.Active:= true;
  end;
  wquery.Insert;
end;

procedure TfrmCadastroPadrao.btSairClick(Sender: TObject);
begin
  wquery.Close;
  Close;

end;

procedure TfrmCadastroPadrao.btSalvarClick(Sender: TObject);
begin
  DataModule.dtmSolution.dbSolution.StartTransaction;
  try
    wQuery.Post;
    DataModule.dtmSolution.dbSolution.Commit;

    except
    on E:Exception do begin
       showmessage('Erro na Gravação dos Dados : Falha na Atualização');
       DataModule.dtmSolution.dbSolution.Rollback;
       Abort;
    end;
  end;
  BotaoConsulta();

end;

procedure TfrmCadastroPadrao.FormClose(Sender: TObject;
  var CloseAction: TCloseAction);
begin
    CloseAction := caFree;
end;

procedure TfrmCadastroPadrao.FormCloseQuery(Sender: TObject;
  var CanClose: Boolean);
begin
    CanClose := True;
end;


// procedure que coloca os botões na condição de edição
Procedure TfrmCadastroPadrao.BotaoCampos();
begin
  btSalvar.Visible := True;
  btCancelar.Visible:=True;
  btIncluir.Visible:=False;
  btAlterar.Visible:=False;
  btExcluir.Visible:=False;
  btSair.Visible := False;
  pnCampos.Visible:= True;
  pnConsulta.Visible:= False;
end;


// procedure que coloca os botões na condição de consulta
Procedure TfrmCadastroPadrao.BotaoConsulta();
begin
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

end.

