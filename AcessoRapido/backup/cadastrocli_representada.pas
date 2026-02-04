unit cadastroCli_Representada;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, StdCtrls, DBCtrls,
  cadastropadrao, help_cliente, help_Representada, help_vendedor;

type

  { TfrmCadastroCli_Representada }

  TfrmCadastroCli_Representada = class(TfrmCadastroPadrao)
    DBEdit1: TDBEdit;
    DBEdit2: TDBEdit;
    DBEdit3: TDBEdit;
    DBEdit4: TDBEdit;
    DBEdit5: TDBEdit;
    DBEdit6: TDBEdit;
    DBEdit7: TDBEdit;
    DBEdit8: TDBEdit;
    frmHelpCliente1: TfrmHelpCliente;
    frmHelpRepresentada1: TfrmHelpRepresentada;
    frmHelpVendedor1: TfrmHelpVendedor;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    procedure btAlterarClick(Sender: TObject);
    procedure btIncluirClick(Sender: TObject);
    procedure btPesquisaClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private

  public

  end;

var
  frmCadastroCli_Representada: TfrmCadastroCli_Representada;

implementation
uses
  DataModule,Principal;


{$R *.lfm}

{ TfrmCadastroCli_Representada }

procedure TfrmCadastroCli_Representada.btIncluirClick(Sender: TObject);
begin
  if frmHelpCliente1.edCodCliente.text = '' then
  begin
    ShowMessage('É obrigatorio infirmar o cliente');
    exit;
  end;
  inherited;
end;

procedure TfrmCadastroCli_Representada.btPesquisaClick(Sender: TObject);
begin
  if frmHelpCliente1.edCodCliente.text = '' then
  begin
    ShowMessage('É obrigatorio infirmar o cliente');
    exit;
  end;
  with DataModule.dtmSolution.qryCli_Representada do
  begin
       Close;
       Sql.Clear;
       Sql.Add('SELECT * FROM CLI_REPRESENTADA');
       Sql.Add(' WHERE CODCLIENTE = '+CHR(39)+frmHelpCliente1.edCodCliente.text+CHR(39));
       Open;
  end;



end;

procedure TfrmCadastroCli_Representada.FormShow(Sender: TObject);
begin
  wQuery :=  DataModule.dtmSolution.qryCli_Representada;
  inherited;
  wQuery.close;
end;

procedure TfrmCadastroCli_Representada.btAlterarClick(Sender: TObject);
begin
  if frmHelpCliente1.edCodCliente.text = '' then
  begin
    ShowMessage('É obrigatorio infirmar o cliente');
    exit;
  end;
  inherited;
end;

end.

