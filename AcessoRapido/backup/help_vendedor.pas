unit help_vendedor;

{$MODE Delphi}

interface

uses
  LCLIntf, LCLType, LMessages, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Buttons, StdCtrls,  ZDataset, DB;

type

  { TfrmHelpVendedor }

  TfrmHelpVendedor = class(TFrame)
    Label1: TLabel;
    edCodVendedor: TEdit;
    sbHelpVendedor: TSpeedButton;
    lbNomeVendedor: TLabel;
    procedure sbHelpVendedorClick(Sender: TObject);
    procedure edCodVendedorExit(Sender: TObject);
    procedure edCodVendedorKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

implementation

uses help, principal,DataModule;

{$R *.lfm}

procedure TfrmHelpVendedor.sbHelpVendedorClick(Sender: TObject);
begin
   {função para chamar o help}
   wSql_Help := 'SELECT CODVENDEDOR,NOME FROM VENDEDOR';
   frmHelp := TFrmHelp.Create(Self);
   frmHelp.cbxOrdemHelp.Items.Clear;
   frmHelp.cbxOrdemHelp.Items.Add('NOME');
   frmHelp.cbxOrdemHelp.Items.Add('CODVENDEDOR');
   frmHelp.cbxOrdemHelp.ItemIndex := 0;
   frmHelp.ShowModal;
   if frmHelp.qryHelp.Active = true then begin
      edCodVendedor.Text := frmHelp.qryHelp.FieldByName('CODVENDEDOR').AsString;
      lbNomeVendedor.Caption := frmHelp.qryHelp.FieldByName('NOME').AsString;
   end;
   frmHelp.Free;
end;

procedure TfrmHelpVendedor.edCodVendedorExit(Sender: TObject);
var
wqry : TZquery;
begin

if edCodVendedor.Text <> '' then begin
   wqry := TZQuery.Create(Nil);
   wqry.Connection := DataModule.dtmSolution.dbSolution;
   wqry.Sql.Clear;
   wqry.Sql.Add('SELECT * FROM VENDEDOR WHERE CODVENDEDOR = '+chr(39)+edCodVendedor.Text+chr(39));
   wqry.Open;
   if wqry.RecordCount = 0 then begin
      Application.MessageBox('Vendedor nao cadastrado.',' A V I S O ', mb_OK + mb_IconExclamation);
      Abort;
   end;
   lbNomeVendedor.Caption := wqry.FieldbyName('NOME').AsString;
   wqry.Free;
end;
end;

procedure TfrmHelpVendedor.edCodVendedorKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
   if Key = VK_F2 then begin
      sbHelpVendedorClick(Sender);
   end;
end;

end.
