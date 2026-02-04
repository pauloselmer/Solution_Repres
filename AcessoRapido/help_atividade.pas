unit help_atividade;

{$MODE Delphi}

interface

uses
  LCLIntf, LCLType, LMessages, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Buttons, StdCtrls,  ZDataset, DB;

type

  { TfrmHelpAtividade }

  TfrmHelpAtividade = class(TFrame)
    Label1: TLabel;
    edCodAtividade: TEdit;
    sbHelpAtividade: TSpeedButton;
    lbNomeAtividade: TLabel;
    procedure sbHelpAtividadeClick(Sender: TObject);
    procedure edCodAtividadeExit(Sender: TObject);
    procedure edCodAtividadeKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

implementation

uses help, principal,DataModule;

{$R *.lfm}

procedure TfrmHelpAtividade.sbHelpAtividadeClick(Sender: TObject);
begin
   {função para chamar o help}
   wSql_Help := 'SELECT * FROM ATIVIDADE';
   frmHelp := TFrmHelp.Create(Self);
   frmHelp.cbxOrdemHelp.Items.Clear;
   frmHelp.cbxOrdemHelp.Items.Add('DESCRICAO');
   frmHelp.cbxOrdemHelp.Items.Add('CODATIVIDADE');
   frmHelp.cbxOrdemHelp.ItemIndex := 0;
   frmHelp.ShowModal;
   if frmHelp.qryHelp.Active = true then begin
      edCodAtividade.Text := frmHelp.qryHelp.FieldByName('CODATIVIDADE').AsString;
      lbNomeAtividade.Caption := frmHelp.qryHelp.FieldByName('DESCRICAO').AsString;
   end;
   frmHelp.Free;
end;

procedure TfrmHelpAtividade.edCodAtividadeExit(Sender: TObject);
var
wqry : TZquery;
begin

if edCodAtividade.Text <> '' then begin
   wqry := TZQuery.Create(Nil);
   wqry.Connection := DataModule.dtmSolution.dbSolution;
   wqry.Sql.Clear;
   wqry.Sql.Add('SELECT * FROM ATIVIDADE WHERE CODATIVIDADE = '+chr(39)+edCodAtividade.Text+chr(39));
   wqry.Open;
   if wqry.RecordCount = 0 then begin
      Application.MessageBox('Atividade não cadastrado.',' A V I S O ', mb_OK + mb_IconExclamation);
      Abort;
   end;
   lbNomeAtividade.Caption := wqry.FieldbyName('DESCRICAO').AsString;
   wqry.Free;
end;
end;

procedure TfrmHelpAtividade.edCodAtividadeKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
   if Key = VK_F2 then begin
      sbHelpAtividadeClick(Sender);
   end;
end;

end.
