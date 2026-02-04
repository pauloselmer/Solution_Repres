unit cadastrotransportador;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, StdCtrls, DBCtrls,
  cadastropadrao;

type

  { TfrmCadastroTransportador }

  TfrmCadastroTransportador = class(TfrmCadastroPadrao)
    DBEdit1: TDBEdit;
    DBEdit2: TDBEdit;
    DBEdit3: TDBEdit;
    DBEdit4: TDBEdit;
    DBEdit5: TDBEdit;
    DBEdit6: TDBEdit;
    DBEdit7: TDBEdit;
    DBEdit8: TDBEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    procedure btPesquisaClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private

  public

  end;

var
  frmCadastroTransportador: TfrmCadastroTransportador;

implementation

uses
  DataModule,Principal;

{$R *.lfm}

{ TfrmCadastroTransportador }

procedure TfrmCadastroTransportador.btPesquisaClick(Sender: TObject);
begin
    frmPrincipal.BotaoPesquisa(wQuery,
     'TRANSPORTADOR',
     edPesquisa.Text,
     'CODTRANSPORTADOR',
     'NOME',
     'CODIGO',
     'CIDADE',
     '',
     '',
     '',
     '',
     '') ;
end;

procedure TfrmCadastroTransportador.FormShow(Sender: TObject);
begin
  wQuery :=  DataModule.dtmSolution.qryTransportador;
  inherited;
end;

end.

