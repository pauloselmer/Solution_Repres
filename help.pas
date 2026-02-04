unit help;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, DB, Forms, Controls, Graphics, Dialogs, ExtCtrls, StdCtrls,
  DBGrids, ZDataset, JvXPButtons;

type

  { TfrmHelp }

  TfrmHelp = class(TForm)
    cbxOrdemHelp: TComboBox;
    dtsHelp: TDataSource;
    DBGrid1: TDBGrid;
    edProcuraHelp: TEdit;
    btConfirmarHelp: TJvXPButton;
    btCancelarHelp: TJvXPButton;
    btPesquisarHelp: TJvXPButton;
    Label1: TLabel;
    Panel1: TPanel;
    Panel2: TPanel;
    qryHelp: TZQuery;
    procedure btCancelarHelpClick(Sender: TObject);
    procedure btConfirmarHelpClick(Sender: TObject);
    procedure btPesquisarHelpClick(Sender: TObject);
    procedure cbxOrdemHelpChange(Sender: TObject);
    procedure DBGrid1DblClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private

  public

  end;

var
  frmHelp: TfrmHelp;

implementation
uses
  DataModule,Principal;

{$R *.lfm}

{ TfrmHelp }

procedure TfrmHelp.btConfirmarHelpClick(Sender: TObject);
begin
  Close;
end;

procedure TfrmHelp.btPesquisarHelpClick(Sender: TObject);
var
wProcura : String;
i : Integer;
begin
  wProcura := '%';
  for i := 1 to length(edProcuraHelp.Text) do begin
     if copy(edProcuraHelp.Text,i,1) <> ' ' then begin
        wProcura := wProcura + copy(edProcuraHelp.Text,i,1);
     end else begin
        wProcura := wProcura + '%%';
     end;
  end;
  wProcura := wProcura + '%';


  qryHelp.Close;
  qryhelp.SQL.Clear;
  qryHelp.Sql.Add(wSql_help);
  for i := 0 to (cbxOrdemHelp.Items.Count-1)  do
  begin
     if i = 0 then
     begin
        qryHelp.Sql.Add(' WHERE '+cbxOrdemHelp.Items.Strings[i] +' LIKE '+CHR(39)+wProcura+chr(39));
     end else
     begin
        qryHelp.Sql.Add(' OR '+cbxOrdemHelp.Items.Strings[i] +' LIKE '+CHR(39)+wProcura+chr(39));
     end;
  end;
  qryHelp.Sql.Add( ' ORDER BY ' + cbxOrdemHelp.Items.Strings[cbxOrdemHelp.ItemIndex]);

  qryHelp.Open;

end;

procedure TfrmHelp.cbxOrdemHelpChange(Sender: TObject);
begin
  btPesquisarHelpClick(Sender);
end;

procedure TfrmHelp.btCancelarHelpClick(Sender: TObject);
begin
  qryHelp.Close;
  close;

end;

procedure TfrmHelp.DBGrid1DblClick(Sender: TObject);
begin
   btConfirmarHelpClick(Sender);
end;

procedure TfrmHelp.FormShow(Sender: TObject);
begin
 qryHelp.Close;
 qryhelp.SQL.Clear;
 qryHelp.Sql.Add(wSql_help);
 qryHelp.Sql.Add( ' ORDER BY ' + cbxOrdemHelp.Items.Strings[cbxOrdemHelp.ItemIndex]);
 qryHelp.Active := True;

end;

end.

