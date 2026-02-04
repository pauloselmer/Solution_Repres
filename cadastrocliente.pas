unit cadastrocliente;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, DBExtCtrls, DBCtrls,
  StdCtrls, ComCtrls, ExtCtrls, DBGrids, cadastropadrao, DBDateTimePicker,
  JvXPButtons, JvDBLookup, Help_Cidade, help_tipocliente, help_atividade;

type

  { TfrmCadastroCliente }

  TfrmCadastroCliente = class(TfrmCadastroPadrao)
    cbxConceito: TComboBox;
    DBEdit1: TDBEdit;
    DBEdit10: TDBEdit;
    DBEdit11: TDBEdit;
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
    DBEdit22: TDBEdit;
    DBEdit23: TDBEdit;
    DBEdit24: TDBEdit;
    DBEdit25: TDBEdit;
    DBEdit26: TDBEdit;
    DBEdit27: TDBEdit;
    DBEdit28: TDBEdit;
    DBEdit29: TDBEdit;
    DBEdit3: TDBEdit;
    DBEdit30: TDBEdit;
    DBEdit31: TDBEdit;
    DBEdit4: TDBEdit;
    DBEdit5: TDBEdit;
    DBEdit6: TDBEdit;
    DBEdit7: TDBEdit;
    DBEdit8: TDBEdit;
    DBEdit9: TDBEdit;
    DBMemo1: TDBMemo;
    frmHelpAtividade1: TfrmHelpAtividade;
    frmHelpCidade1: TfrmHelpCidade;
    frmHelpTipoCliente1: TfrmHelpTipoCliente;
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
    Label32: TLabel;
    Label33: TLabel;
    Label34: TLabel;
    Label35: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    pcCliente: TPageControl;
    Panel1: TPanel;
    tsDadosCadastrais: TTabSheet;
    tsDadosCobranca: TTabSheet;
    tsContato: TTabSheet;
    tsObservacoes: TTabSheet;
    procedure btAlterarClick(Sender: TObject);
    procedure btPesquisaClick(Sender: TObject);
    procedure btSalvarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure frmHelpAtividade1Exit(Sender: TObject);
    procedure frmHelpCidade1Exit(Sender: TObject);
    procedure frmHelpTipoCliente1Exit(Sender: TObject);
  private

  public

  end;

var
  frmCadastroCliente: TfrmCadastroCliente;

implementation
uses
  DataModule,Principal;

{$R *.lfm}

{ TfrmCadastroCliente }

procedure TfrmCadastroCliente.btPesquisaClick(Sender: TObject);
begin
    frmPrincipal.BotaoPesquisa(wQuery,
     'CLIENTE',
     edPesquisa.Text,
     'RAZAOSOCIAL',
     'NOMEFANTASIA',
     'CGC',
     'CIDADE',
     'CONTATO',
     'FONE',
     '',
     '',
     '' ) ;

end;

procedure TfrmCadastroCliente.btSalvarClick(Sender: TObject);
begin
  wquery.FieldByName('CONCEITO').Value := cbxConceito.ItemIndex;
  inherited;
end;

procedure TfrmCadastroCliente.btAlterarClick(Sender: TObject);
begin
  inherited;
  frmHelpCidade1.edCodCidade.Text:= wquery.FieldByName('COD_CIDADE').AsString;
  frmHelpCidade1.edCodCidadeExit(Sender);
  frmHelpTipoCliente1.edTipoCliente.Text:= wquery.FieldByName('TIPOCLIENTE').AsString;
  frmHelpTipoCliente1.edTipoClienteExit(Sender);
  frmHelpAtividade1.edCodAtividade.Text:= wquery.FieldByName('CODATIVIDADE').AsString;
  frmHelpAtividade1.edCodAtividadeExit(Sender);
  cbxConceito.ItemIndex := wquery.FieldByName('CONCEITO').AsInteger;
  cbxConceito.SetFocus;
end;

procedure TfrmCadastroCliente.FormShow(Sender: TObject);
begin
    wQuery :=  DataModule.dtmSolution.qryCliente;
    inherited;
    pcCliente.ActivePageIndex:= 0;
end;

procedure TfrmCadastroCliente.frmHelpAtividade1Exit(Sender: TObject);
begin
  if frmHelpAtividade1.edCodAtividade.Text = '' then
  begin
    ShowMessage('É Obrigatório informar a Atividade de cliente');
    exit;
  end;
  if frmHelpAtividade1.edCodAtividade.Text <> wquery.FieldByName('CODATIVIDADE').AsString then
  begin
    wquery.FieldByName('CODATIVIDADE').AsString := frmHelpAtividade1.edCodAtividade.Text;
  end;

end;

procedure TfrmCadastroCliente.frmHelpCidade1Exit(Sender: TObject);
begin
  if frmHelpCidade1.edCodCidade.Text = '' then
  begin
    ShowMessage('É Obrigatório informar a cidade');
    exit;
  end;
  if frmHelpCidade1.edCodCidade.Text <> wquery.FieldByName('COD_CIDADE').AsString then
  begin
    wquery.FieldByName('COD_CIDADE').AsString := frmHelpCidade1.edCodCidade.Text;
    wquery.FieldByName('CIDADE').AsString := TrimRight(frmHelpCidade1.lbNomeCidade.Caption);
  end;
end;

procedure TfrmCadastroCliente.frmHelpTipoCliente1Exit(Sender: TObject);
begin
  if frmHelpTipoCliente1.edTipoCliente.Text  = '' then
  begin
    ShowMessage('É Obrigatório informar o Tipo de Cliente');
    exit;
  end;
  if frmHelpTipoCliente1.edTipoCliente.Text <> wquery.FieldByName('TIPOCLIENTE').AsString then
  begin
    wquery.FieldByName('TIPOCLIENTE').AsString := frmHelpTipoCliente1.edTipoCliente.Text;
  end;

end;




end.

