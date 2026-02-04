unit CadastroRegiao;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, StdCtrls, DBCtrls,
  cadastropadrao;

type

  { TfrmCadastroRegiao }

  TfrmCadastroRegiao = class(TfrmCadastroPadrao)
    DBEdit1: TDBEdit;
    DBEdit2: TDBEdit;
    Label1: TLabel;
    Label2: TLabel;
    procedure btPesquisaClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private

  public

  end;

var
  frmCadastroRegiao: TfrmCadastroRegiao;

implementation
uses
  DataModule,Principal;

{$R *.lfm}

{ TfrmCadastroRegiao }

procedure TfrmCadastroRegiao.btPesquisaClick(Sender: TObject);
begin
  frmPrincipal.BotaoPesquisa(wQuery,
   'REGIAO',
   edPesquisa.Text,
   'REGIAO',
   'DESCRICAO',
   '',
   '',
   '',
   '',
   '',
   '',
   '') ;
end;

procedure TfrmCadastroRegiao.FormShow(Sender: TObject);
begin
  wQuery := DataModule.dtmSolution.qryRegiao;
  inherited;
end;

end.

