unit help_Transportador;

{$MODE Delphi}

interface

uses
  LCLIntf, LCLType, LMessages, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Buttons, StdCtrls,  ZDataset, DB;

type

  { TfrmHelpTransportador }

  TfrmHelpTransportador = class(TFrame)
    Label1: TLabel;
    edCodTransportador: TEdit;
    sbHelpTransportador: TSpeedButton;
    lbNomeTransportador: TLabel;
    procedure sbHelpTransportadorClick(Sender: TObject);
    procedure edCodTransportadorExit(Sender: TObject);
    procedure edCodTransportadorKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

implementation

uses help, principal,DataModule;

{$R *.lfm}

procedure TfrmHelpTransportador.sbHelpTransportadorClick(Sender: TObject);
begin
   {função para chamar o help}
   wSql_Help := 'SELECT CODTRANSPORTADOR,NOME,CIDADE FROM TRANSPORTADOR';
   frmHelp := TFrmHelp.Create(Self);
   frmHelp.cbxOrdemHelp.Items.Clear;
   frmHelp.cbxOrdemHelp.Items.Add('NOME');
   frmHelp.cbxOrdemHelp.Items.Add('CODTRANSPORTADOR');
   frmHelp.cbxOrdemHelp.ItemIndex := 0;
   frmHelp.ShowModal;
   if frmHelp.qryHelp.Active = true then begin
      edCodTransportador.Text := frmHelp.qryHelp.FieldByName('CODTRANSPORTADOR').AsString;
      lbNomeTransportador.Caption := frmHelp.qryHelp.FieldByName('NOME').AsString;
   end;
   frmHelp.Free;
end;

procedure TfrmHelpTransportador.edCodTransportadorExit(Sender: TObject);
var
wqry : TZquery;
begin

if edCodTransportador.Text <> '' then begin
   wqry := TZQuery.Create(Nil);
   wqry.Connection := DataModule.dtmSolution.dbSolution;
   wqry.Sql.Clear;
   wqry.Sql.Add('SELECT * FROM TRANSPORTADOR WHERE CODTRANSPORTADOR = '+chr(39)+edCodTransportador.Text+chr(39));
   wqry.Open;
   if wqry.RecordCount = 0 then begin
      Application.MessageBox('Transportador nao cadastrado.',' A V I S O ', mb_OK + mb_IconExclamation);
      Abort;
   end;
   lbNomeTransportador.Caption := wqry.FieldbyName('NOME').AsString;
   wqry.Free;
end;
end;

procedure TfrmHelpTransportador.edCodTransportadorKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
   if Key = VK_F2 then begin
      sbHelpTransportadorClick(Sender);
   end;
end;

end.
