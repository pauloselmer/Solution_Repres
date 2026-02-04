unit help_Representada;

{$MODE Delphi}

interface

uses
  LCLIntf, LCLType, LMessages, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Buttons, StdCtrls,  ZDataset, DB;

type

  { TfrmHelpRepresentada }

  TfrmHelpRepresentada = class(TFrame)
    Label1: TLabel;
    edCodRepresentada: TEdit;
    sbHelpRepresentada: TSpeedButton;
    lbNomeRepresentada: TLabel;
    procedure sbHelpRepresentadaClick(Sender: TObject);
    procedure edCodRepresentadaExit(Sender: TObject);
    procedure edCodRepresentadaKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

implementation

uses help, principal,DataModule;

{$R *.lfm}

procedure TfrmHelpRepresentada.sbHelpRepresentadaClick(Sender: TObject);
begin
   {função para chamar o help}
   wSql_Help := 'SELECT CODREPRESENTADA,NOME FROM REPRESENTADA';
   frmHelp := TFrmHelp.Create(Self);
   frmHelp.cbxOrdemHelp.Items.Clear;
   frmHelp.cbxOrdemHelp.Items.Add('NOME');
   frmHelp.cbxOrdemHelp.Items.Add('CODREPRESENTADA');
   frmHelp.cbxOrdemHelp.ItemIndex := 0;
   frmHelp.ShowModal;
   if frmHelp.qryHelp.Active = true then begin
      edCodRepresentada.Text := frmHelp.qryHelp.FieldByName('CODREPRESENTADA').AsString;
      lbNomeRepresentada.Caption := frmHelp.qryHelp.FieldByName('NOME').AsString;
   end;
   frmHelp.Free;
end;

procedure TfrmHelpRepresentada.edCodRepresentadaExit(Sender: TObject);
var
wqry : TZquery;
begin

if edCodRepresentada.Text <> '' then begin
   wqry := TZQuery.Create(Nil);
   wqry.Connection := DataModule.dtmSolution.dbSolution;
   wqry.Sql.Clear;
   wqry.Sql.Add('SELECT * FROM REPRESENTADA WHERE CODREPRESENTADA = '+chr(39)+edCodRepresentada.Text+chr(39));
   wqry.Open;
   if wqry.RecordCount = 0 then begin
      Application.MessageBox('Representada nao cadastrado.',' A V I S O ', mb_OK + mb_IconExclamation);
      Abort;
   end;
   lbNomeRepresentada.Caption := wqry.FieldbyName('NOME').AsString;
   wqry.Free;
end;
end;

procedure TfrmHelpRepresentada.edCodRepresentadaKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
   if Key = VK_F2 then begin
      sbHelpRepresentadaClick(Sender);
   end;
end;

end.
