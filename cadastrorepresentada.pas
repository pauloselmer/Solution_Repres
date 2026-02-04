unit CadastroRepresentada;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, DBCtrls, StdCtrls,
  cadastropadrao;

type

  { TfrmCadastroRepresentada }

  TfrmCadastroRepresentada = class(TfrmCadastroPadrao)
    DBEdit1: TDBEdit;
    DBEdit10: TDBEdit;
    DBEdit11: TDBEdit;
    DBEdit12: TDBEdit;
    DBEdit13: TDBEdit;
    DBEdit14: TDBEdit;
    DBEdit15: TDBEdit;
    DBEdit2: TDBEdit;
    DBEdit3: TDBEdit;
    DBEdit4: TDBEdit;
    DBEdit5: TDBEdit;
    DBEdit6: TDBEdit;
    DBEdit7: TDBEdit;
    DBEdit8: TDBEdit;
    DBEdit9: TDBEdit;
    Label1: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label2: TLabel;
    Label3: TLabel;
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
  frmCadastroRepresentada: TfrmCadastroRepresentada;

implementation
uses
  DataModule,Principal;

{$R *.lfm}

{ TfrmCadastroRepresentada }

procedure TfrmCadastroRepresentada.btPesquisaClick(Sender: TObject);
begin
     frmPrincipal.BotaoPesquisa(wQuery,
     'REPRESENTADA',
     edPesquisa.Text,
     'CODREPRESENTADA',
     'NOME',
     'CGC',
     'CONTATO',
     '',
     '',
     '',
     '',
     '' );

end;

procedure TfrmCadastroRepresentada.FormShow(Sender: TObject);
begin
  wQuery :=  DataModule.dtmSolution.qryRepresentada;
  inherited;
end;

end.

