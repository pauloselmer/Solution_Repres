unit cadastroGrupo;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, StdCtrls, DBCtrls,
  cadastropadrao;

type

  { TfrmCadastroGrupo }

  TfrmCadastroGrupo = class(TfrmCadastroPadrao)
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
  frmCadastroGrupo: TfrmCadastroGrupo;

implementation
uses
  DataModule,Principal;

{$R *.lfm}

{ TfrmCadastroGrupo }

procedure TfrmCadastroGrupo.btPesquisaClick(Sender: TObject);
begin
    frmPrincipal.BotaoPesquisa(wQuery,
     'GRUPO',
     edPesquisa.Text,
     'GRUPOSUBGRUPO',
     'DESCRICAO',
     '',
     '',
     '',
     '',
     '',
     '',
     '') ;

end;

procedure TfrmCadastroGrupo.FormShow(Sender: TObject);
begin
  wQuery := DataModule.dtmSolution.qryGrupo;
  inherited;
end;

end.

