unit help_cliente;

{$MODE Delphi}

interface

uses
  LCLIntf, LCLType, LMessages, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Buttons, StdCtrls,  ZDataset, DB;

type

  { TfrmHelpCliente }

  TfrmHelpCliente = class(TFrame)
    Label1: TLabel;
    edCodCliente: TEdit;
    sbHelpCliente: TSpeedButton;
    lbNomeCliente: TLabel;
    procedure sbHelpClienteClick(Sender: TObject);
    procedure edCodClienteExit(Sender: TObject);
    procedure edCodClienteKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

implementation

uses help, principal,DataModule;

{$R *.lfm}

procedure TfrmHelpCliente.sbHelpClienteClick(Sender: TObject);
begin
   {função para chamar o help}
   wSql_Help := 'SELECT * FROM CLIENTE';
   frmHelp := TFrmHelp.Create(Self);
   frmHelp.cbxOrdemHelp.Items.Clear;
   frmHelp.cbxOrdemHelp.Items.Add('NOMEFANTASIA');
   frmHelp.cbxOrdemHelp.Items.Add('RAZAOSOCIAL');
   frmHelp.cbxOrdemHelp.Items.Add('CODCLIENTE');
   frmHelp.cbxOrdemHelp.Items.Add('CGC');

   frmHelp.cbxOrdemHelp.ItemIndex := 0;
   frmHelp.ShowModal;
   if frmHelp.qryHelp.Active = true then begin
      edCodCliente.Text := frmHelp.qryHelp.FieldByName('CODCLIENTE').AsString;
      lbNomeCliente.Caption := frmHelp.qryHelp.FieldByName('RAZAOSOCIAL').AsString;
   end;
   frmHelp.Free;
end;

procedure TfrmHelpCliente.edCodClienteExit(Sender: TObject);
var
wqry : TZquery;
begin

if edCodCliente.Text <> '' then begin
   wqry := TZQuery.Create(Nil);
   wqry.Connection := DataModule.dtmSolution.dbSolution;
   wqry.Sql.Clear;
   wqry.Sql.Add('SELECT * FROM CLIENTE WHERE CODCLIENTE = '+chr(39)+edCodCliente.Text+chr(39));
   wqry.Open;
   if wqry.RecordCount = 0 then begin
      Application.MessageBox('Cliente não cadastrado.',' A V I S O ', mb_OK + mb_IconExclamation);
      Abort;
   end;
   lbNomeCliente.Caption := wqry.FieldbyName('RAZAOSOCIAL').AsString;
   wqry.Free;
end;
end;

procedure TfrmHelpCliente.edCodClienteKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
   if Key = VK_F2 then begin
      sbHelpClienteClick(Sender);
   end;
end;

end.
