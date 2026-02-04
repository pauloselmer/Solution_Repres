unit cadastroatividade;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, StdCtrls, DBCtrls,
  ExtCtrls, cadastropadrao;

type

  { TfrmCadastroAtividade }

  TfrmCadastroAtividade = class(TfrmCadastroPadrao)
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
  frmCadastroAtividade: TfrmCadastroAtividade;

implementation
uses
  DataModule,Principal;

{$R *.lfm}

{ TfrmCadastroAtividade }

procedure TfrmCadastroAtividade.btPesquisaClick(Sender: TObject);
begin
  frmPrincipal.BotaoPesquisa(wQuery,
     'ATIVIDADE',
     edPesquisa.Text,
     'CODATIVIDADE',
     'DESCRICAO',
     '',
     '',
     '',
     '',
     '',
     '',
     '') ;
end;

procedure TfrmCadastroAtividade.FormShow(Sender: TObject);
begin
  wquery := DataModule.dtmSolution.qryAtividade;
  inherited;
end;

end.

