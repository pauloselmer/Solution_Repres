unit Help_Cidade;

{$MODE Delphi}

interface

uses
  LCLIntf, LCLType, LMessages, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Buttons, StdCtrls,  ZDataset, DB;

type

  { TfrmHelpCidade }

  TfrmHelpCidade = class(TFrame)
    Label1: TLabel;
    edCodCidade: TEdit;
    sbHelpCidade: TSpeedButton;
    lbNomeCidade: TLabel;
    procedure sbHelpCidadeClick(Sender: TObject);
    procedure edCodCidadeExit(Sender: TObject);
    procedure edCodCidadeKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

implementation

uses help, principal,DataModule;

{$R *.lfm}

procedure TfrmHelpCidade.sbHelpCidadeClick(Sender: TObject);
begin
   {função para chamar o help}
   wSql_Help := 'SELECT COD_CIDADE,DESCRICAO,UF FROM CIDADE';
   frmHelp := TFrmHelp.Create(Self);
   frmHelp.cbxOrdemHelp.Items.Clear;
   frmHelp.cbxOrdemHelp.Items.Add('DESCRICAO');
   frmHelp.cbxOrdemHelp.Items.Add('COD_CIDADE');
   frmHelp.cbxOrdemHelp.ItemIndex := 0;
   frmHelp.ShowModal;
   if frmHelp.qryHelp.Active = true then begin
      edCodCidade.Text := frmHelp.qryHelp.FieldByName('COD_CIDADE').AsString;
      lbNomeCidade.Caption := frmHelp.qryHelp.FieldByName('DESCRICAO').AsString;
   end;
   frmHelp.Free;
end;

procedure TfrmHelpCidade.edCodCidadeExit(Sender: TObject);
var
wqry : TZquery;
begin

if edCodCidade.Text <> '' then begin
   wqry := TZQuery.Create(Nil);
   wqry.Connection := DataModule.dtmSolution.dbSolution;
   wqry.Sql.Clear;
   wqry.Sql.Add('SELECT * FROM CIDADE WHERE COD_CIDADE = '+chr(39)+edCodCidade.Text+chr(39));
   wqry.Open;
   if wqry.RecordCount = 0 then begin
      Application.MessageBox('Cidade nao cadastrado.',' A V I S O ', mb_OK + mb_IconExclamation);
      Abort;
   end;
   lbNomeCidade.Caption := wqry.FieldbyName('DESCRICAO').AsString;
   wqry.Free;
end;
end;

procedure TfrmHelpCidade.edCodCidadeKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
   if Key = VK_F2 then begin
      sbHelpCidadeClick(Sender);
   end;
end;

end.
