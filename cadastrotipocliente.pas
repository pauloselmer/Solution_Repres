unit cadastrotipocliente;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, StdCtrls, DBCtrls,
  cadastropadrao;

type

  { TfrmCadastroTipoCliente }

  TfrmCadastroTipoCliente = class(TfrmCadastroPadrao)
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
  frmCadastroTipoCliente: TfrmCadastroTipoCliente;

implementation
uses
  DataModule,Principal;

{$R *.lfm}

{ TfrmCadastroTipoCliente }

procedure TfrmCadastroTipoCliente.btPesquisaClick(Sender: TObject);
begin
  frmPrincipal.BotaoPesquisa(wQuery,
     'TIPOCLIENTE',
     edPesquisa.Text,
     'DESCRICAO',
     '',
     '',
     '',
     '',
     '',
     '',
     '',
     '') ;
end;

procedure TfrmCadastroTipoCliente.FormShow(Sender: TObject);
begin
  wQuery :=  DataModule.dtmSolution.qryTipoCliente;
  inherited;
end;

end.

