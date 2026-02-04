unit help_tipocliente;

{$MODE Delphi}

interface

uses
  LCLIntf, LCLType, LMessages, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Buttons, StdCtrls,  ZDataset, DB;

type

  { TfrmHelpTipoCliente }

  TfrmHelpTipoCliente = class(TFrame)
    Label1: TLabel;
    edTipoCliente: TEdit;
    sbHelpTipoCliente: TSpeedButton;
    lbNomeTipoCliente: TLabel;
    procedure sbHelpTipoClienteClick(Sender: TObject);
    procedure edTipoClienteExit(Sender: TObject);
    procedure edTipoClienteKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

implementation

uses help, principal,DataModule;

{$R *.lfm}

procedure TfrmHelpTipoCliente.sbHelpTipoClienteClick(Sender: TObject);
begin
   {função para chamar o help}
   wSql_Help := 'SELECT * FROM TIPOCLIENTE';
   frmHelp := TFrmHelp.Create(Self);
   frmHelp.cbxOrdemHelp.Items.Clear;
   frmHelp.cbxOrdemHelp.Items.Add('TIPOCLIENTE');
   frmHelp.cbxOrdemHelp.Items.Add('DESCRICAO');
   frmHelp.cbxOrdemHelp.ItemIndex := 0;
   frmHelp.ShowModal;
   if frmHelp.qryHelp.Active = true then begin
      edTipoCliente.Text := frmHelp.qryHelp.FieldByName('TIPOCLIENTE').AsString;
      lbNomeTipoCliente.Caption := frmHelp.qryHelp.FieldByName('DESCRICAO').AsString;
   end;
   frmHelp.Free;
end;

procedure TfrmHelpTipoCliente.edTipoClienteExit(Sender: TObject);
var
wqry : TZquery;
begin

if edTipoCliente.Text <> '' then begin
   wqry := TZQuery.Create(Nil);
   wqry.Connection := DataModule.dtmSolution.dbSolution;
   wqry.Sql.Clear;
   wqry.Sql.Add('SELECT * FROM TIPOCLIENTE WHERE TIPOCLIENTE = '+chr(39)+edTipoCliente.Text+chr(39));
   wqry.Open;
   if wqry.RecordCount = 0 then begin
      Application.MessageBox('Tipo de Cliente não cadastrado.',' A V I S O ', mb_OK + mb_IconExclamation);
      Abort;
   end;
   lbNomeTipoCliente.Caption := wqry.FieldbyName('DESCRICAO').AsString;
   wqry.Free;
end;
end;

procedure TfrmHelpTipoCliente.edTipoClienteKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
   if Key = VK_F2 then begin
      sbHelpTipoClienteClick(Sender);
   end;
end;

end.
