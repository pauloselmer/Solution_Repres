unit help_regiao;

{$MODE Delphi}

interface

uses
  LCLIntf, LCLType, LMessages, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Buttons, StdCtrls,  ZDataset, DB;

type

  { TfrmHelpRegiao }

  TfrmHelpRegiao = class(TFrame)
    Label1: TLabel;
    edRegiao: TEdit;
    sbHelpRegiao: TSpeedButton;
    lbNomeRegiao: TLabel;
    procedure sbHelpRegiaoClick(Sender: TObject);
    procedure edRegiaoExit(Sender: TObject);
    procedure edRegiaoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

implementation

uses help, principal,DataModule;

{$R *.lfm}

procedure TfrmHelpRegiao.sbHelpRegiaoClick(Sender: TObject);
begin
   {função para chamar o help}
   wSql_Help := 'SELECT * FROM REGIAO';
   frmHelp := TFrmHelp.Create(Self);
   frmHelp.cbxOrdemHelp.Items.Clear;
   frmHelp.cbxOrdemHelp.Items.Add('REGIAO');
   frmHelp.cbxOrdemHelp.Items.Add('DESCRICAO');
   frmHelp.cbxOrdemHelp.ItemIndex := 0;
   frmHelp.ShowModal;
   if frmHelp.qryHelp.Active = true then begin
      edRegiao.Text := frmHelp.qryHelp.FieldByName('REGIAO').AsString;
      lbNomeRegiao.Caption := frmHelp.qryHelp.FieldByName('DESCRICAO').AsString;
   end;
   frmHelp.Free;
end;

procedure TfrmHelpRegiao.edRegiaoExit(Sender: TObject);
var
wqry : TZquery;
begin

if edRegiao.Text <> '' then begin
   wqry := TZQuery.Create(Nil);
   wqry.Connection := DataModule.dtmSolution.dbSolution;
   wqry.Sql.Clear;
   wqry.Sql.Add('SELECT * FROM REGIAO WHERE REGIAO = '+chr(39)+edRegiao.Text+chr(39));
   wqry.Open;
   if wqry.RecordCount = 0 then begin
      Application.MessageBox('Regiao não cadastrado.',' A V I S O ', mb_OK + mb_IconExclamation);
      Abort;
   end;
   lbNomeRegiao.Caption := wqry.FieldbyName('DESCRICAO').AsString;
   wqry.Free;
end;
end;

procedure TfrmHelpRegiao.edRegiaoKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
   if Key = VK_F2 then begin
      sbHelpRegiaoClick(Sender);
   end;
end;

end.
