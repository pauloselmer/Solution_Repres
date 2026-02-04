unit help_Grupo;

{$MODE Delphi}

interface

uses
  LCLIntf, LCLType, LMessages, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Buttons, StdCtrls,  ZDataset, DB;

type

  { TfrmHelpGrupo }

  TfrmHelpGrupo = class(TFrame)
    Label1: TLabel;
    edGrupoSubgrupo: TEdit;
    sbHelpGrupo: TSpeedButton;
    lbNomeGrupo: TLabel;
    procedure sbHelpGrupoClick(Sender: TObject);
    procedure edGrupoSubgrupoExit(Sender: TObject);
    procedure edGrupoSubgrupoKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

implementation

uses help, principal,DataModule;

{$R *.lfm}

procedure TfrmHelpGrupo.sbHelpGrupoClick(Sender: TObject);
begin
   {função para chamar o help}
   wSql_Help := 'SELECT GRUPOSUBGRUPO,DESCRICAO FROM GRUPO';
   frmHelp := TFrmHelp.Create(Self);
   frmHelp.cbxOrdemHelp.Items.Clear;
   frmHelp.cbxOrdemHelp.Items.Add('DESCRICAO');
   frmHelp.cbxOrdemHelp.Items.Add('GRUPOSUBGRUPO');
   frmHelp.cbxOrdemHelp.ItemIndex := 0;
   frmHelp.ShowModal;
   if frmHelp.qryHelp.Active = true then begin
      edGrupoSubgrupo.Text := frmHelp.qryHelp.FieldByName('GRUPOSUBGRUPO').AsString;
      lbNomeGrupo.Caption := frmHelp.qryHelp.FieldByName('DESCRICAO').AsString;
   end;
   frmHelp.Free;
end;

procedure TfrmHelpGrupo.edGrupoSubgrupoExit(Sender: TObject);
var
wqry : TZquery;
begin

if edGrupoSubgrupo.Text <> '' then begin
   wqry := TZQuery.Create(Nil);
   wqry.Connection := DataModule.dtmSolution.dbSolution;
   wqry.Sql.Clear;
   wqry.Sql.Add('SELECT * FROM GRUPO WHERE GRUPOSUBGRUPO = '+chr(39)+edGrupoSubgrupo.Text+chr(39));
   wqry.Open;
   if wqry.RecordCount = 0 then begin
      Application.MessageBox('Grupo nao cadastrado.',' A V I S O ', mb_OK + mb_IconExclamation);
      Abort;
   end;
   lbNomeGrupo.Caption := wqry.FieldbyName('DESCRICAO').AsString;
   wqry.Free;
end;
end;

procedure TfrmHelpGrupo.edGrupoSubgrupoKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
   if Key = VK_F2 then begin
      sbHelpGrupoClick(Sender);
   end;
end;

end.
