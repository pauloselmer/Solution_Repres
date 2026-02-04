unit CadastroVendedor;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, DBExtCtrls, ExtCtrls,
  StdCtrls, DBCtrls, ComCtrls, cadastropadrao, LazNumEdit, JvDBControls,
  rxdbdateedit;

type

  { TfrmCadastroVendedor }

  TfrmCadastroVendedor = class(TfrmCadastroPadrao)
    DBDateEdit1: TDBDateEdit;
    DBEdit1: TDBEdit;
    DBEdit10: TDBEdit;
    DBEdit11: TDBEdit;
    DBEdit12: TDBEdit;
    DBEdit2: TDBEdit;
    DBEdit3: TDBEdit;
    DBEdit4: TDBEdit;
    DBEdit5: TDBEdit;
    DBEdit6: TDBEdit;
    DBEdit7: TDBEdit;
    DBEdit8: TDBEdit;
    DBEdit9: TDBEdit;
    DBMemo1: TDBMemo;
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
    pcVendedor: TPageControl;
    tsCadastro: TTabSheet;
    TabSheet2: TTabSheet;
    procedure btAlterarClick(Sender: TObject);
    procedure btIncluirClick(Sender: TObject);
    procedure btPesquisaClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private

  public

  end;

var
  frmCadastroVendedor: TfrmCadastroVendedor;

implementation

uses
  DataModule,Principal;


{$R *.lfm}

{ TfrmCadastroVendedor }

procedure TfrmCadastroVendedor.btPesquisaClick(Sender: TObject);
begin
  frmPrincipal.BotaoPesquisa(wQuery,
     'VENDEDOR',
     edPesquisa.Text,
     'CODVENDEDOR',
     'NOME',
     'CPF',
     '',
     '',
     '',
     '',
     '',
     '') ;
end;

procedure TfrmCadastroVendedor.btIncluirClick(Sender: TObject);
begin
  pcVendedor.ActivePage := tsCadastro;
  inherited;
end;

procedure TfrmCadastroVendedor.btAlterarClick(Sender: TObject);
begin
  pcVendedor.ActivePage := tsCadastro;
  inherited;
end;

procedure TfrmCadastroVendedor.FormShow(Sender: TObject);
begin
  wQuery :=  DataModule.dtmSolution.qryVendedor;
  inherited;
end;

end.

