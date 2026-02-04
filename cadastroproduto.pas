unit CadastroProduto;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, DBCtrls, StdCtrls,
  cadastropadrao, help_Representada, help_Grupo;

type

  { TfrmCadastroProduto }

  TfrmCadastroProduto = class(TfrmCadastroPadrao)
    DBEdit1: TDBEdit;
    DBEdit2: TDBEdit;
    DBEdit3: TDBEdit;
    DBEdit4: TDBEdit;
    frmHelpGrupo1: TfrmHelpGrupo;
    frmHelpRepresentada1: TfrmHelpRepresentada;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    procedure btAlterarClick(Sender: TObject);
    procedure btPesquisaClick(Sender: TObject);
    procedure btSalvarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private

  public

  end;

var
  frmCadastroProduto: TfrmCadastroProduto;

implementation
uses
  DataModule,Principal;

{$R *.lfm}

{ TfrmCadastroProduto }

procedure TfrmCadastroProduto.btPesquisaClick(Sender: TObject);
begin
      frmPrincipal.BotaoPesquisa(wQuery,
     'PRODUTO',
     edPesquisa.Text,
     'CODPRODUTO',
     'DESCRICAO',
     'GRUPOSUBGRUPO',
     'CODREPRESENTADA',
     '',
     '',
     '',
     '',
     '') ;

end;

procedure TfrmCadastroProduto.btSalvarClick(Sender: TObject);
begin
   wQuery.FieldByName('CODREPRESENTADA').AsString := frmHelpRepresentada1.edCodRepresentada.Text;
   wQuery.FieldByName('GRUPOSUBGRUPO').AsString := frmHelpGrupo1.edGrupoSubgrupo.Text;
  inherited;
end;

procedure TfrmCadastroProduto.btAlterarClick(Sender: TObject);
begin
  inherited;
  frmHelpRepresentada1.edCodRepresentada.Text:= wQuery.FieldByName('CODREPRESENTADA').AsString;
  frmHelpRepresentada1.edCodRepresentadaExit(Sender);

  frmHelpGrupo1.edGrupoSubgrupo.Text:= wQuery.FieldByName('GRUPOSUBGRUPO').AsString;
  frmHelpGrupo1.edGrupoSubgrupoExit(Sender);
end;

procedure TfrmCadastroProduto.FormShow(Sender: TObject);
begin
  wQuery := DataModule.dtmSolution.qryProduto;
  inherited;
end;

end.

