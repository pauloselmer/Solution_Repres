unit help_Produtos;

{$MODE Delphi}

interface

uses
  LCLIntf, LCLType, LMessages, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Buttons, StdCtrls,  ZDataset, DB;

type

  { TfrmHelpProdutos }

  TfrmHelpProdutos = class(TFrame)
    Label1: TLabel;
    edCodProduto: TEdit;
    sbHelpProduto: TSpeedButton;
    lbNomeProduto: TLabel;
    procedure sbHelpProdutoClick(Sender: TObject);
    procedure edCodProdutoExit(Sender: TObject);
    procedure edCodProdutoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

implementation

uses help, principal,DataModule;

{$R *.lfm}

procedure TfrmHelpProdutos.sbHelpProdutoClick(Sender: TObject);
begin
   {função para chamar o help}
   wSql_Help := 'SELECT CODPRODUTO,DESCRICAO,PRECO FROM PRODUTO';
   frmHelp := TFrmHelp.Create(Self);
   frmHelp.cbxOrdemHelp.Items.Clear;
   frmHelp.cbxOrdemHelp.Items.Add('DESCRICAO');
   frmHelp.cbxOrdemHelp.Items.Add('CODPRODUTO');
   frmHelp.cbxOrdemHelp.ItemIndex := 0;
   frmHelp.ShowModal;
   if frmHelp.qryHelp.Active = true then begin
      edCodProduto.Text := frmHelp.qryHelp.FieldByName('CODPRODUTO').AsString;
      lbNomeProduto.Caption := frmHelp.qryHelp.FieldByName('DESCRICAO').AsString;
   end;
   frmHelp.Free;
end;

procedure TfrmHelpProdutos.edCodProdutoExit(Sender: TObject);
var
wqry : TZquery;
begin

if edCodProduto.Text <> '' then begin
   wqry := TZQuery.Create(Nil);
   wqry.Connection := DataModule.dtmSolution.dbSolution;
   wqry.Sql.Clear;
   wqry.Sql.Add('SELECT * FROM PRODUTO WHERE CODPRODUTO = '+chr(39)+edCodProduto.Text+chr(39));
   wqry.Open;
   if wqry.RecordCount = 0 then begin
      Application.MessageBox('produto nao cadastrado.',' A V I S O ', mb_OK + mb_IconExclamation);
      Abort;
   end;
   lbNomeProduto.Caption := wqry.FieldbyName('DESCRICAO').AsString;
   wqry.Free;
end;
end;

procedure TfrmHelpProdutos.edCodProdutoKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
   if Key = VK_F2 then begin
      sbHelpProdutoClick(Sender);
   end;
end;

end.
