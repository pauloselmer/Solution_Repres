unit help;

{$MODE Delphi}

interface

uses
  LCLIntf, LCLType, LMessages, Messages, SysUtils, Classes, Graphics, Controls,
  Forms, Dialogs, Buttons, StdCtrls, Grids, DBGrids, Db, FMTBcd, ZDataset,
  ComCtrls, ToolWin, ExtCtrls, help_Representada;

type

  { TfrmHelp }

  TfrmHelp = class(TForm)
    cbxOrdemHelp: TComboBox;
    dtsHelp: TDataSource;
    dbgHelp: TDBGrid;
    ImageList1: TImageList;
    Label2: TLabel;
    qryHelp: TZQuery;
    ToolBar1: TToolBar;
    tbConfirmar: TToolButton;
    tbCancelar: TToolButton;
    Panel1: TPanel;
    Label1: TLabel;
    edProcuraHelp: TEdit;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cbxOrdemHelpChange(Sender: TObject);
    procedure edProcuraHelpEnter(Sender: TObject);
    procedure edProcuraHelpChange(Sender: TObject);
    procedure dbgHelpKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormKeyPress(Sender: TObject; var Key: Char);
    procedure dbgHelpDblClick(Sender: TObject);
    procedure tbConfirmarClick(Sender: TObject);
    procedure tbCancelarClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmHelp: TfrmHelp;
implementation

uses Principal, DataModule;

{$R *.lfm}

procedure TfrmHelp.FormClose(Sender: TObject; var Action: TCloseAction);
begin
Action := caFree;
end;

procedure TfrmHelp.cbxOrdemHelpChange(Sender: TObject);
begin
edProcuraHelp.SetFocus;
end;

procedure TfrmHelp.edProcuraHelpEnter(Sender: TObject);
begin
  qryHelp.Close;
  qryhelp.SQL.Clear;
  qryHelp.Sql.Add(wSql_help + ' ORDER BY ' + cbxOrdemHelp.Items.Strings[cbxOrdemHelp.ItemIndex]);
  qryHelp.Active := True;
end;

procedure TfrmHelp.edProcuraHelpChange(Sender: TObject);
begin
   qryHelp.Locate(cbxOrdemHelp.Items.Strings[cbxOrdemHelp.ItemIndex],edProcuraHelp.text,[loPartialKey]);
end;

procedure TfrmHelp.dbgHelpKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if key = VK_RETURN then begin
     tbConfirmarClick(Sender);
  end;
end;

procedure TfrmHelp.FormKeyPress(Sender: TObject; var Key: Char);
begin
   if key = char(VK_ESCAPE) then
   begin
      tbCancelarClick(Sender);
   end;
end;

procedure TfrmHelp.dbgHelpDblClick(Sender: TObject);
begin
frmHelp.tbConfirmarClick(Sender);
end;

procedure TfrmHelp.tbConfirmarClick(Sender: TObject);
begin
close;

end;

procedure TfrmHelp.tbCancelarClick(Sender: TObject);
begin
qryHelp.Close;
close;

end;

procedure TfrmHelp.FormShow(Sender: TObject);
begin
edProcuraHelp.SetFocus;
end;

end.
